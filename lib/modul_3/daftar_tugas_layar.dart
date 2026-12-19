// Modul 3 · UI deklaratif, widget tree, dan state lokal
// Jalankan modul ini saja: flutter run -t lib/modul_3/daftar_tugas_layar.dart

import 'package:material_ui/material_ui.dart';

import '../modul_2/data/tugas_contoh.dart';
import '../modul_2/model/tugas.dart';

void main() => runApp(const MaterialApp(home: DaftarTugasLayar()));

/// Layar daftar tugas.
///
/// Widget ini hanya menyimpan konfigurasi dan tidak berubah. Data yang
/// berubah berada pada [_DaftarTugasLayarState].
// Langkah 2: kerangka layar berupa StatefulWidget.
class DaftarTugasLayar extends StatefulWidget {
  const DaftarTugasLayar({super.key});

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  // Langkah 3: daftar disimpan sebagai field agar bertahan di antara
  // pemanggilan build(). Tanda [...] membuat salinan, sehingga perubahan
  // pada daftar tidak ikut mengubah data contoh asli.
  final List<Tugas> daftar = [...tugasContoh];

  // Langkah 5: callback yang dipanggil ketika checkbox diketuk.
  // Objek Tugas bersifat immutable, jadi elemen diganti dengan objek baru.
  void ubah(int index) {
    setState(() {
      daftar[index] = daftar[index].ubahStatus();
    });
  }

  // Langkah 4: build() hanya membaca state dan tidak membuat data baru.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tugas Kuliah')),
      body: ListView.builder(
        itemCount: daftar.length,
        itemBuilder: (context, index) {
          final tugas = daftar[index];
          return CheckboxListTile(
            title: Text(tugas.judul),
            value: tugas.selesai,
            onChanged: (_) => ubah(index),
          );
        },
      ),
    );
  }
}
