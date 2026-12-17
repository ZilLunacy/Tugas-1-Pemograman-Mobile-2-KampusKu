import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/tugas_store.dart';
import '../models/mata_kuliah.dart';
import '../models/tugas.dart';
import '../routes/app_routes.dart';

class DetailScreen extends StatefulWidget {
  final MataKuliah matkul;
  const DetailScreen({super.key, required this.matkul});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Future<void> _tambahTugas() async {
    // Tanpa tipe generik: hasil bertipe Object? (null jika form dibatalkan).
    final hasil = await Navigator.pushNamed(
      context,
      AppRoutes.formTugas,
      arguments: widget.matkul,
    );
    if (!mounted) return;
    if (hasil is Tugas) {
      setState(() => TugasStore.tambah(hasil));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tugas "${hasil.judul}" ditambahkan')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.matkul;
    final daftar = TugasStore.untuk(mk.kode);

    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahTugas,
        icon: const Icon(Icons.add),
        label: const Text(
          'Tambah Tugas',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mk.kode,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  mk.nama,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                      ),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _Pil(teks: mk.hari),
                    _Pil(teks: '${mk.sks} SKS'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              const Text(
                'TUGAS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(width: 8),
              Text('(${daftar.length})',
                  style: const TextStyle(color: Colors.black54)),
            ],
          ),
          const SizedBox(height: 12),
          if (daftar.isEmpty)
            const _Kosong()
          else
            for (var i = 0; i < daftar.length; i++) ...[
              _KartuTugas(nomor: i + 1, tugas: daftar[i]),
              const SizedBox(height: 12),
            ],
        ],
      ),
    );
  }
}

class _Pil extends StatelessWidget {
  final String teks;
  const _Pil({required this.teks});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white, width: 1.2),
      ),
      child: Text(
        teks,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _Kosong extends StatelessWidget {
  const _Kosong();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.black26, width: 1.5),
      ),
      child: const Column(
        children: [
          Icon(Icons.inbox_outlined, size: 40, color: Colors.black38),
          SizedBox(height: 10),
          Text('Belum ada tugas', style: TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}

class _KartuTugas extends StatelessWidget {
  final int nomor;
  final Tugas tugas;
  const _KartuTugas({required this.nomor, required this.tugas});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.black, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nomor.toString().padLeft(2, '0'),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tugas.judul,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (tugas.catatan.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(tugas.catatan,
                      style: const TextStyle(color: Colors.black54)),
                ],
                if (tugas.tenggat != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.event_outlined, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat('d MMM y', 'id_ID').format(tugas.tenggat!),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
