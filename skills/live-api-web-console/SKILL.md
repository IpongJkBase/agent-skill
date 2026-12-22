---
name: live-api-web-console
description: Google Gemini Live API Web Console — app web React untuk mencoba Gemini Live API (audio/video realtime). Use when user mau menjalankan/mengutak-atik console Live API Gemini.
---

# Live API Web Console (terinstall 2026-12-16)

- Repo: `~/workspace/ai-tools/live-api-web-console/` (google-gemini/live-api-web-console, commit 0a4542f)
- Stack: React 18.3.1 + react-scripts 5.0.1 (Create React App, BUKAN Vite), @google/genai 0.14.0, TypeScript 5.6.3.
- Bukti install: `npm install --ignore-scripts` OK, 1543 packages, node_modules 488 MB. Node v24.22.1, npm 10.9.4.
  - Install biasa GAGAL di postinstall `test-server-sdk`: download binary dari github.com kena proxy VM (Host header mismatch hatch-egress-proxy). Pakai `--ignore-scripts`; binary test-server itu tidak dibutuhkan untuk build/jalan app.
  - Selalu set `TMPDIR=$HOME/workspace/.tmp-npm` untuk npm di VM ini.
- Bukti build: `npm run build` (CI=false, GENERATE_SOURCEMAP=false) SUKSES — "Compiled with warnings" (1 warning eslint unused var), output `build/` 2.3 MB, main.js gzip 704.48 kB.
- Jalan dev: `cd ~/workspace/ai-tools/live-api-web-console && npm start` → http://localhost:3000 (butuh browser + mic/kamera untuk fitur Live).
- Butuh Gemini API key (gratis dari aistudio.google.com/apikey) di file `.env` repo untuk benar-benar connect ke Live API. Key TIDAK dimasukkan saat install 2026-12-16; user isi sendiri / lewat secure vault, jangan paste di chat.
- Catatan VM: Linux tanpa GPU tidak masalah (semua inferensi di cloud Gemini), tapi mic/kamera tidak ada di VM — pemakaian nyata dari browser user. Proxy env VM bisa mengganggu download binary postinstall (lihat di atas).
