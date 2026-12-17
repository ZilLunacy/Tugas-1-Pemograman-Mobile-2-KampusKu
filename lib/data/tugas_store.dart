import '../models/tugas.dart';

/// Penyimpanan tugas sederhana di memori (hilang saat aplikasi ditutup).
class TugasStore {
  static final List<Tugas> _semua = [];

  static int get total => _semua.length;

  static List<Tugas> untuk(String kodeMatkul) =>
      _semua.where((t) => t.kodeMatkul == kodeMatkul).toList();

  static int jumlah(String kodeMatkul) => untuk(kodeMatkul).length;

  static void tambah(Tugas tugas) => _semua.add(tugas);
}
