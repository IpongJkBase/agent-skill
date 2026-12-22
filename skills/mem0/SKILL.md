---
name: mem0
description: Mem0 memory layer untuk AI agent — simpan/cari memori jangka panjang per user. Use when agent perlu ingatan persisten lintas sesi.
---

# Mem0 (terinstall 2026-12-16)

- Repo: `~/workspace/ai-tools/mem0/` (clone dangkal mem0ai/mem0)
- Paket: `mem0ai 2.2.1` di venv repo. Python: `~/workspace/ai-tools/mem0/.venv/bin/python`
- Bukti: `from mem0 import Memory, MemoryClient` OK.
- Pakai lokal: `Memory.from_config({...})` — butuh LLM + embedder yang dikonfigurasi (default OpenAI, jadi perlu `OPENAI_API_KEY` atau ganti provider lokal/lain di config) + vector store (default Qdrant lokal).
- Cloud: `MemoryClient(api_key=...)` butuh akun + API key Mem0 Platform (app.mem0.ai). Belum dibuat, jangan daftar tanpa perintah user.
- Ekstra: `pip install mem0ai[nlp]` untuk hybrid search BM25 (belum diinstall).
- Jangan jalankan `make bootstrap`/docker server dari repo tanpa perintah; self-hosted auth aktif default.
