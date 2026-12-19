# Tabel uji MVP · Pertemuan 07

Proyek: `lib/modul_6/daftar_tugas_layar.dart` (versi MVP gabungan p01–p06).
Perangkat: Flutter 3.47.2, widget test (`flutter test`) dengan `PerangkatTiruan`. Belum diuji pada emulator Android.

| No | Kondisi awal | Tindakan | Hasil yang diharapkan | Hasil aktual | Putusan |
|---|---|---|---|---|---|
| 1 | Daftar berisi 2 tugas | Tambah, ketik `  Kerjakan laporan  `, Simpan | Daftar berisi 3 tugas dan judul baru tanpa spasi di tepi | 3 kartu, judul tampil `Kerjakan laporan` | Lulus |
| 2 | Form terbuka, judul kosong | Simpan, lalu Batal | Pesan `Judul minimal 4 karakter.` tampil, dan setelah Batal daftar tetap 2 tugas | Pesan tampil, setelah Batal tetap 2 kartu | Lulus |
| 3 | Form terbuka dengan judul terisi | Pilih foto, lalu tutup pemilih | Judul tetap, pesan `Pemilihan dibatalkan.` | Judul tetap, pesan tampil (tiruan `Dibatalkan()`) | Lulus |
| 4 | Daftar berisi tugas berjudul panjang (ditambah lewat form) | Ubah lebar layar 631 lalu 632 dp | Satu kolom di bawah ambang, dua kolom di atasnya, tanpa luapan | 631 dp: 1 kolom, 632 dp: 2 kolom, tidak ada overflow | Lulus |
| 5 | Form terbuka dengan judul terisi, izin lokasi diberikan | Pilih lokasi, Simpan, buka detail | Detail memuat `Lampiran: Lokasi …` sama seperti pada form | Detail memuat `Lampiran: Lokasi -6.2000, 106.8000` (tiruan `Berhasil`) | Lulus |
| 6 | Form terbuka dengan judul terisi, izin lokasi ditolak permanen | Pilih lokasi | Pesan `Izin ditolak permanen.` dan tombol Buka pengaturan tampil, judul tetap | Pesan dan tombol tampil, judul tetap (tiruan `DitolakPermanen()`) | Lulus |

Kasus 5 dan 6 memakai perangkat tiruan, jadi dialog izin sistem belum diuji pada perangkat.

## Batas versi

Daftar hanya disimpan di memori. Setelah aplikasi ditutup dan dijalankan lagi, daftar kembali berisi dua tugas awal.
