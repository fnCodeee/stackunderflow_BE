# Underflow MCP dev lokal

Endpoint `POST /mcp` stateless mengikuti arah MCP 2026-07-28: tanpa
`initialize`, tanpa session, `server/discover`, `tools/list`, dan
`tools/call`.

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
- OAuth publik, consent, dan write tools belum masuk slice ini.

Tool diagnostik Fase 0 tetap ada:

- `underflow_ping`
- `underflow_server_info`

## Migration lokal

Dari root repo backend:

```powershell
php database/apply-one.php 20261212_mcp_pat_audit.sql
```

Migration aditif dan idempotent. Menjalankannya lagi akan menjawab
`sudah applied`.

## Menyalakan di lokal

Di `.env` lokal backend:

```env
MCP_ENABLED=1
MCP_PAT_ENABLED=1
MCP_WRITE_ENABLED=0
MCP_SENSITIVE_TOOLS_ENABLED=0
MCP_RESOURCE_URL=http://127.0.0.1:8000/mcp
```

Restart backend lokal setelah mengubah `.env`, karena env dibaca saat
server start. Lalu login frontend lokal, buka Settings -> Account,
buat token MCP, dan salin token mentahnya sekali itu.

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
php scripts/test-mcp-fase1.php
php scripts/test-mcp-collab-tasks.php
```

Test Fase 1 dan collab/tasks memakai database lokal, membuat data
sementara, lalu membersihkannya.
