import 'package:flutter/material.dart';
import '../widgets/centered_content.dart';

class _Riwayat {
  final String tanggal;
  final String nama;
  final double persenKuliah;
  final double persenBekerja;
  final double persenKsk;
  final String rekomendasi;

  const _Riwayat({
    required this.tanggal,
    required this.nama,
    required this.persenKuliah,
    required this.persenBekerja,
    required this.persenKsk,
    required this.rekomendasi,
  });

  double get persenUtama {
    if (rekomendasi == 'Kuliah Sambil Kerja') return persenKsk;
    if (rekomendasi == 'Bekerja') return persenBekerja;
    return persenKuliah;
  }

  static String formatPersen(double nilai) =>
      '${nilai.toStringAsFixed(2).replaceAll('.', ',')}%';
}

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);

  static const List<_Riwayat> _daftarRiwayat = [
    _Riwayat(
      tanggal: '10 Desember 2026',
      nama: 'Andi Pratama',
      persenKuliah: 36.41,
      persenBekerja: 18.27,
      persenKsk: 45.32,
      rekomendasi: 'Kuliah Sambil Kerja',
    ),
    _Riwayat(
      tanggal: '2 Desember 2026',
      nama: 'Budi Santoso',
      persenKuliah: 52.40,
      persenBekerja: 21.15,
      persenKsk: 26.45,
      rekomendasi: 'Kuliah',
    ),
  ];

  Widget _riwayatCard(_Riwayat riwayat) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.history, color: primaryColor, size: 32),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  riwayat.nama,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  riwayat.tanggal,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8EDFB),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${riwayat.rekomendasi} — ${_Riwayat.formatPersen(riwayat.persenUtama)}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Kuliah ${_Riwayat.formatPersen(riwayat.persenKuliah)} • '
                  'Bekerja ${_Riwayat.formatPersen(riwayat.persenBekerja)} • '
                  'KSK ${_Riwayat.formatPersen(riwayat.persenKsk)}',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(Icons.history, size: 40, color: Colors.grey.shade400),

          const SizedBox(height: 10),

          const Text(
            'Belum Ada Riwayat Analisis',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),

          const SizedBox(height: 5),

          Text(
            'Hasil analisis yang kamu lakukan nantinya '
            'akan ditampilkan di sini.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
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
        title: const Text('Riwayat Analisis'),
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
                // Judul halaman
                const Text(
                  'Riwayat Analisismu',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

              const SizedBox(height: 8),

              Text(
                'Daftar analisis yang pernah kamu lakukan sebelumnya.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 20),

              // Daftar riwayat atau empty state
              if (_daftarRiwayat.isEmpty)
                _emptyState()
              else
                ..._daftarRiwayat.map(
                  (riwayat) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _riwayatCard(riwayat),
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
