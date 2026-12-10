import 'package:flutter/material.dart';
import '../models/student_input.dart';
import '../widgets/centered_content.dart';
import '../widgets/page_transition.dart';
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

class ResultScreen extends StatelessWidget {
  final StudentInput input;

  const ResultScreen({super.key, required this.input});

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);
  final Color darkNavy = const Color(0xFF1B2A52);
  final Color badgeColor = const Color(0xFFEAF1FF);

  // Warna bar per hasil (sesuai mockup): KSK biru, Kuliah oranye,
  // Bekerja hijau.
  final Color kskColor = const Color(0xFF3157C8);
  final Color kuliahColor = const Color(0xFFF59E0B);
  final Color bekerjaColor = const Color(0xFF059669);

  // Hasil contoh statis Bab 8 (belum memakai mesin fuzzy).
  static const double _persenKuliah = 36.41;
  static const double _persenBekerja = 18.27;
  static const double _persenKsk = 45.32;
  static const String _rekomendasiUtama = 'Kuliah Sambil Kerja';
  static const String _taglineUtama =
      'Gabungkan pendidikan dan karier untuk masa depan yang lebih baik!';

  // Alasan rekomendasi, contoh statis dari Bab 8 dokumen rancangan.
  static const List<String> _alasanRekomendasi = [
    'Minatmu melanjutkan pendidikan tinggi (rata-rata 4,2 dari skala 5).',
    'Nilai raportmu 82, cukup baik untuk melanjutkan ke perguruan tinggi.',
    'Pendapatan keluarga Rp2.000.000 per bulan masih rendah-sedang dan tanggungan 5 orang, sehingga kuliah penuh berisiko dari sisi biaya — kuliah sambil kerja memberi jalan tengah.',
  ];

  // Header biru gradasi dengan sudut bawah membulat, tombol kembali,
  // judul, dan tombol beranda (sesuai mockup).
  Widget _header(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2F6BFF), Color(0xFF3157C8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Stack(
        children: [
          // Lingkaran dekoratif kanan atas.
          Positioned(
            top: -70,
            right: -70,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            top: true,
            bottom: false,
            child: SizedBox(
              height: 56,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Text(
                      'Hasil Analisis',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.home, color: Colors.white),
                    tooltip: 'Beranda',
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        slideRoute(const DashboardScreen()),
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Kartu putih (sesuai mockup).
  Widget _kartu({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  // Judul seksi di dalam kartu: ikon + teks.
  Widget _judulSeksi(IconData icon, String title, {Color? warnaIkon}) {
    return Row(
      children: [
        Icon(icon, color: warnaIkon ?? primaryColor, size: 22),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: darkNavy,
          ),
        ),
      ],
    );
  }

  // Pil "Skor" di kartu rekomendasi utama: bintang + "Skor" + persen.
  Widget _skorPill(String persenTeks) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: Colors.amber, size: 16),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Skor',
                style: TextStyle(fontSize: 10, color: Colors.white),
              ),
              Text(
                persenTeks,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Kartu rekomendasi utama: gradasi biru.
  // Baris atas: label + pil Skor (lebar penuh, jadi label tidak terpotong).
  // Baris bawah: ilustrasi besar + garis + nama + tagline.
  Widget _kartuRekomendasiUtama() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3157C8), Color(0xFF2748A5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withValues(alpha: 0.30),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Rekomendasi Utama',
                style: TextStyle(fontSize: 13, color: Colors.white),
              ),
              const Spacer(),
              _skorPill('45,32%'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              SizedBox(
                width: 110,
                height: 96,
                child: Image.asset(
                  'assets/images/achievement.png',
                  fit: BoxFit.contain,
                ),
              ),
              Container(
                width: 1,
                height: 96,
                color: Colors.white.withValues(alpha: 0.30),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      _rekomendasiUtama,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _taglineUtama,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.4,
                        color: Colors.white.withValues(alpha: 0.90),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Satu baris hasil: ikon + nama + bar + persen.
  // lingkaranIkon true = ikon di dalam lingkaran biru muda (Ringkasan Hasil),
  // false = ikon polos (Nilai Alternatif).
  Widget _hasilRow({
    required String label,
    required IconData icon,
    required double persen,
    required String persenTeks,
    required Color warna,
    bool lingkaranIkon = true,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (lingkaranIkon)
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: primaryColor, size: 22),
          )
        else
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Icon(icon, color: primaryColor, size: 24),
          ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: darkNavy,
                ),
              ),
              const SizedBox(height: 6),
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: persen / 100),
                duration: const Duration(milliseconds: 900),
                builder: (context, value, child) {
                  return Container(
                    height: 8,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0E7F5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: value,
                      child: Container(
                        decoration: BoxDecoration(
                          color: warna,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          persenTeks,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: darkNavy,
          ),
        ),
      ],
    );
  }

  // Kartu Ringkasan Hasil: 3 hasil urut dari persen terbesar.
  Widget _kartuRingkasanHasil() {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulSeksi(Icons.bar_chart_outlined, 'Ringkasan Hasil'),
          const SizedBox(height: 16),
          _hasilRow(
            label: 'Kuliah Sambil Kerja',
            icon: Icons.school_outlined,
            persen: _persenKsk,
            persenTeks: '45,32%',
            warna: kskColor,
          ),
          const SizedBox(height: 16),
          _hasilRow(
            label: 'Kuliah',
            icon: Icons.menu_book_outlined,
            persen: _persenKuliah,
            persenTeks: '36,41%',
            warna: kuliahColor,
          ),
          const SizedBox(height: 16),
          _hasilRow(
            label: 'Bekerja',
            icon: Icons.work_outline,
            persen: _persenBekerja,
            persenTeks: '18,27%',
            warna: bekerjaColor,
          ),
        ],
      ),
    );
  }

  // Kartu Insight Penting: 3 alasan dengan centang hijau.
  Widget _kartuInsight() {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulSeksi(Icons.lightbulb_outline, 'Insight Penting'),
          const SizedBox(height: 14),
          ..._alasanRekomendasi.map(
            (alasan) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 22,
                    color: Color(0xFF059669),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      alasan,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: darkNavy,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Kartu Nilai Alternatif: 3 hasil yang sama, ikon polos.
  Widget _kartuNilaiAlternatif() {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _judulSeksi(
            Icons.emoji_events_outlined,
            'Nilai Alternatif',
            warnaIkon: Colors.amber,
          ),
          const SizedBox(height: 16),
          _hasilRow(
            label: 'Kuliah Sambil Kerja',
            icon: Icons.school_outlined,
            persen: _persenKsk,
            persenTeks: '45,32%',
            warna: kskColor,
            lingkaranIkon: false,
          ),
          const SizedBox(height: 16),
          _hasilRow(
            label: 'Kuliah',
            icon: Icons.menu_book_outlined,
            persen: _persenKuliah,
            persenTeks: '36,41%',
            warna: kuliahColor,
            lingkaranIkon: false,
          ),
          const SizedBox(height: 16),
          _hasilRow(
            label: 'Bekerja',
            icon: Icons.work_outline,
            persen: _persenBekerja,
            persenTeks: '18,27%',
            warna: bekerjaColor,
            lingkaranIkon: false,
          ),
        ],
      ),
    );
  }

  // Tombol bawah (selalu terlihat) + catatan rekomendasi.
  Widget _bottomArea(BuildContext context) {
    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.refresh, size: 20),
                    label: const Text(
                      'Analisis Ulang',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: BorderSide(color: primaryColor, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('Fitur export PDF segera tersedia.'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.download, size: 20),
                    label: const Text(
                      'Export PDF',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, size: 16, color: primaryColor),
              const SizedBox(width: 6),
              Text(
                'Hasil analisis ini bersifat rekomendasi.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          _header(context),
          Expanded(
            child: CenteredContent(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _kartuRekomendasiUtama(),
                    const SizedBox(height: 16),
                    _kartuRingkasanHasil(),
                    const SizedBox(height: 16),
                    _kartuInsight(),
                    const SizedBox(height: 16),
                    _kartuNilaiAlternatif(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
          _bottomArea(context),
        ],
      ),
    );
  }
}
