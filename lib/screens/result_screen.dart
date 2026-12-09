import 'package:flutter/material.dart';
import '../models/student_input.dart';
import '../widgets/centered_content.dart';
import '../widgets/page_transition.dart';
import 'campus_screen.dart';
import 'dashboard_screen.dart';

// Data contoh untuk tampilan, dipakai saat membuka Hasil Analisis dari dashboard.
// Persentase di bawah ini contoh statis dari Bab 8 dokumen rancangan:
// minat 4,2; nilai 82; pendapatan Rp2.000.000; tanggungan 5.
const sampleStudentInput = StudentInput(
  nama: 'Andi Pratama',
  kelas: 'XII',
  sekolah: 'SMK Negeri 1 Tangerang',
  jawabanMinat: [4, 4, 4, 5, 4, 4, 4, 5, 4, 5, 4, 4, 4, 4, 4],
  nilaiRaport: 82,
  pendapatanGabungan: 2000000,
  jumlahTanggungan: 5,
  jurusanDiminati: 'Sistem Informasi',
  domisili: 'Tangerang',
  kemampuanBiaya: 3000000,
  pilihanJadwal: 'fleksibel',
  bersediaKsk: true,
);

class _KampusSingkat {
  final String nama;
  final String kota;
  final String akreditasi;
  final String inisial;
  final Color warnaLogo;

  const _KampusSingkat({
    required this.nama,
    required this.kota,
    required this.akreditasi,
    required this.inisial,
    required this.warnaLogo,
  });
}

class _AturanAktif {
  final String minat;
  final String nilai;
  final String pendapatan;
  final String tanggungan;
  final String alpha;
  final String zKuliah;
  final String zBekerja;
  final String zKsk;

  const _AturanAktif({
    required this.minat,
    required this.nilai,
    required this.pendapatan,
    required this.tanggungan,
    required this.alpha,
    required this.zKuliah,
    required this.zBekerja,
    required this.zKsk,
  });
}

class ResultScreen extends StatelessWidget {
  final StudentInput input;

  const ResultScreen({super.key, required this.input});

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);
  final Color kuliahColor = const Color(0xFF3157C8);
  final Color bekerjaColor = const Color(0xFFF59E0B);
  final Color sambilKerjaColor = const Color(0xFF059669);

  // Tiga kampus teratas dari data statis.
  static const List<_KampusSingkat> _kampusRekomendasi = [
    _KampusSingkat(
      nama: 'Universitas Indonesia',
      kota: 'Depok',
      akreditasi: 'Akreditasi A',
      inisial: 'UI',
      warnaLogo: Color(0xFFF2B705),
    ),
    _KampusSingkat(
      nama: 'Universitas Gadjah Mada',
      kota: 'Yogyakarta',
      akreditasi: 'Akreditasi A',
      inisial: 'UGM',
      warnaLogo: Color(0xFFA67C37),
    ),
    _KampusSingkat(
      nama: 'Universitas Negeri Jakarta',
      kota: 'Jakarta',
      akreditasi: 'Akreditasi A',
      inisial: 'UNJ',
      warnaLogo: Color(0xFF00897B),
    ),
  ];

  // Alasan rekomendasi, contoh statis dari Bab 8 dokumen rancangan.
  static const List<String> _alasanRekomendasi = [
    'Minatmu melanjutkan pendidikan tinggi (rata-rata 4,2 dari skala 5).',
    'Nilai raportmu 82, cukup baik untuk melanjutkan ke perguruan tinggi.',
    'Pendapatan keluarga Rp2.000.000 per bulan masih rendah-sedang dan tanggungan 5 orang, sehingga kuliah penuh berisiko dari sisi biaya — kuliah sambil kerja memberi jalan tengah.',
  ];

  // 8 aturan aktif dari contoh Bab 8 dokumen rancangan.
  static const List<_AturanAktif> _aturanAktif = [
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Sedang',
      pendapatan: 'Rendah',
      tanggungan: 'Sedang',
      alpha: '0,500',
      zKuliah: '58',
      zBekerja: '38',
      zKsk: '77',
    ),
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Sedang',
      pendapatan: 'Rendah',
      tanggungan: 'Banyak',
      alpha: '0,333',
      zKuliah: '50',
      zBekerja: '46',
      zKsk: '84',
    ),
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Sedang',
      pendapatan: 'Sedang',
      tanggungan: 'Sedang',
      alpha: '0,500',
      zKuliah: '68',
      zBekerja: '30',
      zKsk: '70',
    ),
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Sedang',
      pendapatan: 'Sedang',
      tanggungan: 'Banyak',
      alpha: '0,333',
      zKuliah: '60',
      zBekerja: '38',
      zKsk: '77',
    ),
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Tinggi',
      pendapatan: 'Rendah',
      tanggungan: 'Sedang',
      alpha: '0,400',
      zKuliah: '70',
      zBekerja: '28',
      zKsk: '87',
    ),
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Tinggi',
      pendapatan: 'Rendah',
      tanggungan: 'Banyak',
      alpha: '0,333',
      zKuliah: '62',
      zBekerja: '36',
      zKsk: '94',
    ),
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Tinggi',
      pendapatan: 'Sedang',
      tanggungan: 'Sedang',
      alpha: '0,400',
      zKuliah: '80',
      zBekerja: '20',
      zKsk: '80',
    ),
    _AturanAktif(
      minat: 'Tinggi',
      nilai: 'Tinggi',
      pendapatan: 'Sedang',
      tanggungan: 'Banyak',
      alpha: '0,333',
      zKuliah: '72',
      zBekerja: '28',
      zKsk: '87',
    ),
  ];

  String _formatRupiah(double value) {
    final angka = value.round().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < angka.length; i++) {
      if (i > 0 && (angka.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(angka[i]);
    }
    return 'Rp $buffer';
  }

  String _kapitalAwal(String teks) {
    if (teks.isEmpty) return teks;
    return teks[0].toUpperCase() + teks.substring(1);
  }

  Widget _kartuPutih({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  // Satu baris persen: ikon di kotak biru muda, label + persen, lalu bar animasi.
  Widget _persenRow(
    String label,
    IconData icon,
    double persen,
    String persenTeks,
    Color warna, {
    bool highlight = false,
  }) {
    final isi = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF0FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: primaryColor, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    persenTeks,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: persen / 100),
                duration: const Duration(milliseconds: 900),
                builder: (context, value, child) {
                  return Container(
                    height: 12,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: value,
                      child: Container(
                        decoration: BoxDecoration(
                          color: warna,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );

    if (!highlight) return isi;

    // Baris rekomendasi utama diberi highlight hijau muda.
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5EE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: isi,
    );
  }

  Widget _dataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _subJudul(String judul) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        judul,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _fuzzifikasiRow(String variabel, String derajat) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              variabel,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              derajat,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _aturanRow(int nomor, _AturanAktif aturan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Aturan $nomor: ${aturan.minat} · ${aturan.nilai} · ${aturan.pendapatan} · ${aturan.tanggungan}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'α = ${aturan.alpha}   ·   z Kuliah ${aturan.zKuliah} · Bekerja ${aturan.zBekerja} · KSK ${aturan.zKsk}',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }

  Widget _kampusRow(_KampusSingkat kampus) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: kampus.warnaLogo,
            child: Text(
              kampus.inisial,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kampus.nama,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 14,
                      color: primaryColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      kampus.kota,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.star, size: 14, color: Colors.orange),
                    const SizedBox(width: 4),
                    Text(
                      kampus.akreditasi,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.workspace_premium_outlined,
                      size: 14,
                      color: Color(0xFF059669),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Berpotensi: KIP Kuliah',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Hasil Analisis'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: CenteredContent(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kartu rekomendasi utama
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3157C8), Color(0xFF2748A5)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 96,
                        height: 80,
                        child: Image.asset(
                          'assets/images/achievement.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(
                                  Icons.star,
                                  color: Colors.white,
                                  size: 14,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Rekomendasi Utama',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Kuliah Sambil Kerja',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              '45,32% kecocokan',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Kartu rincian persentase (satu kartu, tiga baris)
                _kartuPutih(
                  child: Column(
                    children: [
                      _persenRow(
                        'Kuliah',
                        Icons.school,
                        36.41,
                        '36,41%',
                        kuliahColor,
                      ),
                      const SizedBox(height: 16),
                      _persenRow(
                        'Bekerja',
                        Icons.work_outline,
                        18.27,
                        '18,27%',
                        bekerjaColor,
                      ),
                      const SizedBox(height: 16),
                      _persenRow(
                        'Kuliah Sambil Kerja',
                        Icons.school,
                        45.32,
                        '45,32%',
                        sambilKerjaColor,
                        highlight: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Kartu alasan rekomendasi
                _kartuPutih(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(
                            Icons.lightbulb_outline,
                            color: Colors.amber,
                            size: 22,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Kenapa rekomendasi ini?',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ..._alasanRekomendasi.map(
                        (alasan) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle,
                                size: 18,
                                color: Color(0xFF059669),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  alasan,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade700,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Kartu rincian perhitungan Fuzzy (expandable)
                _kartuPutih(
                  child: ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    childrenPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.calculate_outlined,
                      color: primaryColor,
                      size: 22,
                    ),
                    title: const Text(
                      'Rincian Perhitungan Fuzzy',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    children: [
                      const SizedBox(height: 4),
                      _subJudul('Fuzzifikasi'),
                      _fuzzifikasiRow(
                        'Minat 4,2',
                        'Tinggi 1,00',
                      ),
                      _fuzzifikasiRow(
                        'Nilai 82',
                        'Sedang 0,60 · Tinggi 0,40',
                      ),
                      _fuzzifikasiRow(
                        'Pendapatan 2,0 jt',
                        'Rendah 0,50 · Sedang 0,50',
                      ),
                      _fuzzifikasiRow(
                        'Tanggungan 5',
                        'Sedang 0,667 · Banyak 0,333',
                      ),
                      _subJudul('Aturan Aktif (8 aturan)'),
                      Text(
                        'Minat · Nilai · Pendapatan · Tanggungan',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ..._aturanAktif.asMap().entries.map(
                            (entry) => _aturanRow(entry.key + 1, entry.value),
                          ),
                      _subJudul('Agregasi dan Normalisasi'),
                      _dataRow('Σ α', '3,133'),
                      _dataRow('Z mentah Kuliah', '65,21'),
                      _dataRow('Z mentah Bekerja', '32,72'),
                      _dataRow('Z mentah Kuliah Sambil Kerja', '81,16'),
                      _dataRow('Total Z mentah', '179,09'),
                      _dataRow('Kuliah', '36,41%'),
                      _dataRow('Bekerja', '18,27%'),
                      _dataRow('Kuliah Sambil Kerja', '45,32%'),
                      const SizedBox(height: 10),
                      Text(
                        'Rincian ini ditampilkan untuk keterlacakan perhitungan.',
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Kartu kampus yang direkomendasikan
                _kartuPutih(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(
                            Icons.school_outlined,
                            color: Color(0xFF3157C8),
                            size: 22,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Kampus yang Direkomendasikan',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      ..._kampusRekomendasi.map(
                        (kampus) => _kampusRow(kampus),
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              slideRoute(const CampusScreen()),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: primaryColor,
                            side: BorderSide(color: primaryColor, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'LIHAT SEMUA KAMPUS',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Kartu ringkasan data
                _kartuPutih(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ringkasan Data',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _dataRow('Nama', input.nama),
                      _dataRow('Kelas', input.kelas),
                      _dataRow('Sekolah', input.sekolah),
                      _dataRow(
                        'Skor Minat',
                        '${input.skorMinat.toStringAsFixed(1).replaceAll('.', ',')} / 5',
                      ),
                      _dataRow(
                        'Nilai Raport',
                        '${input.nilaiRaport.toStringAsFixed(0)} / 100',
                      ),
                      _dataRow(
                        'Pendapatan Gabungan',
                        '${_formatRupiah(input.pendapatanGabungan)} / bulan',
                      ),
                      _dataRow(
                        'Tanggungan',
                        '${input.jumlahTanggungan} orang',
                      ),
                      _dataRow('Jurusan Diminati', input.jurusanDiminati),
                      _dataRow('Domisili', input.domisili),
                      _dataRow(
                        'Kemampuan Biaya',
                        '${_formatRupiah(input.kemampuanBiaya)} / semester',
                      ),
                      _dataRow(
                        'Pilihan Jadwal',
                        _kapitalAwal(input.pilihanJadwal),
                      ),
                      _dataRow(
                        'Kesediaan Kuliah Sambil Kerja',
                        input.bersediaKsk ? 'Ya' : 'Tidak',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Tombol berdampingan: ubah data dan lihat kampus
                SizedBox(
                  height: 52,
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: primaryColor,
                            side: BorderSide(color: primaryColor, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'UBAH DATA',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              slideRoute(const CampusScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'LIHAT KAMPUS',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Tombol kembali ke dashboard
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        slideRoute(const DashboardScreen()),
                        (route) => false,
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.arrow_back, color: primaryColor, size: 20),
                        const SizedBox(width: 6),
                        Text(
                          'Kembali ke Dashboard',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
