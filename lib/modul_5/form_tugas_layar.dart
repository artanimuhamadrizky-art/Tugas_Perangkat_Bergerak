import 'package:material_ui/material_ui.dart';

import '../modul_2/model/tugas.dart';
import 'widget/bagian_lampiran.dart';

/// Form tambah tugas. Menutup dirinya dengan [Tugas] baru saat disimpan,
/// atau dengan `null` jika dibatalkan.
class FormTugasLayar extends StatefulWidget {
  /// Fungsi pemilih lampiran. Jika `null`, bagian lampiran disembunyikan.
  /// Pertemuan 06 menyuntikkan fungsi nyata dari luar.
  final Future<String?> Function()? pilihLampiran;

  const FormTugasLayar({super.key, this.pilihLampiran});

  @override
  State<FormTugasLayar> createState() => _FormTugasLayarState();
}

class _FormTugasLayarState extends State<FormTugasLayar> {
  final _form = GlobalKey<FormState>();
  final _judul = TextEditingController();
  String? _lampiran;
  String? _pesan;
  bool _memilih = false;

  @override
  void dispose() {
    _judul.dispose();
    super.dispose();
  }

  Future<void> _pilih() async {
    setState(() {
      _memilih = true;
      _pesan = null;
    });
    try {
      final hasil = await widget.pilihLampiran!();
      // Layar bisa tertutup selama pemilih terbuka.
      if (!mounted) return;
      setState(() {
        if (hasil != null) _lampiran = hasil;
        _pesan = hasil == null ? 'Pemilihan dibatalkan.' : 'Lampiran dipilih.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _pesan = 'Lampiran tidak dapat dipilih. Coba lagi.');
    } finally {
      if (mounted) setState(() => _memilih = false);
    }
  }

  void _simpan() {
    if (_memilih || _form.currentState?.validate() != true) return;
    Navigator.of(context).pop(Tugas(_judul.text.trim(), lampiran: _lampiran));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah tugas')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Form(
              key: _form,
              child: TextFormField(
                controller: _judul,
                decoration: const InputDecoration(labelText: 'Judul tugas'),
                validator: (nilai) => galatJudul(nilai ?? ''),
              ),
            ),
            if (widget.pilihLampiran != null)
              BagianLampiran(
                memilih: _memilih,
                lampiran: _lampiran,
                pesan: _pesan,
                onPilih: _pilih,
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _memilih ? null : _simpan,
              child: const Text('Simpan'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }
}
