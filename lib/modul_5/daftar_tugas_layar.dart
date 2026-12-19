// Modul 5 · Form, validasi, dan navigasi antarlayar
// Jalankan modul ini saja: flutter run -t lib/modul_5/daftar_tugas_layar.dart

import 'package:material_ui/material_ui.dart';

import '../modul_2/data/tugas_contoh.dart';
import '../modul_2/model/tugas.dart';
import '../modul_4/widget/kisi_kartu.dart';
import 'detail_tugas_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/kartu_tugas.dart';

void main() => runApp(const MaterialApp(home: DaftarTugasLayar()));

/// Layar daftar tugas dengan navigasi ke form dan detail.
class DaftarTugasLayar extends StatefulWidget {
  /// Diteruskan ke form. Pertemuan 06 mengisinya dengan pemilih foto.
  final Future<String?> Function()? pilihLampiran;

  const DaftarTugasLayar({super.key, this.pilihLampiran});

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  final List<Tugas> daftar = [...tugasContoh];

  // push<Tugas> menunggu form ditutup. Hasilnya null jika pengguna Batal.
  Future<void> tambah() async {
    final hasil = await Navigator.of(context).push<Tugas>(
      MaterialPageRoute(
        builder: (_) => FormTugasLayar(pilihLampiran: widget.pilihLampiran),
      ),
    );
    // Layar bisa tertutup selama form terbuka.
    if (!mounted || hasil == null) return;
    setState(() {
      daftar.add(hasil);
    });
  }

  void ubah(int index) {
    setState(() {
      daftar[index] = daftar[index].ubahStatus();
    });
  }

  void buka(Tugas tugas) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => DetailTugasLayar(tugas: tugas)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kuliah')),
      floatingActionButton: FloatingActionButton(
        onPressed: tambah,
        tooltip: 'Tambah tugas',
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: KisiKartu(
            children: [
              for (final (index, tugas) in daftar.indexed)
                KartuTugas(
                  tugas: tugas,
                  onUbah: () => ubah(index),
                  onBuka: () => buka(tugas),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
