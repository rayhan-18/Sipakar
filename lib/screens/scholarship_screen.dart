import 'package:flutter/material.dart';

class _Beasiswa {
  final String nama;
  final String deskripsi;

  const _Beasiswa({required this.nama, required this.deskripsi});
}

class ScholarshipScreen extends StatelessWidget {
  const ScholarshipScreen({super.key});

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);

  static const List<_Beasiswa> _daftarBeasiswa = [
    _Beasiswa(
      nama: 'KIP Kuliah',
      deskripsi:
          'Bantuan biaya kuliah dari pemerintah untuk siswa berprestasi dari keluarga kurang mampu.',
    ),
    _Beasiswa(
      nama: 'Beasiswa Unggulan Kemendikbud',
      deskripsi:
          'Beasiswa dari Kemendikbud untuk siswa berprestasi di jenjang perguruan tinggi.',
    ),
    _Beasiswa(
      nama: 'Beasiswa LPDP',
      deskripsi:
          'Beasiswa dari Lembaga Pengelola Dana Pendidikan untuk melanjutkan studi ke jenjang yang lebih tinggi.',
    ),
    _Beasiswa(
      nama: 'Beasiswa Bank Indonesia',
      deskripsi:
          'Beasiswa dari Bank Indonesia untuk mahasiswa berprestasi di perguruan tinggi mitra.',
    ),
    _Beasiswa(
      nama: 'Beasiswa Djarum',
      deskripsi:
          'Beasiswa dari Djarum Foundation untuk mahasiswa berprestasi di berbagai perguruan tinggi.',
    ),
  ];

  Widget _beasiswaCard(_Beasiswa beasiswa) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.workspace_premium, color: primaryColor, size: 32),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  beasiswa.nama,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  beasiswa.deskripsi,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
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
        title: const Text('Rekomendasi Beasiswa'),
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
                'Beasiswa yang Bisa Kamu Coba',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                'Berikut beasiswa yang dapat membantu biaya pendidikanmu berdasarkan kondisimu.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 20),

              // Daftar beasiswa
              ..._daftarBeasiswa.map(
                (beasiswa) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _beasiswaCard(beasiswa),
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
