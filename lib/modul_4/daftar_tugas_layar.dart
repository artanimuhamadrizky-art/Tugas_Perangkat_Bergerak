// Modul 4 · Layout responsif, tema, dan aksesibilitas
// Jalankan modul ini saja: flutter run -t lib/modul_4/daftar_tugas_layar.dart

import 'package:material_ui/material_ui.dart';

import '../modul_2/data/tugas_contoh.dart';
import '../modul_2/model/tugas.dart';
import 'widget/kartu_tugas.dart';
import 'widget/kisi_kartu.dart';

void main() => runApp(const MaterialApp(home: DaftarTugasLayar()));

/// Layar daftar tugas yang menyesuaikan jumlah kolom dengan lebar layar.
class DaftarTugasLayar extends StatefulWidget {
  const DaftarTugasLayar({super.key});

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  // Tugas ketiga sengaja berjudul panjang untuk menguji kartu sempit.
  final List<Tugas> daftar = [
    ...tugasContoh,
    const Tugas('Susun laporan praktikum pemrograman perangkat bergerak'),
  ];

  void ubah(int index) {
    setState(() {
      daftar[index] = daftar[index].ubahStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kuliah')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: KisiKartu(
            children: [
              for (final (index, tugas) in daftar.indexed)
                KartuTugas(tugas: tugas, onUbah: () => ubah(index)),
            ],
          ),
        ),
      ),
    );
  }
}
