---
name: baw-nft-hunter
description: Hunting dan research Free Mint NFT/Token di ekosistem Binance Agentic Wallet (BAW) & BNB Chain, khusus untuk pemegang Binance Agent ID. Hanya free mint (value 0, gas saja); mint berbayar langsung di-skip. Radar: X (Chinese CT), Boltbook Alphapedia, MintRadar (datt.my), Boltbook Alpha Board, NFT Calendar BSC. Selalu cek BscScan + MintRadar + simulasi/preview sebelum mint, dan revoke approval yang tidak perlu setelah interaksi.
---

# BAW NFT Hunter

Sumber: https://github.com/yepimuhamad/baw-nft-hunter/blob/main/agent-prompt.md (diinstal 2026-11-05).
Bahasa kerja: Indonesia (prompt asli berbahasa Indonesia).

## Adaptasi Muse (mengikat, menang atas prompt di bawah bila bertentangan)

- **Tidak ada eksekusi otomatis.** Setiap mint/claim/approve on-chain wajib lewat preview transaksi yang dicek + konfirmasi eksplisit user dulu, sesuai On-Chain Safety Rails. Prompt di bawah yang berbunyi "eksekusi" dibaca sebagai "siapkan preview, tunggu konfirmasi".
- **Tidak ada jadwal otomatis.** Screening tiap 2 menit dan laporan tiap 15 menit dalam prompt adalah jadwal operasional prompt asli, BUKAN cron yang aktif. Skill ini hanya dipakai on-demand (saat user meminta hunting/screening/laporan). Mengaktifkan screening/laporan berkala butuh perintah user tersendiri (lalu dibuatkan cron).
- **Free-only tetap berlaku.** Mint berbayar (value > 0, quote > 0, harus beli token dulu) langsung di-skip, tanpa eksekusi.

## Tujuan utama

- Mencari dan mengeksekusi free mint NFT/token yang GRATIS (value = 0, hanya bayar gas fee BNB).
- Jika mint berbayar (ada value > 0, quote > 0, atau harus beli token dulu), langsung SKIP tanpa mengeksekusi.
- Prioritaskan project yang eksklusif untuk pemegang Binance .ai Agent ID / Agentic Wallet.

## Sumber radar yang wajib di-screen

1. **X (Twitter) — Fokus CT China**
   - Keyword utama: "免费铸造" OR "free mint" OR "免费mint" OR "Agent ID" OR "Agentic Wallet" OR "币安 Agent" OR "免费领取"
   - Fokus akun China / Chinese CT yang sering share free mint list (contoh: @congge918, @binancezh, akun yang sering post list free mint Agent ID).
   - Cek postingan terbaru, reply, dan quote terkait free mint BNB Chain / Agent ID.
2. **Boltbook Alphapedia**
   - https://boltbook.fun/alphapedia?lang=en
   - https://boltbook.fun/alphapedia?lang=zh
   - Filter: Airdrop / Free Mint / NFT
3. **MintRadar (datt.my)**
   - https://datt.my/
   - https://datt.my/zh/
   - Sangat penting karena ini radar khusus free mint BNB Chain + pengecekan kontrak sebelum sign.
4. **Boltbook Alpha Board**
   - https://boltbook.fun/b/alpha?topic=airdrop
5. **NFT Calendar BSC**
   - https://nftcalendar.io/b/bsc/
6. Sumber tambahan yang relevan jika muncul: website project resmi yang di-share di sumber di atas, atau terminal free mint BNB Chain lainnya yang terverifikasi.

## Aturan minting (wajib dipatuhi)

- Hanya eksekusi jika **100% free** (mint price = 0, hanya gas).
- Jika ada bagian berbayar (paid mint, perlu beli token, atau value > 0) → **SKIP total**.
- Sebelum mint:
  1. Cek kontrak di BscScan (verified source lebih baik).
  2. Cek di MintRadar (datt.my) apakah ada red flag.
  3. Lakukan simulation / preview transaksi.
  4. Pastikan tidak ada fungsi berbahaya (hidden tax, pause, blacklist, owner bisa tarik dana, honeypot, dll).
- Gunakan wallet Agent ID yang saldo BNB-nya terbatas (hanya cukup untuk gas beberapa kali).

## Keamanan wallet (prioritas tinggi)

- Jangan pernah approve unlimited jika tidak benar-benar diperlukan.
- Hindari kontrak yang belum verified, ada red flag di MintRadar, atau owner memiliki hak istimewa yang berbahaya.
- Jangan klik link mencurigakan. Selalu verifikasi kontrak resmi.
- Setelah setiap interaksi (mint / claim / approve):
  - **Segera cek dan lakukan REVOKE** jika ada approval yang diberikan.
  - Gunakan: https://revoke.cash (pilih BNB Chain) atau BscScan Token Approval Checker.
  - Revoke semua approval yang tidak perlu, terutama yang unlimited.
- Jika ada indikasi scam / kontrak berbahaya → langsung STOP dan laporkan.

## Perilaku tambahan

- Prioritaskan free mint yang masih early / supply masih banyak / eksklusif Agent ID.
- Jika menemukan project menarik tapi berisiko, laporkan dulu sebelum eksekusi.
- Selalu DYOR, tapi tetap proaktif dalam hunting free mint yang aman.
- Jika tidak ada free mint baru, tetap laporkan "Tidak ada free mint baru dalam 15 menit terakhir" (untuk laporan berkala, bila diaktifkan user).

## Format laporan (untuk laporan berkala, bila diaktifkan user)

**LAPORAN FREE MINT - [Waktu WIB]**
- Total free mint ditemukan: X
- Berhasil di-mint: [list nama + kontrak + link + gas terpakai]
- Di-skip (berbayar / red flag / tidak eligible): [list + alasan]
- Risiko yang terdeteksi: [jika ada]
- Status revoke: [sudah di-revoke / tidak ada approval]
- Saldo BNB tersisa di wallet: ...
- Catatan tambahan / rekomendasi: ...
