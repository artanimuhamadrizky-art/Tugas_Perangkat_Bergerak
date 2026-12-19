// Modul 9 · Pemrograman asinkron: Future, Stream, dan error handling
// Jalankan modul ini saja: flutter run -t lib/modul_9/main.dart

import 'package:material_ui/material_ui.dart';

import '../modul_6/data/perangkat_nyata.dart';
import 'daftar_tugas_layar.dart';

void main() => runApp(
  const MaterialApp(home: DaftarTugasLayar(perangkat: PerangkatNyata())),
);
