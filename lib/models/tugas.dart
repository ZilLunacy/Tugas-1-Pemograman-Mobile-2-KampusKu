class Tugas {
  final String judul;
  final String catatan;
  final String kodeMatkul;
  final DateTime? tenggat;

  const Tugas({
    required this.judul,
    required this.kodeMatkul,
    this.catatan = '',
    this.tenggat,
  });
}
