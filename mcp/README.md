# Underflow MCP dev lokal

Endpoint `POST /mcp` stateless mengikuti arah MCP 2026-07-28:
`server/discover`, `tools/list`, dan `tools/call` dengan `_meta` dan
header `Mcp-Method`/`Mcp-Name`, tanpa session. Client legacy seperti
Claude.ai juga didukung: lifecycle `initialize` (2024-11-05 sampai
2025-11-25, plus negosiasi 2026-07-28), `notifications/initialized`,
`ping`, dan tools tanpa metadata 2026. Auth wajib di kedua jalur;
`initialize` tanpa kredensial menjawab 401 + `WWW-Authenticate` supaya
client memulai discovery OAuth. `GET`/`DELETE /mcp` menjawab 405
`Allow: POST` karena server tidak membuka stream dan tidak punya
session.

## Fase 1 read-only

- Personal access token database berawalan `uf_mcp_`, dibuat dari
  Settings -> Account -> MCP access tokens.
- Database hanya menyimpan hash SHA-256, prefix, scope, expiry, dan
  status revoke. Token mentah hanya ditampilkan sekali saat dibuat.
- Scope yang tersedia: `profile:read`, `collab:read`, dan `tasks:read`.
  Token lama hanya punya scope yang dipilih saat token dibuat. Buat token
  baru kalau butuh scope tambahan.
- `get_my_profile` (`profile:read`): username, full name, bio, profile
  detail, photo URL, skills, dan social links publik. Email, role, dan
  field internal tidak dikirim.
- `search_collaborations`, `get_collaboration`, dan
  `list_my_collaborations` (`collab:read`): collaboration open yang
  visible, ditambah collaboration non-open yang user miliki atau ikuti
  sebagai accepted member. `list_my_collaborations` tidak memasukkan
  aplikasi pending. Email, applicant, daftar member, dan
  `communication_url` tidak dikirim.
- `list_my_tasks` (`tasks:read`): task yang di-assign ke user atau
  dibuat user, hanya di planner aktif yang masih bisa user akses sebagai
  owner atau accepted member. Defaultnya task open. Isi blok task tidak
  dikirim.
- Setiap `tools/call` dicatat di `mcp_audit_logs` tanpa payload.
- JWT login web ditolak di `/mcp`. Token MCP juga bukan pengganti
  JWT login web.
- Write tools belum masuk slice ini.

## OAuth 2.1 untuk client MCP (Claude)

Authorization server backend-native, ikut `MCP_ENABLED`
(`MCP_OAUTH_ENABLED=0` untuk mematikannya saja):

- Discovery: `GET /.well-known/oauth-protected-resource[/mcp]` dan
  `GET /.well-known/oauth-authorization-server`. Request `/mcp` tanpa
  auth membalas 401 dengan `WWW-Authenticate` berisi
  `resource_metadata` dan scope
  `profile:read collab:read tasks:read offline_access`.
- Client dikenali lewat CIMD (client_id berupa URL https dokumen
  metadata, di-fetch dengan guard SSRF dan di-cache) atau Dynamic
  Client Registration `POST /oauth/register`. Redirect URI wajib
  https atau http loopback; loopback cocok tanpa memedulikan port.
- `GET /oauth/authorize` memvalidasi PKCE S256, scope, dan resource,
  lalu redirect ke halaman consent frontend
  (`MCP_CONSENT_URL?request_id=...`). Consent dibaca dan diputuskan
  lewat `GET/POST /api/oauth/authorize/:requestId[/approve|/deny]`
  dengan JWT login web. Approve boleh memberi subset scope.
- `POST /oauth/token` (form) menukar code sekali pakai (5 menit)
  jadi access token opaque 60 menit terikat audience resource MCP,
  plus refresh token bila `offline_access` diberikan. Refresh
  berotasi; token lama yang dipakai lagi mencabut seluruh family
  (batas family 30 hari). `POST /oauth/revoke` mencabut token.
- Aplikasi terhubung tampil di `GET /api/settings/mcp-connections`
  dan bisa dicabut lewat `DELETE /api/settings/mcp-connections/:id`.
- Code, token, client secret, dan request_id consent hanya disimpan
  sebagai hash SHA-256. Audit `tools/call` mencatat client OAuth
  tanpa payload.

Tool diagnostik Fase 0 tetap ada:

- `underflow_ping`
- `underflow_server_info`

## Migration lokal

Dari root repo backend:

```powershell
php database/apply-one.php 20261212_mcp_pat_audit.sql
php database/apply-one.php 20261212_mcp_oauth.sql
```

Migration aditif dan idempotent. Menjalankannya lagi akan menjawab
`sudah applied`.

## Menyalakan di lokal

Di `.env` lokal backend:

```env
MCP_ENABLED=1
MCP_PAT_ENABLED=1
MCP_OAUTH_ENABLED=1
MCP_WRITE_ENABLED=0
MCP_SENSITIVE_TOOLS_ENABLED=0
MCP_ISSUER_URL=http://127.0.0.1:8000
MCP_RESOURCE_URL=http://127.0.0.1:8000/mcp
MCP_CONSENT_URL=http://localhost:3000/oauth/consent
```

Restart backend lokal setelah mengubah `.env`, karena env dibaca saat
server start. Lalu login frontend lokal, buka Settings -> Account,
buat token MCP, dan salin token mentahnya sekali itu.

## Claude.ai lewat tunnel HTTPS

Client browser seperti Claude.ai mengirim header `Origin`, dan guard
MCP memvalidasinya. Origin loopback selalu boleh untuk dev lokal.
`https://claude.ai` hanya boleh bila issuer/resource MCP adalah
HTTPS publik, atau bila disebut eksplisit di `MCP_ALLOWED_ORIGINS`
(pisah koma). Origin lain ditolak 403 `origin_forbidden`, dan
preflight `OPTIONS` untuk origin yang boleh membalas header CORS
endpoint MCP, discovery, dan OAuth.

Untuk tunnel Cloudflare ke backend lokal, arahkan hostname tunnel ke
`http://127.0.0.1:8000`, lalu set di `.env` backend:

```env
MCP_ENABLED=1
MCP_PAT_ENABLED=1
MCP_OAUTH_ENABLED=1
MCP_ISSUER_URL=https://mcp-underflow.lorem.web.id
MCP_RESOURCE_URL=https://mcp-underflow.lorem.web.id/mcp
```

`MCP_ALLOWED_ORIGINS` tidak wajib di mode ini karena issuer/resource
sudah HTTPS publik. Restart backend setelah mengubah `.env`, lalu
tambahkan custom connector di Claude.ai dengan URL
`https://mcp-underflow.lorem.web.id/mcp`.

Token dev env Fase 0 masih bisa dipakai untuk tool diagnostik
non-production:

```env
MCP_DEV_TOKEN_HASH=<sha256-token-dev>
MCP_DEV_TOKEN_EXPIRES_AT=<unix-timestamp>
MCP_DEV_SCOPES=mcp:dev
```

Token dev tidak punya user, jadi tidak bisa memanggil tool data.

## Contoh request

Ganti `<pat>` dengan token mentah dari Settings. Header wajib:
`Content-Type: application/json`, `MCP-Protocol-Version: 2026-07-28`,
`Mcp-Method: tools/call`, `Mcp-Name: get_my_profile`, dan
`Authorization: Bearer <pat>`. Body JSON-RPC `tools/call` dengan
`name: get_my_profile`, `arguments: {}`, dan `_meta` berisi
protocolVersion, clientInfo, dan clientCapabilities.

## Test

```powershell
php scripts/test-mcp-fase0.php
php scripts/test-mcp-origin.php
php scripts/test-mcp-fase1.php
php scripts/test-mcp-collab-tasks.php
php scripts/test-mcp-oauth.php
php scripts/test-mcp-oauth-http.php
php scripts/test-mcp-legacy.php
```

Test Fase 1, collab/tasks, dan OAuth memakai database lokal, membuat
data sementara, lalu membersihkannya. Test OAuth HTTP butuh backend
lokal yang sedang jalan.
