# Underflow MCP Fase 0 (dev lokal)

Fase 0 adalah spike protokol. Endpoint `POST /mcp` stateless mengikuti arah MCP 2026-07-28: tanpa `initialize`, tanpa session, `server/discover`, `tools/list`, dan `tools/call`.

Tool yang tersedia hanya diagnostik aman:

- `underflow_ping`
- `underflow_server_info`

Tool data privat seperti profile, applicant, inbox, dan task belum dibuka. Itu menunggu Fase 1 OAuth, scope, consent, audit, dan service layer.

## Menyalakan di lokal

Buat token dev acak sendiri, lalu simpan hanya hash SHA-256 dan expiry Unix timestamp di `.env` lokal:

```env
MCP_ENABLED=1
MCP_WRITE_ENABLED=0
MCP_SENSITIVE_TOOLS_ENABLED=0
MCP_RESOURCE_URL=http://127.0.0.1:8000/mcp
MCP_DEV_TOKEN_HASH=<sha256-token-dev>
MCP_DEV_TOKEN_EXPIRES_AT=<unix-timestamp>
MCP_DEV_SCOPES=mcp:dev
```

Contoh membuat hash dengan PHP:

```powershell
php -r "$t=bin2hex(random_bytes(32)); echo $t, PHP_EOL, hash('sha256', $t), PHP_EOL;"
```

Baris pertama output adalah token mentah untuk client, baris kedua hash untuk `.env`. Jangan commit `.env` atau token mentah. Token dev ini ditolak saat `APP_ENV=production`. JWT login web tidak diterima di `/mcp`.

## Contoh request

```powershell
curl.exe -X POST http://127.0.0.1:8000/mcp `
  -H "Content-Type: application/json" `
  -H "MCP-Protocol-Version: 2026-07-28" `
  -H "Mcp-Method: tools/list" `
  -H "Authorization: Bearer <token-dev>" `
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{"_meta":{"io.modelcontextprotocol/protocolVersion":"2026-07-28","io.modelcontextprotocol/clientInfo":{"name":"curl","version":"1.0.0"},"io.modelcontextprotocol/clientCapabilities":{}}}}'
```

`server/discover`, `tools/list`, dan `tools/call` wajib token dev yang belum kedaluwarsa dan punya scope `mcp:dev`.

## Test

```powershell
php scripts/test-mcp-fase0.php
```

Test ini tidak butuh server HTTP, database, frontend, atau WebSocket.
