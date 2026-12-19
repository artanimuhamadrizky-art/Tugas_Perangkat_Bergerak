import 'package:material_ui/material_ui.dart';

import '../../modul_2/model/tugas.dart';

/// Kartu satu tugas dengan checkbox status.
class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onUbah;

  const KartuTugas({super.key, required this.tugas, required this.onUbah});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Expanded membuat judul panjang turun baris, bukan meluap.
            Expanded(child: Text(tugas.judul)),
            Checkbox(
              value: tugas.selesai,
              onChanged: (_) => onUbah(),
              semanticLabel: 'Status ${tugas.judul}',
            ),
          ],
        ),
      ),
    );
  }
}
