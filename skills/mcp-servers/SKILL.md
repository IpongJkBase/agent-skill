---
name: mcp-servers
description: Model Context Protocol reference servers — monorepo server MCP contoh resmi (everything, fetch, filesystem, git, memory, sequentialthinking, time). Use when user mau menjalankan/mempelajari server MCP referensi.
---

# MCP Servers (terinstall terbukti 2026-12-16)

- Repo: `~/workspace/ai-tools/mcp-servers/` (modelcontextprotocol/servers, clone ulang lengkap --depth 1 blobless 2026-12-16, folder src/ ada 7 server)
- Server contoh: everything, fetch (Python), filesystem, git (Python), memory, sequentialthinking, time (Python). Contoh edukasi, bukan production. Tanpa API key/akun.
- Terbukti jalan via npx + handshake MCP initialize/tools/list:
  - `npx -y @modelcontextprotocol/server-filesystem <folder-izin>` — secure-filesystem-server 2.4.3, tools read_file dll
  - `npx -y @modelcontextprotocol/server-memory` — memory-server 2.2.3, tools create_entities dll
- Server bicara stdio ke MCP client; jalan sendiri di terminal terlihat hang menunggu client. Coba-coba pakai MCP Inspector.
- VM: Node 24, Python 3.12, tanpa GPU cukup. Set TMPDIR disk-backed untuk npm.
