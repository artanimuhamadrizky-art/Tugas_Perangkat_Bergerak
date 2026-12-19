// Modul 12 · Penyimpanan lokal, mode offline, dan klasifikasi data
// Jalankan modul ini saja: flutter run -t lib/modul_12/main.dart

import 'package:material_ui/material_ui.dart';

import '../modul_6/data/perangkat_nyata.dart';
import 'data/repositori_lokal.dart';
import 'data/service_lokal.dart';
import '../modul_9/data/sinkron_simulasi.dart';
import 'daftar_tugas_layar.dart';

// SharedPreferencesAsync tidak perlu diinisialisasi sebelum runApp, jadi
// main() tidak lagi async seperti pada versi getInstance().
void main() {
  runApp(
    MaterialApp(
      home: DaftarTugasLayar(
        repositori: RepositoriLokal(ServiceLokalPreferensi()),
        sumber: 'Sumber: penyimpanan lokal',
        perangkat: const PerangkatNyata(),
        sinkron: sinkronSimulasi,
      ),
    ),
  );
}
