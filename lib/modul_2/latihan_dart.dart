// ignore_for_file: avoid_print, prefer_collection_literals
// Skrip latihan pertemuan 02, dijalankan dengan
// `dart run lib/modul_2/latihan_dart.dart` dari folder proyek.
// Bukan bagian proyek Flutter. Pilihan argumen: mentah.
//
// Kelas Tugas di bawah sengaja ditulis ulang agar skrip berdiri sendiri.
// Field bobot hanya ada di latihan ini, tidak di lib/model/tugas.dart.

class Tugas {
  final String judul;
  final bool selesai;
  final int bobot;

  const Tugas(this.judul, {this.selesai = false, this.bobot = 1});
}

const daftar = [
  Tugas('Baca materi Dart', selesai: true, bobot: 2),
  Tugas('Rancang layar daftar', bobot: 3),
  Tugas('Kerjakan kuis', selesai: true),
  Tugas('Tulis laporan', bobot: 4),
];

// Langkah 7: where menyaring, map mengubah bentuk, fold menjumlahkan.
void latihanList() {
  final selesai = daftar.where((t) => t.selesai);
  final judulBelum = daftar.where((t) => !t.selesai).map((t) => t.judul);
  final totalBobot = daftar.fold(0, (jumlah, t) => jumlah + t.bobot);
  print('Selesai: ${selesai.length} dari ${daftar.length}');
  print('Belum: ${judulBelum.join(', ')}');
  print('Total bobot: $totalBobot');
}

// Langkah 8: parameter bernama dengan nilai bawaan. Pemanggil cukup
// menyebut parameter yang ingin diubah.
String ringkas(
  List<Tugas> tugas, {
  String penanda = '-',
  bool hanyaBelum = false,
}) {
  final dipilih = hanyaBelum ? tugas.where((t) => !t.selesai) : tugas;
  return dipilih.map((t) => '$penanda ${t.judul}').join('\n');
}

// Langkah 9: Map mencari nilai lewat kunci, Set menolak isi ganda.
void latihanMapSet() {
  final bobotPerJudul = {for (final t in daftar) t.judul: t.bobot};
  // Kunci yang tidak ada menghasilkan null, sehingga tipenya int?.
  final int? tidakAda = bobotPerJudul['Tugas lain'];
  print('Bobot Tulis laporan: ${bobotPerJudul['Tulis laporan']}');
  print('Bobot Tugas lain: $tidakAda, dipakai ${tidakAda ?? 1}');
  final label = ['kuliah', 'praktikum', 'kuliah'].toSet();
  // add mengembalikan false jika isi itu sudah ada.
  final kuisBaru = label.add('kuis');
  final kuliahBaru = label.add('kuliah');
  print('Label: $label (${label.length} isi)');
  print('Tambah kuis: $kuisBaru, tambah kuliah: $kuliahBaru');
}

// Langkah 10: int.parse melempar FormatException jika teks bukan angka.
// Fungsi ini menangkapnya dan memakai bobot bawaan.
int bacaBobot(String teks) {
  try {
    return int.parse(teks);
  } on FormatException catch (galat) {
    print('Bobot "$teks" ditolak: ${galat.message}');
    return 1;
  }
}

void main(List<String> argumen) {
  if (argumen.isNotEmpty && argumen.first == 'mentah') {
    // Tanpa try: exception tidak ditangkap dan program berhenti di sini.
    print(int.parse('dua'));
    return;
  }
  print('== List');
  latihanList();
  print('== Parameter bernama');
  print(ringkas(daftar, hanyaBelum: true));
  print(ringkas(daftar.take(2).toList(), penanda: '*'));
  // Pemanggilan ketiga (langkah 8): kedua parameter bernama disebut.
  print(ringkas(daftar, penanda: '>', hanyaBelum: true));
  print('== Map dan Set');
  latihanMapSet();
  print('== Exception');
  for (final teks in ['3', ' 5 ', 'dua', '2.5']) {
    print('Hasil: ${bacaBobot(teks)}');
  }
}
