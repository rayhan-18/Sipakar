import 'package:flutter/material.dart';

class _Kampus {
  final String nama;
  final String kota;
  final String jenis;

  const _Kampus({
    required this.nama,
    required this.kota,
    required this.jenis,
  });
}

class CampusScreen extends StatelessWidget {
  const CampusScreen({super.key});

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);

  static const List<_Kampus> _daftarKampus = [
    _Kampus(
      nama: 'Universitas Indonesia',
      kota: 'Depok',
      jenis: 'Negeri',
    ),
    _Kampus(
      nama: 'Universitas Gadjah Mada',
      kota: 'Yogyakarta',
      jenis: 'Negeri',
    ),
    _Kampus(
      nama: 'Institut Teknologi Bandung',
      kota: 'Bandung',
      jenis: 'Negeri',
    ),
    _Kampus(
      nama: 'Universitas Padjadjaran',
      kota: 'Bandung',
      jenis: 'Negeri',
    ),
    _Kampus(
      nama: 'Universitas Brawijaya',
      kota: 'Malang',
      jenis: 'Negeri',
    ),
    _Kampus(
      nama: 'Universitas Negeri Jakarta',
      kota: 'Jakarta',
      jenis: 'Negeri',
    ),
  ];

  Widget _kampusCard(_Kampus kampus) {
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
          Icon(Icons.school, color: primaryColor, size: 32),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kampus.nama,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  kampus.kota,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFE8EDFB),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              kampus.jenis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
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
        title: const Text('Rekomendasi Kampus'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul halaman
              const Text(
                'Kampus yang Sesuai Untukmu',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                'Berikut kampus negeri yang dapat menjadi pilihan berdasarkan hasil analisismu.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 20),

              // Daftar kampus
              ..._daftarKampus.map(
                (kampus) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _kampusCard(kampus),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
