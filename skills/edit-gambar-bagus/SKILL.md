---
name: edit-gambar-bagus
description: Edit dan buat gambar bagus untuk ipongjkbase — poster, foto profil/avatar akun (wowo, owi), thumbnail drama, edit foto, ganti latar, tambah teks. Pakai generator gambar bawaan Muse (gratis, tanpa API key) plus poles lokal. Gunakan saat user minta buat/edit/perbaiki gambar, poster, thumbnail, atau foto profil.
---

# Edit Gambar Bagus

Skill edit gambar utama ipongjkbase, dipasang 2026-12-21 atas perintah
"Instal skill edit gambar bagus". Rute gratis: generator gambar bawaan
Muse (`media.image_gen`) untuk buat dan edit gambar dengan prompt, poles
lokal dengan ffmpeg/PIL untuk crop, resize, kompres, dan versi kecil WA.
Jangan pakai Venice (venice-image-edit) tanpa API key berbayar dan
persetujuan biaya dari user; skill itu sudah terpasang tapi berbayar.

## Cara kerja

1. **Buat gambar baru**: prompt lengkap dalam satu panggilan
   `media.image_gen`. Sebutkan orientasi (vertikal poster 4:5 atau 9:16,
   persegi untuk foto profil), gaya, warna, dan SEMUA teks persis yang
   harus muncul, dengan perintah ejaan benar dan tidak ada teks tambahan.
2. **Edit gambar yang ada**: kirim gambar sumber di `images` pada setiap
   panggilan, sebutkan posisinya ("gambar pertama"), dan jelaskan hanya
   yang berubah; tegaskan sisanya tetap sama persis (wajah, pakaian,
   komposisi) kecuali user minta diubah.
3. **Selalu periksa hasil** dengan membaca file gambarnya sebelum kirim
   ke user: ejaan teks (nama dusun/tempat/judul), wajah, tangan, dan
   apakah sesuai permintaan. Kalau teks salah eja, generate ulang dengan
   penekanan ejaan, jangan kirim yang salah.
4. **Kirim hasil di chat** sebagai lampiran gambar. Untuk file besar,
   buat juga versi kecil yang bisa disimpan dari WhatsApp (target di
   bawah ~2 MB untuk gambar, video di bawah ~16 MB).
5. **Foto profil/avatar**: persegi, wajah/karakter besar di tengah,
   terbaca di ukuran kecil, latar bersih. Akun wowo = asisten utama,
   owi = agen video; gaya keduanya dibuat serasi (bingkai hati pastel
   seperti foto profil wowo) tapi karakter berbeda jelas.
6. **Poster Indonesia**: teks bahasa Indonesia besar dan terbaca,
   ilustrasi cerah ramah, ikon layanan berlabel, ajakan di bagian
   bawah. Contoh terbukti: poster Posyandu Dusun Cinagrajaya
   2026-12-21.
7. **Thumbnail drama**: vertikal 9:16, wajah ekspresif besar, judul
   pendek huruf kapital kontras tinggi, maksimal 5 kata di gambar.

## Poles lokal (ffmpeg/PIL)

- Crop persegi tengah untuk avatar, resize 1024x1024.
- Kompres JPG kualitas 85 untuk versi WA.
- Pertajam ringan (unsharp) untuk screenshot/foto buram; jangan
  mengklaim upscale AI kalau hanya resize biasa.
- Simpan hasil akhir di `~/workspace/your_files/` dengan nama jelas
  bahasa Indonesia, file asli tidak ditimpa.

## Aturan

- Gratis dulu, label jujur kalau rute berbayar; jangan top-up/bayar
  tanpa perintah user dengan nominal jelas.
- Jangan mengubah wajah orang asli jadi orang lain tanpa permintaan
  user sendiri; edit gaya/bingkai/latar boleh atas permintaannya.
- Satu panggilan untuk satu gambar utuh (poster/kolase tetap satu
  gambar), maksimal 4 panggilan per permintaan.


## Thumbnail drama DIBATALKAN (perintah user 2026-12-21 19:20 WIB)

User bilang "Gaush pake thumbnail klaugitu" setelah tahu sampul Shorts
tidak otomatis memakai cover. Jangan buat thumbnail drama dan jangan
pasang cover intro di depan video lagi, kecuali user memintanya lagi.
Video drama dikirim polos 60 detik + tulisan akhir saja.
