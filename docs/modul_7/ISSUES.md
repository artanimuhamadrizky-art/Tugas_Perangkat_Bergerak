# Daftar issue · Pertemuan 07

## Issue 1 · Daftar hilang setelah aplikasi ditutup

- **Langkah:** tambah tugas `Kerjakan laporan`, tutup aplikasi, jalankan `flutter run` lagi
- **Diharapkan:** tugas yang ditambah masih ada
- **Terjadi:** daftar kembali berisi dua tugas awal
- **Prioritas:** 2 (dampak sedang, selalu terjadi, tetapi memang batas versi MVP; dikerjakan di pertemuan 12)
- **Terkait:** `lib/modul_6/daftar_tugas_layar.dart`, field `daftar`

## Issue 2 · Dialog izin lokasi belum diuji pada perangkat

- **Langkah:** jalankan kasus 5 dan 6 pada emulator Android
- **Diharapkan:** dialog izin sistem tampil dan hasilnya sesuai tabel uji
- **Terjadi:** belum dapat diuji karena belum ada emulator Android; kasus 5 dan 6 baru diuji dengan perangkat tiruan
- **Prioritas:** 2 (dampak bisa berat jika izin salah dibaca, tetapi logika izin sudah diuji di `test/lampiran_test.dart`)
- **Terkait:** `lib/modul_6/data/pemilih_lokasi.dart`, `android/app/src/main/AndroidManifest.xml`

## Issue 3 · Kode kartu dan daftar tersalin di beberapa folder modul

- **Langkah:** bandingkan `lib/modul_5/daftar_tugas_layar.dart` dan `lib/modul_6/daftar_tugas_layar.dart`
- **Diharapkan:** satu versi layar daftar yang terus diperbarui
- **Terjadi:** dua layar hampir sama karena setiap pertemuan disimpan di foldernya sendiri
- **Prioritas:** 3 (tidak memengaruhi pengguna, hanya perawatan kode)
- **Terkait:** `lib/modul_5/`, `lib/modul_6/`

Tidak ada issue berprioritas 1, sehingga tidak ada perbaikan sebelum versi dikunci.
