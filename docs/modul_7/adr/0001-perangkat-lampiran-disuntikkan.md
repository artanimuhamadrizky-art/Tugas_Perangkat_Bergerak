# ADR 0001 · Fitur perangkat disuntikkan lewat `PerangkatLampiran`

- **Status:** diterima
- **Tanggal:** 2026-12-19

## Konteks

Form tambah tugas perlu memilih foto, berkas, dan lokasi. Plugin perangkat (`image_picker`, `file_picker`, `geolocator`) memerlukan izin sistem dan tidak dapat dijalankan di widget test.

## Keputusan

Form dan daftar hanya mengenal antarmuka `PerangkatLampiran` (`lib/modul_6/data/hasil_pilih.dart`). Implementasi nyata `PerangkatNyata` disuntikkan dari `main()`. Setiap hasil pemilihan dikembalikan sebagai kelas tertutup `HasilPilih`, dan layar memakai `switch` tanpa `default`.

## Akibat

- Form dapat diuji dengan perangkat tiruan, termasuk keadaan izin ditolak permanen dan layanan lokasi mati.
- Kompilator menandai keadaan yang lupa ditangani ketika `HasilPilih` bertambah.
- Ada satu lapisan tambahan yang perlu dipahami saat membaca kode.
