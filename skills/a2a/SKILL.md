---
name: a2a
description: Protokol Agent2Agent (A2A) — komunikasi antar AI agent via JSON-RPC/HTTP + Agent Card. Use when agent perlu saling memanggil/menemukan kemampuan agent lain.
---

# A2A (terinstall 2026-12-16)

- Repo: `~/workspace/ai-tools/A2A/` (clone dangkal a2aproject/A2A) — isinya spesifikasi + docs, BUKAN SDK.
- SDK resmi Python terpisah: `a2a-sdk 1.4.1` di venv repo. Python: `~/workspace/ai-tools/A2A/.venv/bin/python`
- Bukti: `from a2a.types import AgentCard` OK.
- Konsep: Agent Card (discovery kemampuan), JSON-RPC 2.0 over HTTP(S), streaming SSE, push notification async.
- Tidak butuh API key/akun untuk protokolnya; key hanya kalau agent yang dipanggil minta auth sendiri.
- SDK lain: JS `@a2a-js/sdk`, Go, Java, .NET, Rust (lihat README repo).
