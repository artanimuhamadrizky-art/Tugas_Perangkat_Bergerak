import 'package:material_ui/material_ui.dart';

/// Tombol pemilih lampiran beserta hasil dan pesannya.
///
/// Widget ini tidak menyimpan state: form pemiliknya yang mengatur
/// [memilih], [lampiran], dan [pesan].
class BagianLampiran extends StatelessWidget {
  final bool memilih;
  final String? lampiran;
  final String? pesan;
  final VoidCallback onPilih;

  const BagianLampiran({
    super.key,
    required this.memilih,
    required this.lampiran,
    required this.pesan,
    required this.onPilih,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: memilih ? null : onPilih,
          child: Text(memilih ? 'Membuka pemilih…' : 'Pilih lampiran'),
        ),
        if (lampiran != null) Text('Lampiran: $lampiran'),
        if (pesan != null) Text(pesan!),
      ],
    );
  }
}
