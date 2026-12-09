import 'package:flutter/material.dart';
import '../widgets/centered_content.dart';

class _Kampus {
  final String nama;
  final String kota;
  final String akreditasi;
  final String ukt;
  final String inisial;
  final Color warnaLogo;

  const _Kampus({
    required this.nama,
    required this.kota,
    required this.akreditasi,
    required this.ukt,
    required this.inisial,
    required this.warnaLogo,
  });
}

class _Prodi {
  final String nama;
  final String jenjang;

  const _Prodi({required this.nama, required this.jenjang});
}

class _Beasiswa {
  final String nama;
  final String penyedia;
  final String jenjang;
  final String inisial;
  final Color warnaLogo;

  const _Beasiswa({
    required this.nama,
    required this.penyedia,
    required this.jenjang,
    required this.inisial,
    required this.warnaLogo,
  });
}

class MasterDataScreen extends StatelessWidget {
  const MasterDataScreen({super.key});

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);

  static const List<_Kampus> _daftarKampus = [
    _Kampus(
      nama: 'Universitas Indonesia',
      kota: 'Depok',
      akreditasi: 'Akreditasi A',
      ukt: 'UKT mulai Rp500.000/semester',
      inisial: 'UI',
      warnaLogo: Color(0xFFF2B705),
    ),
    _Kampus(
      nama: 'Universitas Gadjah Mada',
      kota: 'Yogyakarta',
      akreditasi: 'Akreditasi A',
      ukt: 'UKT mulai Rp500.000/semester',
      inisial: 'UGM',
      warnaLogo: Color(0xFFA67C37),
    ),
    _Kampus(
      nama: 'Institut Teknologi Bandung',
      kota: 'Bandung',
      akreditasi: 'Akreditasi A',
      ukt: 'UKT mulai Rp500.000/semester',
      inisial: 'ITB',
      warnaLogo: Color(0xFF1E5AA8),
    ),
    _Kampus(
      nama: 'Universitas Padjadjaran',
      kota: 'Bandung',
      akreditasi: 'Akreditasi A',
      ukt: 'UKT mulai Rp500.000/semester',
      inisial: 'UNPAD',
      warnaLogo: Color(0xFF2E7D32),
    ),
    _Kampus(
      nama: 'Universitas Brawijaya',
      kota: 'Malang',
      akreditasi: 'Akreditasi A',
      ukt: 'UKT mulai Rp500.000/semester',
      inisial: 'UB',
      warnaLogo: Color(0xFF1565C0),
    ),
    _Kampus(
      nama: 'Universitas Negeri Jakarta',
      kota: 'Jakarta',
      akreditasi: 'Akreditasi A',
      ukt: 'UKT mulai Rp500.000/semester',
      inisial: 'UNJ',
      warnaLogo: Color(0xFF00897B),
    ),
  ];

  static const List<_Prodi> _daftarProdi = [
    _Prodi(nama: 'Sistem Informasi', jenjang: 'S1'),
    _Prodi(nama: 'Teknik Informatika', jenjang: 'S1'),
    _Prodi(nama: 'Manajemen', jenjang: 'S1'),
    _Prodi(nama: 'Akuntansi', jenjang: 'S1'),
    _Prodi(nama: 'Teknik Elektro', jenjang: 'S1'),
    _Prodi(nama: 'Ilmu Komunikasi', jenjang: 'S1'),
    _Prodi(nama: 'Teknik Sipil', jenjang: 'S1'),
    _Prodi(nama: 'Kedokteran', jenjang: 'S1'),
  ];

  static const List<_Beasiswa> _daftarBeasiswa = [
    _Beasiswa(
      nama: 'KIP Kuliah',
      penyedia: 'Pemerintah',
      jenjang: 'S1',
      inisial: 'KIP',
      warnaLogo: Color(0xFF3157C8),
    ),
    _Beasiswa(
      nama: 'Beasiswa Unggulan Kemendikbud',
      penyedia: 'Kemendikbud',
      jenjang: 'S1',
      inisial: 'BU',
      warnaLogo: Color(0xFF1E5AA8),
    ),
    _Beasiswa(
      nama: 'Beasiswa LPDP',
      penyedia: 'LPDP',
      jenjang: 'S2/S3',
      inisial: 'LPDP',
      warnaLogo: Color(0xFFF59E0B),
    ),
    _Beasiswa(
      nama: 'Beasiswa Bank Indonesia',
      penyedia: 'Bank Indonesia',
      jenjang: 'S1',
      inisial: 'BI',
      warnaLogo: Color(0xFF1565C0),
    ),
    _Beasiswa(
      nama: 'Beasiswa Djarum',
      penyedia: 'Djarum Foundation',
      jenjang: 'S1',
      inisial: 'DJ',
      warnaLogo: Color(0xFFC62828),
    ),
  ];

  void _tampilkanSegeraTersedia(BuildContext context, String fitur) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Fitur $fitur segera tersedia')),
    );
  }

  Widget _kartu({
    required Widget isi,
    required BuildContext context,
  }) {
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: isi),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                color: primaryColor,
                onPressed: () => _tampilkanSegeraTersedia(context, 'edit'),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                color: Colors.red,
                onPressed: () => _tampilkanSegeraTersedia(context, 'hapus'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _badgeInisial(String inisial, Color warna) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: warna,
      child: Text(
        inisial,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _badgeJenjang(String jenjang) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EDFB),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        jenjang,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
      ),
    );
  }

  Widget _teksSekunder(String teks) {
    return Text(
      teks,
      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
    );
  }

  Widget _tabKampus(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ..._daftarKampus.map(
          (kampus) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _kartu(
              context: context,
              isi: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _badgeInisial(kampus.inisial, kampus.warnaLogo),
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
                        _teksSekunder(kampus.kota),
                        const SizedBox(height: 4),
                        _teksSekunder(kampus.akreditasi),
                        const SizedBox(height: 4),
                        Text(
                          kampus.ukt,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tabProdi(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ..._daftarProdi.map(
          (prodi) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _kartu(
              context: context,
              isi: Row(
                children: [
                  Expanded(
                    child: Text(
                      prodi.nama,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _badgeJenjang(prodi.jenjang),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tabBeasiswa(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ..._daftarBeasiswa.map(
          (beasiswa) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _kartu(
              context: context,
              isi: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _badgeInisial(beasiswa.inisial, beasiswa.warnaLogo),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                beasiswa.nama,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _badgeJenjang(beasiswa.jenjang),
                          ],
                        ),
                        const SizedBox(height: 4),
                        _teksSekunder(beasiswa.penyedia),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          title: const Text('Data Master'),
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Kampus'),
              Tab(text: 'Program Studi'),
              Tab(text: 'Beasiswa'),
            ],
          ),
        ),
        body: SafeArea(
          child: CenteredContent(
            child: TabBarView(
              children: [
                _tabKampus(context),
                _tabProdi(context),
                _tabBeasiswa(context),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: primaryColor,
          onPressed: () => _tampilkanSegeraTersedia(context, 'tambah'),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
