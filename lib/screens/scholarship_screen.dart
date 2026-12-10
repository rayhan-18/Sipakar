import 'package:flutter/material.dart';
import '../widgets/centered_content.dart';

class _Beasiswa {
  final String nama;
  final String deskripsi;
  final String kategori; // 'Dalam Negeri' atau 'Luar Negeri'
  final String jenis; // 'Pemerintah' atau 'Swasta'
  final String periode; // contoh: '01 Jun – 31 Jul 2026'
  final String inisial;
  final Color warnaLogo;

  const _Beasiswa({
    required this.nama,
    required this.deskripsi,
    required this.kategori,
    required this.jenis,
    required this.periode,
    required this.inisial,
    required this.warnaLogo,
  });
}

class ScholarshipScreen extends StatefulWidget {
  const ScholarshipScreen({super.key});

  @override
  State<ScholarshipScreen> createState() => _ScholarshipScreenState();
}

class _ScholarshipScreenState extends State<ScholarshipScreen> {
  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);
  final Color darkNavy = const Color(0xFF1B2A52);

  static const List<_Beasiswa> _daftarBeasiswa = [
    _Beasiswa(
      nama: 'KIP Kuliah',
      deskripsi:
          'Bantuan biaya pendidikan bagi mahasiswa dari keluarga kurang mampu.',
      kategori: 'Dalam Negeri',
      jenis: 'Pemerintah',
      periode: '01 Jun – 31 Jul 2026',
      inisial: 'KIP',
      warnaLogo: Color(0xFF3157C8),
    ),
    _Beasiswa(
      nama: 'Beasiswa Unggulan Kemendikbud',
      deskripsi: 'Beasiswa untuk pelajar berprestasi di dalam negeri.',
      kategori: 'Dalam Negeri',
      jenis: 'Pemerintah',
      periode: '01 Apr – 30 Jun 2026',
      inisial: 'BU',
      warnaLogo: Color(0xFF1E5AA8),
    ),
    _Beasiswa(
      nama: 'Beasiswa LPDP',
      deskripsi: 'Beasiswa untuk melanjutkan studi S2/S3 di luar negeri.',
      kategori: 'Luar Negeri',
      jenis: 'Pemerintah',
      periode: '01 Feb – 31 Mei 2026',
      inisial: 'LPDP',
      warnaLogo: Color(0xFFF59E0B),
    ),
    _Beasiswa(
      nama: 'Djarum Beasiswa Plus',
      deskripsi:
          'Beasiswa untuk mahasiswa berprestasi di berbagai perguruan tinggi.',
      kategori: 'Dalam Negeri',
      jenis: 'Swasta',
      periode: '01 Des – 31 Mar 2026',
      inisial: 'DJ',
      warnaLogo: Color(0xFFC62828),
    ),
    _Beasiswa(
      nama: 'Beasiswa Tanoto Foundation',
      deskripsi:
          'Beasiswa untuk mahasiswa berprestasi dari seluruh Indonesia.',
      kategori: 'Dalam Negeri',
      jenis: 'Swasta',
      periode: '01 Jan – 31 Mar 2026',
      inisial: 'TF',
      warnaLogo: Color(0xFF2E7D32),
    ),
  ];

  static const List<String> _filterKategori = [
    'Semua',
    'Dalam Negeri',
    'Luar Negeri',
  ];

  String _query = '';
  String _kategoriTerpilih = 'Semua';

  List<_Beasiswa> get _beasiswaTampil {
    return _daftarBeasiswa.where((beasiswa) {
      final cocokKategori = _kategoriTerpilih == 'Semua' ||
          beasiswa.kategori == _kategoriTerpilih;
      final kataKunci = _query.trim().toLowerCase();
      final cocokCari = kataKunci.isEmpty ||
          beasiswa.nama.toLowerCase().contains(kataKunci) ||
          beasiswa.jenis.toLowerCase().contains(kataKunci);
      return cocokKategori && cocokCari;
    }).toList();
  }

  IconData _ikonFilter(String kategori) {
    switch (kategori) {
      case 'Semua':
        return Icons.grid_view_rounded;
      case 'Dalam Negeri':
        return Icons.home_outlined;
      case 'Luar Negeri':
        return Icons.public_outlined;
      default:
        return Icons.grid_view_rounded;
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
                      'Rekomendasi Beasiswa',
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

  // Chip filter kategori dengan ikon, bentuk pill.
  Widget _filterChip(String label) {
    final terpilih = _kategoriTerpilih == label;
    final warnaIkon = terpilih ? Colors.white : primaryColor;
    return Material(
      color: terpilih ? primaryColor : Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          setState(() {
            _kategoriTerpilih = label;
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

  // Pill kategori: Dalam Negeri (biru) / Luar Negeri (ungu).
  Widget _pillKategori(String kategori) {
    final isLuar = kategori == 'Luar Negeri';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color:
            isLuar ? const Color(0xFFF3E8FF) : const Color(0xFFEAF1FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        kategori,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: isLuar ? const Color(0xFF7C3AED) : primaryColor,
        ),
      ),
    );
  }

  // Kartu beasiswa: logo + nama + pill kategori + jenis + deskripsi + periode.
  Widget _beasiswaCard(_Beasiswa beasiswa) {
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo beasiswa (badge inisial warna khas).
          CircleAvatar(
            radius: 28,
            backgroundColor: beasiswa.warnaLogo,
            child: Text(
              beasiswa.inisial,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Info beasiswa.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nama + pill kategori + chevron.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        beasiswa.nama,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B2A52),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _pillKategori(beasiswa.kategori),
                    const SizedBox(width: 2),
                    Icon(
                      Icons.chevron_right,
                      color: primaryColor,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Bintang + jenis beasiswa.
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      size: 14,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Beasiswa ${beasiswa.jenis}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Deskripsi.
                Text(
                  beasiswa.deskripsi,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                // Pendaftaran pill.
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
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: primaryColor,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Pendaftaran: ${beasiswa.periode}',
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
    );
  }

  // Banner bawah: gambar beasiswa full-width, teks langsung di atas gambar
  // tanpa latar (sama seperti banner carousel di dashboard). Teks di kiri
  // atas, di atas langit gambar, karena bagian bawah gambar ramai (siswa,
  // sertifikat, pita terang) sehingga teks putih lebih terbaca di atas.
  Widget _bannerCard() {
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
              'assets/images/beasiswa_building.png',
              fit: BoxFit.cover,
            ),
            Positioned(
              left: 16,
              right: 16,
              top: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Raih Masa Depanmu dengan Beasiswa Terbaik!',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: textShadow,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Wujudkan impian kuliahmu bersama NEXTSTEP',
                    style: TextStyle(
                      fontSize: 12,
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
    final beasiswaTampil = _beasiswaTampil;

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
                            hintText: 'Cari Beasiswa...',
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

                      // Filter kategori
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final kategori in _filterKategori) ...[
                              _filterChip(kategori),
                              const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Daftar beasiswa atau empty state
                      if (beasiswaTampil.isEmpty)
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
                            'Tidak ada beasiswa yang cocok dengan pencarianmu.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        )
                      else
                        ...beasiswaTampil.map(
                          (beasiswa) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _beasiswaCard(beasiswa),
                          ),
                        ),

                      const SizedBox(height: 8),

                      // Banner ajakan di bawah daftar
                      _bannerCard(),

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
