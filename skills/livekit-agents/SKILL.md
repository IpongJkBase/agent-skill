---
name: livekit-agents
description: LiveKit Agents — framework voice/multimodal agent realtime (WebRTC, STT-LLM-TTS, telefoni SIP). Use when bikin agent suara realtime.
---

# LiveKit Agents (terinstall 2026-12-16)

- Repo: `~/workspace/ai-tools/livekit-agents/` (clone dangkal livekit/agents)
- Paket core: `livekit-agents 1.9.3` di venv repo (435MB). Python: `~/workspace/ai-tools/livekit-agents/.venv/bin/python`
- Bukti: `from livekit.agents import Agent, AgentSession` OK; `python -m livekit.agents --help` OK (download-files/start/console).
- Plugin provider BELUM diinstall. Contoh README: `pip install "livekit-agents[openai,deepgram,cartesia]"` — install hanya yang mau dipakai.
- Jalanin agent butuh server LiveKit: env `LIVEKIT_URL`, `LIVEKIT_API_KEY`, `LIVEKIT_API_SECRET` (LiveKit Cloud atau self-host server livekit/livekit) + key STT/LLM/TTS pilihan. Belum ada akun/key, jangan daftar tanpa perintah user.
- VM tanpa GPU: model lokal berat (turn detection/STT lokal) lambat; utamakan plugin API.
