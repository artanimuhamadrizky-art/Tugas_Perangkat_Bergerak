// Modul 10 · State bersama dengan ChangeNotifier
// Jalankan modul ini saja: flutter run -t lib/modul_10/main.dart

import 'package:material_ui/material_ui.dart';

import '../modul_9/data/simulasi_tugas.dart';
import '../modul_6/data/perangkat_nyata.dart';
import 'daftar_tugas_layar.dart';

void main() {
  runApp(
    const MaterialApp(
      home: DaftarTugasLayar(ambil: muatSimulasi, perangkat: PerangkatNyata()),
    ),
  );
}
