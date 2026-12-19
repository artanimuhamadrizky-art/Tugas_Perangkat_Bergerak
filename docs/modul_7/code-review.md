# Catatan code review · Pertemuan 07

Yang ditinjau: `lib/modul_5/`, `lib/modul_6/`, dan `test/lampiran_test.dart` (perubahan sejak `p04`).

| No | Butir | Cara memeriksa | Hasil |
|---|---|---|---|
| 1 | Form tidak mengimpor plugin | `grep -rnE "image_picker\|geolocator\|file_picker"` pada berkas layar dan widget | Lolos. Plugin hanya diimpor di `lib/modul_6/data/` |
| 2 | `switch` pada `HasilPilih` dan `SumberLampiran` tanpa `default` | `grep -rn "default" lib` | Lolos. Hanya muncul di komentar `bagian_lampiran.dart:25` |
| 3 | Setiap `await` pada State diikuti `mounted` | Baca `tambah()` dan `_pilih()` | Lolos. `daftar_tugas_layar.dart:45` dan `form_tugas_layar.dart:44` |
| 4 | `TextEditingController` dilepas | Cari `dispose()` pada form | Lolos. `form_tugas_layar.dart:27–29` |
| 5 | Aturan judul hanya satu | `grep -rn "galatJudul" lib` | Lolos. Didefinisikan sekali di `lib/modul_2/model/tugas.dart`, lainnya hanya memanggil |
| 6 | Ukuran berkas sekitar 100 baris | `wc -l` | Lolos. Berkas terpanjang 97 baris (`lib/modul_6/form_tugas_layar.dart`) |
| 7 | Analisis dan format bersih | `flutter analyze`, `dart format --output=none --set-exit-if-changed lib test` | Lolos. No issues found, 0 berkas berubah |
| 8 | Tidak ada rahasia di riwayat | `git status`, `.gitignore` | Lolos. `.gitignore` memuat keystore, `key.properties`, `.env`, `*.pem` |

Hasil tabel uji ada di `tabel-uji.md`, dan temuan yang dijadikan issue ada di `ISSUES.md`.
