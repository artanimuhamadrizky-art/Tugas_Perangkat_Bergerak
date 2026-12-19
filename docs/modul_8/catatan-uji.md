# Catatan uji UTS · Pertemuan 08

Versi yang diuji: tag `p07`, `lib/modul_6/daftar_tugas_layar.dart`.
Cara uji: widget test (`flutter test`) dengan perangkat tiruan, Flutter 3.47.2. S4 juga dapat diulang dengan `flutter run -d chrome`.

## S1 Ubah status

- **Kondisi awal:** daftar berisi 2 item (Baca materi Dart, Rancang layar daftar), keduanya Belum selesai
- **Tindakan:** ketuk kotak centang tugas kedua, lalu ketuk lagi
- **Diharapkan:** ketukan pertama hanya membuat tugas kedua Selesai, ketukan kedua mengembalikannya ke Belum selesai, tugas pertama tidak berubah
- **Aktual:** status `[false, true]` lalu `[false, false]`
- **Putusan:** lulus

## S2 Validasi

- **Kondisi awal:** daftar berisi 2 item, form Tambah tugas terbuka
- **Tindakan:** Simpan dengan judul kosong, hanya spasi, `abc`, lalu `abcd`; ulangi dari awal dan ketuk Batal
- **Diharapkan:** tiga masukan pertama menampilkan `Judul minimal 4 karakter.` dan form tetap terbuka; `abcd` menutup form; Batal tidak menambah item
- **Aktual:** pesan tampil pada ketiga masukan pertama; `abcd` menutup form dan daftar menjadi 3 item; setelah Batal tetap 3 item
- **Putusan:** lulus

## S3 Simpan dan detail

- **Kondisi awal:** daftar berisi 2 item
- **Tindakan:** tambah tugas ` Susun laporan ` (spasi di tepi), lalu ketuk tugas baru
- **Diharapkan:** daftar berisi 3 tugas; judul pada daftar dan Detail tugas adalah `Susun laporan` tanpa spasi, status Belum selesai
- **Aktual:** judul `Susun laporan` pada daftar dan Detail tugas, status Belum selesai
- **Putusan:** lulus

## S4 Lebar layar

- **Kondisi awal:** daftar berisi tugas berjudul panjang `Susun laporan praktikum pemrograman perangkat bergerak`
- **Tindakan:** ubah lebar jendela ke 631 dp lalu 632 dp
- **Diharapkan:** 631 dp satu kolom, 632 dp dua kolom, judul panjang terbaca, tanpa overflow
- **Aktual:** 631 dp: 1 kolom, 632 dp: 2 kolom, tidak ada overflow (lihat kasus 4 di `docs/modul_7/tabel-uji.md`)
- **Putusan:** lulus

## S5 Lampiran

- **Kondisi awal:** form Tambah tugas terbuka
- **Tindakan:** Pilih foto lalu pilih satu foto; ulangi dan batalkan pemilihan
- **Diharapkan:** `Lampiran: <nama berkas>` dan `Lampiran dipilih.`; setelah batal `Pemilihan dibatalkan.` dan form masih dapat diisi
- **Aktual:** `Lampiran: foto_tugas.jpg` dan `Lampiran dipilih.`; setelah batal `Pemilihan dibatalkan.`, kolom judul masih ada. Diuji dengan perangkat tiruan; pemilih foto nyata belum diuji pada perangkat atau emulator. Keadaan izin diperiksa oleh `test/lampiran_test.dart` (8 uji lulus)
- **Putusan:** lulus (dengan perangkat tiruan)
