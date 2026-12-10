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

class CampusScreen extends StatefulWidget {
  const CampusScreen({super.key});

  @override
  State<CampusScreen> createState() => _CampusScreenState();
}

class _CampusScreenState extends State<CampusScreen> {
  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);
  final Color darkNavy = const Color(0xFF1B2A52);

  // Pilihan kampus hanya Pulau Jawa.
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

  static const List<String> _filterKota = [
    'Semua',
    'Jakarta',
    'Yogyakarta',
    'Bandung',
    'Malang',
  ];

  String _query = '';
  String _kotaTerpilih = 'Semua';

  List<_Kampus> get _kampusTampil {
    return _daftarKampus.where((kampus) {
      final cocokKota =
          _kotaTerpilih == 'Semua' || kampus.kota == _kotaTerpilih;
      final kataKunci = _query.trim().toLowerCase();
      final cocokCari = kataKunci.isEmpty ||
          kampus.nama.toLowerCase().contains(kataKunci) ||
          kampus.kota.toLowerCase().contains(kataKunci);
      return cocokKota && cocokCari;
    }).toList();
  }

  // Daftar tampil tanpa filter/pencarian (untuk badge Rekomendasi Utama).
  bool get _tampilSemua =>
      _kotaTerpilih == 'Semua' && _query.trim().isEmpty;

  IconData _ikonFilter(String kota) {
    switch (kota) {
      case 'Semua':
        return Icons.grid_view_rounded;
      case 'Jakarta':
        return Icons.location_on_outlined;
      case 'Yogyakarta':
        return Icons.account_balance_outlined;
      case 'Bandung':
        return Icons.location_city_outlined;
      case 'Malang':
        return Icons.apartment_outlined;
      default:
        return Icons.location_on_outlined;
    }
  }

  // Header gradasi biru, sudut bawah membulat, topi wisuda dekoratif.
  Widget _header() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2F6BFF), Color(0xFF3157C8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Stack(
        children: [
          // Lingkaran dekoratif kanan atas.
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.10),
              ),
            ),
          ),
          // Topi wisuda dekoratif (seperti mockup).
          Positioned(
            top: -14,
            right: 8,
            child: Transform.rotate(
              angle: 0.12,
              child: Icon(
                Icons.school,
                size: 88,
                color: darkNavy.withValues(alpha: 0.45),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              child: Row(
                children: [
                  Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.pop(context),
                      child: const SizedBox(
                        width: 40,
                        height: 40,
                        child: Icon(
                          Icons.arrow_back,
                          color: Color(0xFF3157C8),
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Rekomendasi Kampus',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // Spacer agar judul tetap di tengah.
                  const SizedBox(width: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Chip filter kota dengan ikon, bentuk pill.
  Widget _filterChip(String label) {
    final terpilih = _kotaTerpilih == label;
    final warnaIkon = terpilih ? Colors.white : primaryColor;
    return Material(
      color: terpilih ? primaryColor : Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          setState(() {
            _kotaTerpilih = label;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: terpilih ? primaryColor : const Color(0xFFE0E0E0),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_ikonFilter(label), size: 16, color: warnaIkon),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: terpilih ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Tombol Lihat Detail (outline pill).
  Widget _tombolDetail(_Kampus kampus) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Detail ${kampus.nama} segera tersedia.'),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: primaryColor, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Lihat Detail',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(width: 2),
            Icon(Icons.chevron_right, color: primaryColor, size: 16),
          ],
        ),
      ),
    );
  }

  // Kartu kampus: logo + nama + centang + kota/akreditasi + UKT + Detail.
  // Badge "Rekomendasi Utama" hanya di kartu pertama saat daftar penuh.
  Widget _kampusCard(_Kampus kampus, {bool isUtama = false}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo kampus (badge inisial warna khas).
              CircleAvatar(
                radius: 28,
                backgroundColor: kampus.warnaLogo,
                child: Text(
                  kampus.inisial,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Info kampus.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nama + centang terverifikasi + tombol Detail.
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  kampus.nama,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1B2A52),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 2),
                                child: Icon(
                                  Icons.verified,
                                  color: primaryColor,
                                  size: 17,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        _tombolDetail(kampus),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Kota | Akreditasi (satu baris).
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
                        const SizedBox(width: 6),
                        Text(
                          '|',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade400,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.star,
                          size: 14,
                          color: Colors.orange,
                        ),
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
                    const SizedBox(height: 8),
                    // UKT pill.
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF1FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.account_balance_wallet,
                            size: 14,
                            color: primaryColor,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              kampus.ukt,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Badge Rekomendasi Utama (menempel di tepi atas kartu).
        if (isUtama)
          Positioned(
            top: -10,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, color: Colors.white, size: 12),
                  SizedBox(width: 4),
                  Text(
                    'Rekomendasi Utama',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // Banner bawah: gambar gedung full-width, teks langsung di atas gambar
  // tanpa latar (sama seperti banner carousel di dashboard).
  Widget _bannerBawah() {
    final textShadow = [
      Shadow(
        color: Colors.black.withValues(alpha: 0.45),
        blurRadius: 6,
        offset: const Offset(0, 2),
      ),
    ];
    return Container(
      width: double.infinity,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/campus_building.png',
              fit: BoxFit.cover,
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wujudkan Masa Depan Terbaikmu',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      shadows: textShadow,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Bersama ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: textShadow,
                          ),
                        ),
                        TextSpan(
                          text: 'NEXTSTEP',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: textShadow,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Langkah tepat untuk masa depan yang lebih baik!',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                      shadows: textShadow,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final kampusTampil = _kampusTampil;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Column(
        children: [
          _header(),
          Expanded(
            child: SafeArea(
              top: false,
              child: CenteredContent(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Pencarian
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withValues(alpha: 0.06),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: TextField(
                          onChanged: (value) {
                            setState(() {
                              _query = value;
                            });
                          },
                          decoration: InputDecoration(
                            hintText: 'Cari kampus...',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: primaryColor,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Filter kota
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final kota in _filterKota) ...[
                              _filterChip(kota),
                              const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Daftar kampus atau empty state
                      if (kampusTampil.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    Colors.black.withValues(alpha: 0.06),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Text(
                            'Tidak ada kampus yang cocok dengan pencarianmu.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        )
                      else
                        ...kampusTampil.asMap().entries.map(
                          (entry) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _kampusCard(
                              entry.value,
                              isUtama: _tampilSemua && entry.key == 0,
                            ),
                          ),
                        ),

                      const SizedBox(height: 8),

                      // Banner bawah
                      _bannerBawah(),

                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
