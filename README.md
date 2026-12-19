# Tugas_Perangkat_Bergerak

Aplikasi **Tugas Kuliah** dengan Flutter untuk mata kuliah Pemrograman Perangkat Bergerak.

## Struktur

| Folder | Pertemuan |
|---|---|
| `lib/modul_1/` | 01 · Ekosistem mobile, Flutter, dan aplikasi pertama |
| `lib/modul_2/` | 02 · Dasar Dart: null safety, koleksi, fungsi, dan exception |
| `lib/modul_3/` | 03 · UI deklaratif, widget tree, dan state lokal |
| `lib/modul_4/` | 04 · Layout responsif, tema, dan aksesibilitas |

`lib/main.dart` berisi menu untuk membuka tiap modul. Tag `p01` sampai `p04` menyimpan checkpoint tiap pertemuan.

## Menjalankan

```bash
flutter pub get
flutter run                                   # menu semua modul
flutter run -t lib/modul_3/daftar_tugas_layar.dart   # satu modul saja
dart run lib/modul_2/latihan_dart.dart        # skrip latihan Dart
```
