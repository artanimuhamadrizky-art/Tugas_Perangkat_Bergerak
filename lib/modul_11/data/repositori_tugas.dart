import '../../modul_2/model/tugas.dart';
import '../../modul_9/data/simulasi_tugas.dart';

/// Kontrak pembacaan data. Layar dan state hanya mengenal kontrak ini,
/// sehingga sumber data dapat diganti tanpa mengubah antarmuka.
abstract interface class RepositoriTugas {
  Future<List<Tugas>> ambil(Skenario skenario);
}
