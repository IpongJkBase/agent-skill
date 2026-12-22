---
name: composio
description: Composio — SDK untuk memberi agent akses tool/integrasi 2000+ aplikasi (Gmail, GitHub, Slack, dll) lewat sesi per user. Use when agent perlu bertindak di aplikasi eksternal via Composio.
---

# Composio (terinstall 2026-12-16)

- Repo: `~/workspace/ai-tools/composio/` (clone dangkal blobless ComposioHQ/composio, branch `next`, commit `1ac8d8a`, ~309 MB sebelum venv). Monorepo: `python/`, `ts/`, docs, examples.
- SDK resmi Python: `composio 0.36.2` (+ `composio-client 2.6.1`) di venv repo. Python: `~/workspace/ai-tools/composio/.venv/bin/python` (Python 3.12.3)
- Bukti: `from composio import Composio` OK tanpa API key; `importlib.metadata.version('composio')` = `0.36.2`.
- Install ulang: `TMPDIR=$HOME/workspace/.tmp-pip ~/workspace/ai-tools/composio/.venv/bin/python -m pip install composio`
- BUTUH akun + API key untuk pemakaian nyata: ambil `COMPOSIO_API_KEY` dari dashboard https://dashboard.composio.dev/settings, lalu set sebagai env `COMPOSIO_API_KEY` (jangan hardcode / jangan kirim di chat). Belum ada key yang dimasukkan, belum daftar/login.
- Contoh dasar (setelah key ada):
  ```python
  from composio import Composio
  composio = Composio(provider=...)  # provider agent, baca COMPOSIO_API_KEY dari env
  session = composio.create(user_id="user_123")
  tools = session.tools()
  ```
  Provider agent opsional terpisah, mis. `composio-openai-agents` + `openai-agents` (belum diinstall).
- VM ini: Linux, Python 3.12, tanpa GPU (tidak perlu — SDK client ke cloud Composio), proxy env terpasang (http/https/all_proxy) dan clone+pip jalan lewat proxy itu.
