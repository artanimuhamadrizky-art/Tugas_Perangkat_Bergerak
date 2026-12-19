# Tugas_Perangkat_Bergerak

Aplikasi **Tugas Kuliah** dengan Flutter untuk mata kuliah Pemrograman Perangkat Bergerak.

## Struktur

| Folder | Pertemuan |
|---|---|
| `lib/modul_1/` | 01 · Ekosistem mobile, Flutter, dan aplikasi pertama |
| `lib/modul_2/` | 02 · Dasar Dart: null safety, koleksi, fungsi, dan exception |
| `lib/modul_3/` | 03 · UI deklaratif, widget tree, dan state lokal |
| `lib/modul_4/` | 04 · Layout responsif, tema, dan aksesibilitas |
| `lib/modul_5/` | 05 · Form, validasi, dan navigasi antarlayar |
| `lib/modul_6/` | 06 · Plugin perangkat, izin, dan privasi |
| `docs/modul_7/` | 07 · Integrasi MVP dan code review |
| `docs/modul_8/` | 08 · Ujian Tengah Semester (catatan uji S1–S5) |
| `lib/modul_9/` | 09 · Pemrograman asinkron: Future, Stream, dan error handling |
| `lib/modul_10/` | 10 · State bersama dengan ChangeNotifier |
| `lib/modul_11/` | 11 · Arsitektur MVVM: ViewModel, Repository, dan Service |
| `lib/modul_12/` | 12 · Penyimpanan lokal, mode offline, dan klasifikasi data |
| `lib/modul_13/` | 13 · REST API: HTTP, JSON, CRUD, dan pagination |
| `lib/modul_14/` | 14 · Autentikasi, token sesi, dan secure storage |

`lib/main.dart` berisi menu untuk membuka tiap modul. Tag `p01` sampai `p14` menyimpan checkpoint tiap pertemuan.

## Menjalankan

```bash
flutter pub get
flutter run                                   # menu semua modul
flutter run -t lib/modul_3/daftar_tugas_layar.dart   # satu modul saja
flutter run -t lib/modul_12/main.dart                # modul 9-12 memakai main.dart
dart run lib/modul_2/latihan_dart.dart        # skrip latihan Dart
```

## Catatan MVP (pertemuan 07)

- Entrypoint: `lib/main.dart` (menu), versi MVP: `lib/modul_6/daftar_tugas_layar.dart`
- Menjalankan: `flutter run -t lib/modul_6/daftar_tugas_layar.dart`
- Perangkat uji: widget test dengan perangkat tiruan; emulator Android belum dipakai
- Kasus uji yang berhasil: 6 dari 6 (lihat `docs/modul_7/tabel-uji.md`)
- Batas versi: daftar hanya disimpan di memori
