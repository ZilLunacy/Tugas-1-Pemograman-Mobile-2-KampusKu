import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/tugas_store.dart';
import '../models/mata_kuliah.dart';
import '../routes/app_routes.dart';

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  static const _jadwal = [
    MataKuliah(
      kode: 'IF-024',
      nama: 'Pemrograman Mobile II',
      sks: 3,
      hari: 'Senin',
    ),
    MataKuliah(
      kode: 'IF-021',
      nama: 'Basis Data',
      sks: 3,
      hari: 'Selasa',
    ),
  ];

  Future<void> _bukaDetail(MataKuliah mk) async {
    // Menunggu sampai halaman Detail ditutup, lalu segarkan jumlah tugas.
    await Navigator.pushNamed(context, AppRoutes.detail, arguments: mk);
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context).textTheme;
    final tanggal =
        DateFormat('EEEE, d MMMM y', 'id_ID').format(DateTime.now());

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
          children: [
            const Text(
              'KAMPUSKU',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Jadwal\nKuliah',
              style: tema.displaySmall?.copyWith(
                fontWeight: FontWeight.w900,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 12),
            Text(tanggal, style: tema.bodyMedium?.copyWith(color: Colors.black54)),
            const SizedBox(height: 24),
            _RingkasanTugas(total: TugasStore.total),
            const SizedBox(height: 28),
            const Text(
              'MATA KULIAH',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < _jadwal.length; i++) ...[
              _KartuMatkul(
                nomor: i + 1,
                mk: _jadwal[i],
                jumlahTugas: TugasStore.jumlah(_jadwal[i].kode),
                onTap: () => _bukaDetail(_jadwal[i]),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _RingkasanTugas extends StatelessWidget {
  final int total;
  const _RingkasanTugas({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Text(
            '$total',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              total == 0
                  ? 'Belum ada tugas.\nPilih mata kuliah untuk menambah.'
                  : 'Tugas tercatat\ndi semua mata kuliah.',
              style: const TextStyle(color: Colors.white70, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _KartuMatkul extends StatelessWidget {
  final int nomor;
  final MataKuliah mk;
  final int jumlahTugas;
  final VoidCallback onTap;

  const _KartuMatkul({
    required this.nomor,
    required this.mk,
    required this.jumlahTugas,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bentuk = BorderRadius.circular(22);
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: bentuk,
        side: const BorderSide(color: Colors.black, width: 1.5),
      ),
      child: InkWell(
        customBorder: RoundedRectangleBorder(borderRadius: bentuk),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Text(
                nomor.toString().padLeft(2, '0'),
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mk.nama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${mk.kode} · ${mk.hari} · ${mk.sks} SKS',
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$jumlahTugas',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
