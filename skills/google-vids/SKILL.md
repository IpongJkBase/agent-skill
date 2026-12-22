---
name: google-vids
description: Buat video AI gratis lewat Google Vids (vids.new) pakai akun Google pribadi ipongjkbase@gmail.com, lalu ekspor MP4 dan kirim langsung ke chat. Pakai skill ini setiap pengguna minta dibuatkan video AI / video seperti asli / video realistis, karena video AI bawaan Muse untuk akun ini diblokir wilayah (403 sejak 2026-12-08). Kuota gratis hingga 25 video sampai 31 Januari 2027; kuota tampil dalam detik (250 detik awal, 10 detik per video 10 detik).
---

# Google Vids — video AI gratis, tinggal perintah

Jalur yang terbukti jalan 2026-12-20: video wanita Jepang realistis 10 detik vertikal 720p berhasil dibuat gratis, diekspor MP4 (5,1 MB), dan dikirim ke chat. Kuota 250 → 240 detik setelah video pertama.

## Aturan utama

- **Desktop saja.** Editor Google Vids hanya tersedia di browser desktop. Browser HP / in-app Android dialihkan Google ke `docs.google.com/videos/u/0/mobilecreate` ("Currently available on desktop at vids.new") dan tidak bisa generate. Selalu jalankan lewat **cloud browser** (desktop), jangan browser device/HP. Kalau tugas terlanjur mulai di browser HP dan mentok di mobilecreate, pindahkan tugas yang sama ke cloud browser, jangan menyerah dan jangan suruh pengguna buka laptop.
- **Akun:** ipongjkbase@gmail.com (login Google tersimpan). Jangan pakai akun lain tanpa perintah pengguna.
- **Gratis saja.** Periksa kuota yang ditampilkan sebelum generate ("Kuota Anda tinggal X detik lagi", "Pembuatan akan menggunakan 10 detik"). Hanya generate jika jelas memakai kuota gratis. Jika diminta kartu, pembayaran, upgrade berbayar, atau trial berbayar: BERHENTI, laporkan persis tampilannya, jangan lanjut.
- **Kuota itu detik, bukan jumlah video.** Satu video 10 detik memakai 10 detik kuota. Sebutkan kuota sebelum dan sesudah ke pengguna. Jangan bakar kuota buat tes; satu perintah pengguna = satu video, kecuali dia minta lebih.
- **Prompt bahasa Inggris** hasilnya lebih nyambung (banyak fitur AI Vids masih Inggris). Terjemahkan keinginan pengguna ke prompt Inggris yang konkret: subjek, aksi, tempat, cahaya, gaya (mis. photorealistic, like real camera footage), dan rasio (vertical 9:16 untuk Shorts/Reels/TikTok, kecuali diminta lain).

## Langkah

1. Pengguna memberi prompt/tema. Jika temanya masih kabur (tanpa adegan/aksi jelas), tanya satu pertanyaan singkat atau beri pilihan. Jika sudah jelas, langsung jalan tanpa konfirmasi tambahan — perintahnya adalah persetujuannya untuk memakai 10 detik kuota.
2. Buka tugas browser baru di **cloud browser** ke `https://vids.new`, `account_hint` ipongjkbase@gmail.com. Tugasnya harus mandiri dan memuat: login akun itu, cari Create AI Video / generate AI video clip, periksa kuota sebelum generate, hanya generate jika gratis, setelan bawaan yang terbukti (Omni, 720p, Potret/vertikal, 1 variasi, 10 detik) kecuali pengguna minta lain, prompt persisnya, tunggu selesai, laporkan akun + kuota sebelum/sesudah + nama proyek + link proyek.
3. Setelah video jadi, **langsung ekspor dan kirim ke chat** tanpa menunggu diminta lagi: lanjutkan tugas browser yang sama, buka link proyeknya, File > Download > "Video MP4 (.mp4)", tunggu ekspor selesai, unduh MP4-nya ke workspace.
4. Verifikasi file MP4 benar-benar ada (ukuran > 0), salin ke `~/workspace/your_files/` dengan nama jelas (mis. `video-<tema>-google-vids.mp4`), lalu lampirkan di chat pada barisnya sendiri. Sertakan: durasi, resolusi/rasio, sisa kuota detik, dan link proyek Google Vids.
5. Perbarui catatan kuota terakhir di `~/MEMORY.md` (baris AI video / Google Vids) dengan sisa kuota dan link proyek terbaru.

## Batas dan catatan

- Tawaran hingga 25 video gratis berlaku sampai **31 Januari 2027** untuk akun Google pribadi dan Workspace (pengumuman resmi Google 2026-12-16). Setelah tanggal itu, periksa lagi kuota/batas gratis yang tampil sebelum generate; jangan janjikan gratis.
- Video AI bawaan Muse tetap diblokir wilayah untuk akun ini; skill ini adalah jalur penggantinya, bukan bypass. Feedback soal pembatasan itu sudah dikirim ke tim Muse 2026-12-19, jangan tawarkan kirim lagi.
- Skill `muse-video` (useapi.net) adalah jalur berbayar $15/bulan dan tokennya belum ada; pengguna menolak jalur berbayar. Jangan pakai/tawarkan sebagai solusi gratis.
- Jika fitur AI video tidak muncul di akun, laporkan persis pesan di layar; jangan klaim berhasil dan jangan generate ulang berkali-kali menghabiskan kuota.
