// ignore_for_file: avoid_print
// Skrip latihan pertemuan 09: dart run lib/modul_9/latihan_stream.dart

// Skrip latihan pertemuan 09, dijalankan dengan `dart run latihan_stream.dart`.
// Bukan bagian proyek Flutter. Pilihan: berhasil, gagal.

Stream<int> hitungMundur(int dari, {required bool gagal}) async* {
  for (var i = dari; i >= 0; i--) {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (gagal && i == 1) throw StateError('Aliran terputus');
    yield i;
  }
}

Future<void> main(List<String> argumen) async {
  final gagal = argumen.isNotEmpty && argumen.first == 'gagal';
  print('1. Berlangganan ke aliran');
  try {
    // await for menunggu tiap nilai; Future hanya memberi satu nilai.
    await for (final nilai in hitungMundur(3, gagal: gagal)) {
      print('2. Nilai: $nilai');
    }
    print('3. Aliran selesai');
  } on StateError catch (galat) {
    print('3. Gagal: ${galat.message}');
  }
}
