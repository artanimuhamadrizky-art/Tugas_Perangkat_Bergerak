import 'package:material_ui/material_ui.dart';

import 'modul_1/latihan_pertama.dart';
import 'modul_2/hasil_latihan_dart.dart';
import 'modul_3/daftar_tugas_layar.dart' as modul3;
import 'modul_4/daftar_tugas_layar.dart' as modul4;
import 'modul_5/daftar_tugas_layar.dart' as modul5;
import 'modul_6/data/perangkat_nyata.dart';
import 'modul_6/daftar_tugas_layar.dart' as modul6;
import 'modul_9/daftar_tugas_layar.dart' as modul9;
import 'modul_9/data/simulasi_tugas.dart';
import 'modul_10/daftar_tugas_layar.dart' as modul10;
import 'modul_11/data/repositori_memori.dart';
import 'modul_11/data/service_tugas.dart';
import 'modul_9/data/sinkron_simulasi.dart';
import 'modul_12/daftar_tugas_layar.dart' as modul12;
import 'modul_12/data/repositori_lokal.dart';
import 'modul_12/data/service_lokal.dart';
import 'modul_13/daftar_tugas_layar.dart' as modul13;
import 'modul_13/data/repositori_api.dart';
import 'modul_13/data/server_latihan.dart';
import 'modul_13/data/service_tugas_api.dart';
import 'modul_14/gerbang_sesi.dart';

/// Menu utama: pilih modul yang ingin dibuka.
///
/// Modul 7 dan 8 berupa dokumen di folder `docs/`.
/// Pertemuan 12 menyimpan data, jadi tugas di Modul 12 tetap ada setelah
/// aplikasi ditutup.
///
/// Tiap modul juga bisa dijalankan sendiri, misalnya
/// `flutter run -t lib/modul_3/daftar_tugas_layar.dart`.
void main() => runApp(const MaterialApp(home: MenuModul()));

class MenuModul extends StatelessWidget {
  const MenuModul({super.key});

  @override
  Widget build(BuildContext context) {
    final modul = <(String, String, WidgetBuilder)>[
      (
        'Modul 1',
        'Ekosistem mobile, Flutter, dan aplikasi pertama',
        (_) => const LatihanPertama(),
      ),
      (
        'Modul 2',
        'Dasar Dart: null safety, koleksi, fungsi, dan exception',
        (_) => HasilLatihanDart(baris: hitungHasilValidasi()),
      ),
      (
        'Modul 3',
        'UI deklaratif, widget tree, dan state lokal',
        (_) => const modul3.DaftarTugasLayar(),
      ),
      (
        'Modul 4',
        'Layout responsif, tema, dan aksesibilitas',
        (_) => const modul4.DaftarTugasLayar(),
      ),
      (
        'Modul 5',
        'Form, validasi, dan navigasi antarlayar',
        (_) => const modul5.DaftarTugasLayar(),
      ),
      (
        'Modul 6',
        'Plugin perangkat, izin, dan privasi',
        (_) => const modul6.DaftarTugasLayar(perangkat: PerangkatNyata()),
      ),
      (
        'Modul 9',
        'Pemrograman asinkron: Future, Stream, dan error handling',
        (_) => const modul9.DaftarTugasLayar(perangkat: PerangkatNyata()),
      ),
      (
        'Modul 10',
        'State bersama dengan ChangeNotifier',
        (_) => const modul10.DaftarTugasLayar(
          ambil: muatSimulasi,
          perangkat: PerangkatNyata(),
        ),
      ),
      (
        'Modul 11',
        'Arsitektur MVVM: ViewModel, Repository, dan Service',
        (_) => modul10.DaftarTugasLayar(
          ambil: RepositoriMemori(const ServiceSimulasi()).ambil,
          perangkat: const PerangkatNyata(),
        ),
      ),
      (
        'Modul 12',
        'Penyimpanan lokal, mode offline, dan klasifikasi data',
        (_) => modul12.DaftarTugasLayar(
          repositori: RepositoriLokal(ServiceLokalPreferensi()),
          sumber: 'Sumber: penyimpanan lokal',
          perangkat: const PerangkatNyata(),
          sinkron: sinkronSimulasi,
        ),
      ),
      (
        'Modul 13',
        'REST API: HTTP, JSON, CRUD, dan pagination',
        (_) {
          final server = ServerLatihan(tugasTambahan: 10);
          return modul13.DaftarTugasLayar(
            repositori: RepositoriApi(ServiceTugasApi(server.buatClient())),
            sumber: 'Sumber: server HTTP tiruan',
            ganggu: server.gangguBerikut,
            perangkat: const PerangkatNyata(),
            sinkron: sinkronSimulasi,
          );
        },
      ),
      (
        'Modul 14',
        'Autentikasi, token sesi, dan secure storage',
        (_) => const GerbangSesi(),
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Pemrograman Perangkat Bergerak')),
      body: ListView(
        children: [
          for (final (judul, materi, layar) in modul)
            ListTile(
              title: Text(judul),
              subtitle: Text(materi),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: layar)),
            ),
        ],
      ),
    );
  }
}
