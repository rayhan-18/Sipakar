import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sipakar/widgets/page_transition.dart';
import 'package:sipakar/screens/input_data_screen.dart';
import 'package:sipakar/screens/scholarship_screen.dart';
import 'package:sipakar/screens/campus_screen.dart';

// Carousel banner di dashboard: 3 slide, geser otomatis tiap 5 detik,
// slide berikutnya sedikit mengintip dari tepi kanan.
class BannerCarousel extends StatefulWidget {
  const BannerCarousel({super.key});

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  static const int _slideCount = 3;
  static const Color _primary = Color(0xFF3157C8);

  final PageController _pageController = PageController(viewportFraction: 0.85);
  Timer? _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Geser otomatis ke slide berikutnya tiap 5 detik,
    // membungkus ke slide 0 setelah slide terakhir.
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      final nextIndex = (_currentIndex + 1) % _slideCount;
      _pageController.animateToPage(
        nextIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 300,
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            children: [
              _buildSlide(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3157C8), Color(0xFF2748A5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                title: 'Temukan Masa Depanmu',
                description:
                    'Kenali potensi dirimu dan raih masa depanmu.',
                buttonLabel: 'MULAI ANALISIS',
                onButtonPressed: () {
                  Navigator.push(
                    context,
                    slideRoute(const InputDataScreen()),
                  );
                },
                // Gambar di kanan, di-clip mengikuti sudut slide.
                rightChild: SizedBox(
                  width: 120,
                  height: 300,
                  child: Image.asset(
                    'assets/images/banner_student.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              _buildSlide(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F766E), Color(0xFF3157C8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                title: 'Raih Beasiswa Impianmu',
                description:
                    'Banyak beasiswa menanti siswa berprestasi.',
                buttonLabel: 'LIHAT BEASISWA',
                onButtonPressed: () {
                  Navigator.push(
                    context,
                    slideRoute(const ScholarshipScreen()),
                  );
                },
                rightChild: Opacity(
                  opacity: 0.9,
                  child: Icon(
                    Icons.workspace_premium,
                    color: Colors.white,
                    size: 110,
                  ),
                ),
              ),
              _buildSlide(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6D28D9), Color(0xFF3157C8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                title: 'Temukan Kampus Terbaik',
                description:
                    'Jelajahi kampus negeri impianmu di seluruh Indonesia.',
                buttonLabel: 'LIHAT KAMPUS',
                onButtonPressed: () {
                  Navigator.push(
                    context,
                    slideRoute(const CampusScreen()),
                  );
                },
                rightChild: Opacity(
                  opacity: 0.9,
                  child: Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 110,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Indikator titik di bawah carousel.
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_slideCount, (index) {
            final isActive = index == _currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isActive ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive ? _primary : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }

  // Satu slide banner: gradient, lingkaran dekoratif, teks di kiri,
  // gambar/ikon besar di kanan.
  Widget _buildSlide({
    required Gradient gradient,
    required String title,
    required String description,
    required String buttonLabel,
    required VoidCallback onButtonPressed,
    required Widget rightChild,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(gradient: gradient),
          child: Stack(
            children: [
              // Lingkaran putih transparan dekoratif di sudut.
              Positioned(
                top: -50,
                right: -50,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                bottom: -70,
                left: -40,
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Row(
                children: [
                  // Kolom teks di kiri.
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            title,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            description,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: onButtonPressed,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: _primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              buttonLabel,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Gambar/ikon besar di kanan.
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: rightChild,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
