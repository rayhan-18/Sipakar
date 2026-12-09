class StudentInput {
  final String nama;
  final String kelas;
  final String sekolah;
  final List<int> jawabanMinat;
  final double nilaiRaport;
  final double pendapatanGabungan;
  final int jumlahTanggungan;
  final String jurusanDiminati;
  final String domisili;
  final double kemampuanBiaya;
  final String pilihanJadwal;
  final bool bersediaKsk;

  const StudentInput({
    required this.nama,
    required this.kelas,
    required this.sekolah,
    required this.jawabanMinat,
    required this.nilaiRaport,
    required this.pendapatanGabungan,
    required this.jumlahTanggungan,
    required this.jurusanDiminati,
    required this.domisili,
    required this.kemampuanBiaya,
    required this.pilihanJadwal,
    required this.bersediaKsk,
  });

  double get skorMinat => jawabanMinat.isEmpty
      ? 0
      : jawabanMinat.reduce((a, b) => a + b) / jawabanMinat.length;
}
