---
name: browser-use
description: Browser Use (browser-use/browser-use) — agent AI pengendali browser Python. Terinstall 2026-12-16 di VM ini.
---

# Browser Use

- Repo: `~/workspace/ai-tools/browser-use/` (clone dangkal --depth 1, commit b9e1469 saat instal)
- Paket resmi PyPI `browser-use` **1.0.12** di venv per repo: `~/workspace/ai-tools/browser-use/.venv`
- Python VM 3.12.3. Tanpa GPU tidak masalah (LLM lewat API).
- Bukti: `from browser_use import Agent, Browser` OK (2026-12-16).

## Chromium di VM ini
Tidak download browser baru. Pakai Chromium Playwright yang sudah ada:
`~/.cache/ms-playwright/chromium-1255/chrome-linux64/chrome` (Chrome for Testing 159.0.8154.6)
```python
from browser_use import Agent, Browser
browser = Browser('chromium', executable_path='/home/hatch/.cache/ms-playwright/chromium-1255/chrome-linux64/chrome')
```
Headless otomatis kalau tanpa display. Perhatian README: `Browser('chromium')` membuka port debug CDP tanpa auth di 127.0.0.1 — jangan tinggalkan jalan lama di mesin bersama; tutup setelah tugas.

## Pakai
```bash
~/workspace/ai-tools/browser-use/.venv/bin/python script.py
```
Instal ulang/update pakai `TMPDIR=~/workspace/.tmp-pip` (disk-backed).

## Kebutuhan key/akun
- Library gratis MIT, tanpa akun untuk browser lokal.
- Agent butuh LLM: `BROWSER_USE_API_KEY` (cloud mereka) ATAU key provider sendiri (OpenAI/Anthropic/Gemini) ATAU model lokal via endpoint OpenAI-compatible (mis. Ollama). Browser Use Cloud (browser hosted) berbayar terpisah.
- Key jangan lewat chat; user isi sendiri / vault. Jangan jalankan agent untuk login/pembelian tanpa izin eksplisit user.
