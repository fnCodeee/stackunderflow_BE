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
  endpoint PAT dev (route ini mati di production; UI Settings tidak menampilkannya).
- Database hanya menyimpan hash SHA-256, prefix, scope, expiry, dan
  status revoke. Token mentah hanya ditampilkan sekali saat dibuat.
- Scope read: `profile:read`, `collab:read`, dan `tasks:read`.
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
- `list_planner_members` (`tasks:read`): owner dan accepted member satu
  collaboration beserta role planner `owner`/`pm`/`member`, hanya untuk
  owner atau accepted member collaboration itu. Email tidak dikirim.
  Planner yang belum aktif dilaporkan `planner_enabled: false`.
- Setiap `tools/call` dicatat di `mcp_audit_logs` tanpa payload.
- JWT login web ditolak di `/mcp`. Token MCP juga bukan pengganti
  JWT login web.
- Scope write: `tasks:write`, `collab:write`, `posts:write`, dan
  `applications:write`. Scope sensitif: `applicants:read`. Token dan
  koneksi OAuth lama tidak otomatis mendapat scope baru; buat token baru
  atau reconnect dan setujui consent baru.
- Tool tulis (`create_task`, `update_task`, `complete_task`,
  `reopen_task`, `set_planner_member_role`, `create_skill`, `create_collaboration`, `create_post`,
  `apply_to_collaboration`) hanya tampil dan jalan bila
  `MCP_WRITE_ENABLED=1`. Panggilan tanpa `confirm=true` mengembalikan
  preview `confirmation_required` tanpa mengubah data; ulangi persis
  `confirm_arguments` dari preview setelah user menyetujui. Preview
  membawa `confirmation_token` sekali pakai dari server, berlaku 300
  detik dan terikat user, client, tool, idempotency key, dan hash
  argumen persis. Confirm tanpa token itu, token kedaluwarsa, atau
  argumen yang berubah ditolak.
  `idempotency_key` wajib dan sama antara preview dan confirm:
  pengulangan confirm yang sama mengembalikan hasil tersimpan, key sama
  dengan argumen berbeda ditolak `idempotency_conflict`.
- Aturan planner mengikuti web: member hanya assign diri sendiri,
  owner/PM boleh assign orang lain; judul/deskripsi hanya creator atau
  owner; tanggal/selesai hanya assignee, owner, atau PM. Planner harus
  aktif dan assignee harus owner atau accepted member.
- `set_planner_member_role` (`tasks:write`, scope lama yang sama) hanya
  untuk owner collaboration: target accepted member bisa diubah jadi
  `pm` atau kembali `member`, planner harus aktif, dan role owner tidak
  bisa diubah. Preview, confirm, idempotency, dan audit sama seperti
  tool tulis lain.
- `list_skills` (`collab:read`) mengembalikan skill system plus
  private custom milik token owner (private orang lain tidak pernah
  keluar), lengkap dengan `private_count`/`private_limit`.
  `create_skill` (`collab:write`) membuat private custom skill seperti
  Add a skill di web: SkillGuard yang sama, maksimal 20 per user,
  nama yang sudah ada dikembalikan apa adanya (`status: exists`)
  tanpa duplikat, dan skill baru ter-link ke profil pemilik. Id dari
  keduanya dipakai di `create_collaboration` `skills_needed`.
- `create_collaboration` dan `create_post` publish-first lalu masuk
  antrean AI moderator, sama seperti jalur web. `apply_to_collaboration`
  hasilnya pending, tidak pernah auto-accept.
- `list_applicants` dan `get_applicant` hanya tampil dan jalan bila
  `MCP_SENSITIVE_TOOLS_ENABLED=1`, hanya untuk owner collaboration.
  Yang keluar pitch, status, waktu apply, profil publik, skill, dan
  social link publik. Email tidak pernah keluar.
- Audit mencatat status `preview` selain `success`/`failure`, tetap
  tanpa payload.

## OAuth 2.1 untuk client MCP (Claude)

Authorization server backend-native, ikut `MCP_ENABLED`
(`MCP_OAUTH_ENABLED=0` untuk mematikannya saja):

- Discovery: `GET /.well-known/oauth-protected-resource[/mcp]` dan
  `GET /.well-known/oauth-authorization-server`. Request `/mcp` tanpa
  auth membalas 401 dengan `WWW-Authenticate` berisi
  `resource_metadata` dan scope
  `profile:read collab:read tasks:read tasks:write collab:write posts:write applications:write applicants:read offline_access`.
- Client dikenali lewat CIMD (client_id berupa URL https dokumen
  metadata, di-fetch dengan guard SSRF dan di-cache) atau Dynamic
  Client Registration `POST /oauth/register`. Redirect URI wajib
  https atau http loopback; loopback cocok tanpa memedulikan port.
- `GET /oauth/authorize` memvalidasi PKCE S256, scope, dan resource,
  lalu redirect ke halaman consent frontend
  (`MCP_CONSENT_URL?request_id=...`). Consent dibaca dan diputuskan
  lewat `GET/POST /api/oauth/authorize/:requestId[/approve|/deny]`
  dengan JWT login web. Halaman consent adalah scope picker: read
  tercentang default, write, applicants, dan offline access opt-in.
  Approve wajib mengirim subset scope eksplisit; kosong ditolak.
  Authorize atau metadata client tanpa scope hanya mendapat tiga
  scope read, tidak pernah write/applicants/offline.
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
php database/apply-one.php 20261212_mcp_write_idempotency.sql
php database/apply-one.php 20261213_mcp_security_p0.sql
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

Untuk tool tulis set `MCP_WRITE_ENABLED=1`, dan untuk tool applicants
set `MCP_SENSITIVE_TOOLS_ENABLED=1`. Restart backend lokal setelah
mengubah `.env`, karena env dibaca saat server start. Setelah itu
reconnect connector di Claude.ai supaya consent baru memuat scope
write/applicants; koneksi lama tetap read-only. Lalu login frontend lokal, buka Settings -> Account,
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
php scripts/test-mcp-write.php
php scripts/test-mcp-security-p0.php
```

Test Fase 1, collab/tasks, dan OAuth memakai database lokal, membuat
data sementara, lalu membersihkannya. Test OAuth HTTP butuh backend
lokal yang sedang jalan.

## Security P0

- Rate limit MCP per menit: IP 120, IP tanpa auth 30, user 60,
  client 60, read per user+client+tool 60, applicants 20, preview
  write 20, confirm write 10. Lewat batas membalas 429 dengan
  `Retry-After`. Limiter fail-closed: tabel belum ada atau DB error
  membalas 503, jadi migration security wajib jalan sebelum MCP
  dinyalakan.
- Kuota harian khusus MCP per user (UTC), hanya write terkonfirmasi
  yang sukses: post 10, collaboration 5, apply 20, create task 50,
  update task 100, complete task 100, reopen task 50, ganti role
  planner 20, custom skill 20. Web Underflow tidak ikut dibatasi.
- Body request MCP maksimal 131072 byte, respons maksimal 262144
  byte, timeout eksekusi 10 detik, pagination page maksimal 20 dan
  limit maksimal 25 (applicants 20).
- Isi dari user di hasil tool adalah data tidak tepercaya, bukan
  instruksi untuk AI. Server instructions menyatakan itu eksplisit.
- PAT hanya dev: route dan auth PAT mati bila `APP_ENV=production`,
  `MCP_ENABLED=0`, atau `MCP_PAT_ENABLED=0`.
