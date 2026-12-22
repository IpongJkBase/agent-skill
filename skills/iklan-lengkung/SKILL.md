---
name: iklan-lengkung
description: Bikin video iklan wisata sinematik 20 detik gaya "satu lengkung" (38 shot match cut, tiap subjek membentuk kubah yang sama di tengah layar, judul dua baris, musik yang naik lalu hening di "INILAH") untuk daerah mana pun, dari riset ikon sampai MP4 4K. Gambar dibuat model gambar lewat endpoint kompatibel OpenAI, gerak, judul, musik dan render dikerjakan kode. Pakai saat user minta iklan atau video wisata daerah, video match cut, "bikin kayak video Beijing/West Java/Kalimantan itu", mengganti daerah dari video yang sudah ada, membedah video acuan jadi prompt, atau memperbaiki shot, judul, atau musik video seperti ini.
---

# Iklan Lengkung

Film 20,2 detik, 606 frame, 38 shot. Satu gagasan bentuk: tiap subjek adalah lengkung yang naik dari bawah layar dengan puncak di tengah, jadi tiap potongan hanya mengganti bahan dan warna, bukan bentuk.

## Alur kerja

1. **Riset dulu** (`panduan/riset.md`). Pilih ikon daerah, cek faktanya ke sumber, dan **lihat foto asli** tiap benda adat sebelum menggambarnya.
2. **Susun `shots.json`** di folder proyek baru: salin `contoh/jawa-barat/shots.json`, pertahankan angka frame, ganti subjeknya. Aturan rantai makna dan pilihan efek ada di `panduan/konsep.md` dan `panduan/shots.md`.
3. **Arahan gambar**: `python3 scripts/arahan.py <proyek> "JUDUL"` menulis satu arahan per shot dari kunci `desc`. Baca hasilnya. Aturan komposisi di `panduan/gambar.md`.
4. **Tes satu gambar, sebut biayanya ke user, baru buat semuanya**: `sh scripts/buat-gambar.sh <proyek>`.
5. **Lihat rakitan**: `node kit/render.cjs sheet <proyek> lembar.jpg`. Buka gambarnya. Betulkan letak kejadian lewat kunci `atur`, ulang gambar yang menabrak tempat judul.
6. **Judul**: `node kit/render.cjs judul <proyek>` harus melaporkan 0 baris dengan selisih tepi lebih dari 1 piksel.
7. **Musik**: `node scripts/musik.cjs <proyek> sunda` atau `nusantara`. Untuk daerah lain, tulis generator ansambel daerah itu (`panduan/musik.md`).
8. **Render dan periksa file jadinya**: `node kit/render.cjs video <proyek> out/film.mp4`, lalu `sh scripts/cek.sh <proyek> out/film.mp4` dan buka lembarnya.
9. **Serahkan** master, salinan ringan, dan lembar periksa. Sebut terus terang apa yang belum setara (`panduan/periksa.md`).

Mengikuti video acuan: `sh scripts/bedah-acuan.sh acuan.mp4 hasil/` lebih dulu, lalu tulis apa yang ada di acuan tetapi belum ada di prompt.

## Yang wajib dipegang

- **Angka frame tidak diubah** kecuali user memintanya. Kalau satu shot dibuang, frame-nya diberikan ke tetangganya.
- **Puncak lengkung di tengah layar, 48 sampai 50% dari atas; 40 sampai 45% bagian atas kosong** untuk judul. Subjek yang masuk ke tempat judul: gambar ulang, atau geser judul (`tx`, `ty`).
- **Tiap shot punya satu kejadian fisik** (uap, tetes, burung, kabut, percikan), bukan cuma zoom.
- **Benda adat harus benar bentuknya.** Jangan percaya deskripsi di prompt user; cek foto asli. Contoh nyata: siger Sunda itu perak, bukan emas berbatu.
- **Musik daerah = ansambel daerahnya**, bukan orkestra yang diberi tangga nada daerah.
- **Jangan klaim "ter-" tanpa sumber.** Rekor bisa sudah pindah (jembatan Situ Gunung 243 m dilampaui Lembah Purba 414 m).
- **Kunci API diisi user sendiri** di variabel lingkungan atau `.env` folder kerjanya. Jangan ditulis ke file, log, atau perintah.
- **Jangan menimpa masukan ffmpeg dengan keluarannya.** Di macOS `film.mp4` dan `FILM.mp4` adalah file yang sama.
- **Jujur soal batas**: geraknya komposit di atas gambar diam, landmark adalah gambaran AI, dan musik hanya diukur, tidak didengar.

## Isi paket

| Bagian | Isi |
|---|---|
| `kit/comp.js`, `comp.html` | mesin komposit 4K: zoom tengah, 25 efek kejadian, judul dua baris terpusat per piksel, bloom, vinyet, butir film |
| `kit/render.cjs` | ukur judul, lembar periksa, render MP4 Rec.709 |
| `kit/musik-sunda.cjs` | kacapi suling dan gamelan degung |
| `kit/musik-nusantara.cjs` | versi sinematik dengan petikan pentatonik dan gong |
| `scripts/` | `arahan.py`, `gambar.py`, `buat-gambar.sh`, `musik.cjs`, `cek.sh`, `bedah-acuan.sh`, `pack.sh` |
| `templat/` | brief arahan gambar, arahan sprite latar hijau, prompt lengkap gaya acuan |
| `contoh/` | Jawa Barat (shots, 38 arahan gambar, prompt) dan Kalimantan (shots, prompt), plus lembar hasil |
| `panduan/` | `konsep.md`, `riset.md`, `shots.md`, `gambar.md`, `musik.md`, `periksa.md` |

## Kebutuhan

Node 18+, Python 3, Chrome, ffmpeg, `npm i puppeteer-core` di folder proyek, dan satu endpoint gambar kompatibel OpenAI. Huruf judul: Georgia dan DIN Condensed (bawaan macOS); di sistem lain siapkan padanannya.
