---
name: pipecat
description: Pipecat (pipecat-ai/pipecat) — framework agent suara/video real-time Python. Terinstall 2026-12-16 di VM ini.
---

# Pipecat

- Repo: `~/workspace/ai-tools/pipecat/` (clone pipecat-ai/pipecat, commit 3702e3f saat instal)
- Paket resmi PyPI `pipecat-ai` **1.18.0** di venv per repo: `~/workspace/ai-tools/pipecat/.venv`
- Python VM 3.12.3 (syarat repo >=3.11). Tanpa GPU tidak masalah untuk pipeline cloud API.
- Bukti: `import pipecat` OK, `Pipeline` + `TextFrame` import OK (2026-12-16).

## Pakai
```bash
~/workspace/ai-tools/pipecat/.venv/bin/python script.py
# extras layanan tertentu, mis: pip install "pipecat-ai[openai,deepgram,cartesia,daily]"
```
Instal ulang/update pakai `TMPDIR=~/workspace/.tmp-pip` (disk-backed).

## Kebutuhan key/akun
- Library-nya gratis/open-source, tanpa akun Pipecat untuk lokal.
- Bot suara nyata butuh API key penyedia pilihan: LLM (OpenAI/Anthropic/Gemini/dll), STT (Deepgram/AssemblyAI/dll), TTS (Cartesia/ElevenLabs/dll), transport (Daily/LiveKit/WebSocket). Lihat `env.example` di repo. Key jangan lewat chat; user isi sendiri / vault.
- Skill terkait yang sudah ada: `pipecat-init`, `pipecat-talk`, `pipecat-deploy` (beda dari catatan ini).
