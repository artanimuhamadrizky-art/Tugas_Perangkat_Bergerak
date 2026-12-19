// Modul 11 · Arsitektur MVVM: ViewModel, Repository, dan Service
// Jalankan modul ini saja: flutter run -t lib/modul_11/main.dart
// Data tetap: flutter run -t lib/modul_11/main.dart --dart-define=FIXTURE=true

import 'package:material_ui/material_ui.dart';

import 'data/repositori_memori.dart';
import 'data/repositori_tugas.dart';
import 'data/service_tugas.dart';
import '../modul_6/data/perangkat_nyata.dart';
import '../modul_10/daftar_tugas_layar.dart';

void main() {
  // Pilihan sumber dibuat di satu tempat. Jalankan dengan
  // --dart-define=FIXTURE=true untuk memakai data tetap.
  const pakaiFixture = bool.fromEnvironment('FIXTURE');
  final ServiceTugas service = pakaiFixture
      ? const ServiceFixture()
      : const ServiceSimulasi();
  final RepositoriTugas repositori = RepositoriMemori(service);

  // DaftarTugasLayar menerima fungsi ambil sebagai port pembacaan data.
  runApp(
    MaterialApp(
      home: DaftarTugasLayar(
        ambil: repositori.ambil,
        perangkat: const PerangkatNyata(),
      ),
    ),
  );
}
