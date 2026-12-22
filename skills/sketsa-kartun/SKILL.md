---
name: sketsa-kartun
description: Bikin video sketsa komedi kartun 2D 9:16 gaya TikTok Indonesia (obrolan dua atau tiga tokoh berkepala besar, potong keras tiap kalimat, gambar lebar bergantian dengan close-up miring berlatar buram, teks tulisan tangan kecil di bawah tokoh) dari naskah berbentuk data. Kit Canvas/TypeScript ditulis dari nol, 513 pemeran orisinal (13 bintang dan 500 bangkitan, tiap pemeran punya peran, sifat, emosi bawaan, baju dan saran suara), 20 emosi, 11 pose, 5 latar, gerak mulut otomatis dari teks, suara ElevenLabs atau ocehan sintetis. Pakai saat user minta sketsa kartun, animasi cerita lucu, kartun obrolan warung/kampung/kelas, "bikin kayak akun kartun TikTok", video lawakan 15 sampai 120 detik, atau menambah pemeran, emosi, pose, latar baru.
---

# Sketsa Kartun

Dari naskah obrolan jadi video kartun 1080x1920. Kamu menulis **data** (siapa bicara, kapan, emosinya apa), mesin yang menggambar.

## Alur kerja

1. **Tulis naskah** lucu 15 sampai 60 detik. Aturan menulisnya ada di `panduan/gaya.md` (baca ini dulu, sekali).
2. **Pilih pemeran** dari `panduan/katalog-pemeran.md` menurut peran dan sifat (misalnya nenek galak, bocah polos, pedagang pelit). Sifat menentukan cara dia ngomong, jadi tulis dialognya sesuai kolom "Cara ngomong".
3. **Isi `naskah.json`**: salin `contoh/warung/` jadi folder baru, ubah isinya. Bentuk datanya di `panduan/naskah.md`.
4. **Lihat dulu sebelum render**: buat lembar periksa, buka gambarnya, perbaiki.
   ```bash
   sh scripts/bundle.sh proyek/adegan.ts proyek/adegan.js
   node scripts/lembar.mjs --bundle proyek/adegan.js --call Sketsa.lembar --size 2160x1536 --out proyek/lembar.png
   ```
   Tanpa `--mode`, lembar berisi satu gambar di tengah tiap baris. `--mode "0.8,2.6,6.5"` untuk detik tertentu.
5. **Suara**. Pakai ElevenLabs kalau tersedia: satu take per tokoh, dipotong per kalimat dengan `scripts/potong-suara.cjs`, lalu `scripts/susun-suara.cjs` menyusun treknya DAN menulis ulang waktu tiap baris supaya mulut pas. Kalau tidak ada: `node scripts/celoteh.cjs proyek/naskah.json proyek/suara.wav` membuat ocehan sementara. Langkah lengkap di `panduan/suara.md`.
6. **Render**: `node scripts/render.mjs --bundle proyek/adegan.js --audio proyek/suara.wav --out proyek/video.mp4`
7. **Periksa hasil** sebelum bilang selesai: `sh scripts/cek-video.sh proyek/video.mp4`, lalu buka gambar ikhtisar yang dibuatnya. Laporkan apa yang kamu lihat, bukan cuma angkanya.

## Yang wajib dipegang

- **Satu kalimat, satu gambar.** Tiap baris naskah = satu potongan. Jangan ada baris lebih dari 3,5 detik; pecah kalimatnya.
- **Lebar lalu dekat.** Buka dengan gambar lebar supaya penonton tahu tempat dan siapa saja. Sesudah itu bergantian. Kalimat pamungkas selalu close-up.
- **Emosi harus diisi.** Baris tanpa `emosi` atau `reaksi` membuat wajah datar. Pendengar juga bereaksi.
- **Teks pendek.** Maksimal sekitar 40 huruf per baris naskah (jadi 2 baris di layar), huruf kecil semua.
- **Pemeran orisinal.** Pakai pemeran dari katalog atau buat sendiri. Jangan meniru tokoh, logo, atau nama kanal milik kreator lain. `tanda` diisi nama kanal user sendiri.
- **Jangan menebak hasil.** Selalu buat lembar periksa dan lihat sendiri sebelum render penuh.

## Isi paket

| Bagian | Isi |
|---|---|
| `kit/kepala.ts` | bentuk kepala, mata, alis, 9 bentuk mulut, 17 gaya rambut, hijab, peci, kupluk, topi, caping, bando, kumis, jenggot, kacamata, tabel `EMOSI` (20 emosi) |
| `kit/tubuh.ts` | badan, busana (12 motif baju), tabel `POSE` (11 pose), barang di tangan |
| `kit/pemeran.ts` | 13 pemeran bintang, `pemeran(id)`, `cari({ kelompok, peran, sifat })` |
| `kit/pemeran500.ts` | pembangkit 500 pemeran: 8 kelompok umur, 32 peran, 22 sifat, aturan `cekPemeran` |
| `kit/latar.ts` | 5 latar: warung, kampung, kelas, rumah, jalan |
| `kit/adegan.ts` | mesin: kamera, gerak mulut dari teks, kedip, lirikan, teks bawah, tanda kanal |
| `scripts/` | `bundle.sh`, `lembar.mjs`, `celoteh.cjs`, `potong-suara.cjs`, `susun-suara.cjs`, `render.mjs`, `cek-video.sh`, `katalog.cjs`, `pack.sh` |
| `contoh/warung/` | sketsa 20 detik lengkap |
| `contoh/lembar/` | gambar acuan: 13 bintang, 500 pemeran (5 lembar), 20 emosi, hijab, contoh adegan |
| `panduan/` | `gaya.md`, `naskah.md`, `pemeran.md`, `katalog-pemeran.md`, `suara.md` |

## Kebutuhan

Node 18+, Chrome, ffmpeg, esbuild (`npx esbuild --version` sekali saja). Untuk render: `npm i puppeteer-core` di folder kerja. Lembar periksa tidak butuh puppeteer.
