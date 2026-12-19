// Modul 2 · Dasar Dart: null safety, koleksi, fungsi, dan exception
// Jalankan modul ini saja: flutter run -t lib/modul_2/hasil_latihan_dart.dart

import 'package:material_ui/material_ui.dart';

import 'model/tugas.dart';

void main() =>
    runApp(MaterialApp(home: HasilLatihanDart(baris: hitungHasilValidasi())));

/// Memeriksa setiap masukan dengan aturan yang sama dengan form nanti.
List<String> hitungHasilValidasi() {
  final hasil = <String>[];
  for (final input in [
    '',
    ' abc ',
    ' abcd ',
    'Baca materi Dart',
    // Langkah 6: dua masukan tambahan untuk dicocokkan dengan prediksi.
    '   ',
    ' ab cd ',
  ]) {
    final galat = galatJudul(input);
    if (galat != null) {
      hasil.add('Ditolak [$input]: $galat');
    } else {
      final tugas = Tugas(input.trim());
      hasil.add('Diterima [${tugas.judul}]: selesai=${tugas.selesai}');
    }
  }
  return hasil;
}

/// Menampilkan hasil pemeriksaan model tugas sebelum form ditambahkan.
class HasilLatihanDart extends StatelessWidget {
  final List<String> baris;

  const HasilLatihanDart({super.key, required this.baris});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validasi data tugas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [for (final teks in baris) Text(teks)],
      ),
    );
  }
}
