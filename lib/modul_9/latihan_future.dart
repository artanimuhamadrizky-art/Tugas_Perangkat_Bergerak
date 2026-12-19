// ignore_for_file: avoid_print
// Skrip latihan pertemuan 09: dart run lib/modul_9/latihan_future.dart

Future<List<String>> bacaJudul(String skenario) async {
  await Future<void>.delayed(const Duration(milliseconds: 300));

  if (skenario == 'kosong') return const [];
  if (skenario == 'gagal') throw StateError('Sumber data gagal');
  return const ['Baca materi Dart', 'Rancang layar daftar'];
}

Future<void> main(List<String> argumen) async {
  final skenario = argumen.isEmpty ? 'berhasil' : argumen.first;
  if (!['berhasil', 'kosong', 'gagal'].contains(skenario)) {
    print('Pilih berhasil, kosong, atau gagal.');
    return;
  }

  print('1. Meminta data');
  final Future<List<String>> hasilNanti = bacaJudul(skenario);
  print('2. Future tersedia. Data masih ditunggu');

  try {
    final judul = await hasilNanti;
    print(judul.isEmpty ? '3. Daftar kosong' : '3. ${judul.join(', ')}');
  } on StateError catch (galat) {
    print('3. Gagal: ${galat.message}');
  }
}
