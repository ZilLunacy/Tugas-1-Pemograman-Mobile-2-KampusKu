import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/mata_kuliah.dart';
import '../models/tugas.dart';

class FormTugasScreen extends StatefulWidget {
  final MataKuliah matkul;
  const FormTugasScreen({super.key, required this.matkul});

  @override
  State<FormTugasScreen> createState() => _FormTugasScreenState();
}

class _FormTugasScreenState extends State<FormTugasScreen> {
  final _formKey = GlobalKey<FormState>();
  final _judulCtrl = TextEditingController();
  final _catatanCtrl = TextEditingController();
  DateTime? _tenggat;

  bool get _sudahDiisi =>
      _judulCtrl.text.trim().isNotEmpty ||
      _catatanCtrl.text.trim().isNotEmpty ||
      _tenggat != null;

  @override
  void initState() {
    super.initState();
    // Bangun ulang agar nilai canPop pada PopScope ikut berubah.
    _judulCtrl.addListener(() => setState(() {}));
    _catatanCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _judulCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tenggat ?? sekarang,
      firstDate: DateTime(sekarang.year, sekarang.month, sekarang.day),
      lastDate: DateTime(sekarang.year + 2),
    );
    if (!mounted) return;
    if (hasil != null) setState(() => _tenggat = hasil);
  }

  Future<bool> _konfirmasiKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Colors.black, width: 1.5),
        ),
        title: const Text(
          'Buang perubahan?',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        content: const Text('Isian form belum disimpan dan akan hilang.'),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 46)),
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Lanjut mengisi'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 46)),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Buang'),
          ),
        ],
      ),
    );
    return keluar ?? false;
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final tugas = Tugas(
      judul: _judulCtrl.text.trim(),
      catatan: _catatanCtrl.text.trim(),
      kodeMatkul: widget.matkul.kode,
      tenggat: _tenggat,
    );
    Navigator.pop(context, tugas); // kembalikan data ke halaman Detail
  }

  @override
  Widget build(BuildContext context) {
    // Memerlukan Flutter 3.22 atau lebih baru (onPopInvokedWithResult).
    return PopScope(
      canPop: !_sudahDiisi,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final keluar = await _konfirmasiKeluar();
        if (keluar && mounted) Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              Text(
                widget.matkul.kode,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 3,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tugas\nBaru',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      height: 1.05,
                    ),
              ),
              const SizedBox(height: 4),
              Text(widget.matkul.nama,
                  style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 28),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _judulCtrl,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(labelText: 'Judul tugas'),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Judul tidak boleh kosong'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _catatanCtrl,
                      maxLines: 3,
                      decoration:
                          const InputDecoration(labelText: 'Catatan (opsional)'),
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: _pilihTanggal,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Tenggat (opsional)',
                          suffixIcon: Icon(Icons.event_outlined),
                        ),
                        child: Text(
                          _tenggat == null
                              ? 'Pilih tanggal'
                              : DateFormat('EEEE, d MMMM y', 'id_ID')
                                  .format(_tenggat!),
                          style: TextStyle(
                            color: _tenggat == null
                                ? Colors.black45
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              FilledButton(onPressed: _simpan, child: const Text('SIMPAN')),
              const SizedBox(height: 12),
              // maybePop memicu PopScope, jadi dialog muncul jika form terisi.
              OutlinedButton(
                onPressed: () => Navigator.maybePop(context),
                child: const Text('BATAL'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
