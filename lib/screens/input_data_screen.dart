import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/student_input.dart';
import '../widgets/centered_content.dart';
import '../widgets/page_transition.dart';
import 'dashboard_screen.dart';
import 'result_screen.dart';

class _RupiahTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) {
      return const TextEditingValue(text: '');
    }

    final formatted = _formatRibuan(digits);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String _formatRibuan(String digits) {
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}

class InputDataScreen extends StatefulWidget {
  const InputDataScreen({super.key});

  @override
  State<InputDataScreen> createState() => _InputDataScreenState();
}

class _InputDataScreenState extends State<InputDataScreen> {
  final namaController = TextEditingController();
  final kelasController = TextEditingController();
  final sekolahController = TextEditingController();
  final nilaiController = TextEditingController();
  final pendapatanController = TextEditingController();
  final tanggunganController = TextEditingController();
  final jurusanController = TextEditingController();
  final domisiliController = TextEditingController();
  final biayaController = TextEditingController();

  final List<int?> jawabanMinat = List<int?>.filled(15, null);
  String pilihanJadwal = 'reguler';
  bool bersediaKsk = false;

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);

  static const List<String> _legendaSkala = [
    '1 Sangat Tidak Setuju',
    '2 Tidak Setuju',
    '3 Netral',
    '4 Setuju',
    '5 Sangat Setuju',
  ];

  double? _parseRupiah(String text) {
    final bersih = text.replaceAll('.', '').replaceAll(',', '').replaceAll(' ', '').trim();
    if (bersih.isEmpty) return null;
    return double.tryParse(bersih);
  }

  double _parseSkor(String text) {
    return double.tryParse(text.replaceAll(',', '.').trim()) ?? -1;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  int get _jumlahTerjawab {
    return jawabanMinat.where((jawaban) => jawaban != null).length;
  }

  double? get _rataRataMinat {
    final terjawab = jawabanMinat.whereType<int>().toList();
    if (terjawab.isEmpty) return null;
    return terjawab.reduce((a, b) => a + b) / terjawab.length;
  }

  String get _teksRataRataMinat {
    final rataRata = _rataRataMinat;
    if (rataRata == null) {
      return 'Rata-rata skor minat: - (0/15 terjawab)';
    }
    final teks = rataRata.toStringAsFixed(2).replaceAll('.', ',');
    return 'Rata-rata skor minat: $teks ($_jumlahTerjawab/15 terjawab)';
  }

  void _lihatHasil() {
    final nama = namaController.text.trim();
    final kelas = kelasController.text.trim();
    final sekolah = sekolahController.text.trim();
    final nilaiRaport = _parseSkor(nilaiController.text);
    final pendapatanGabungan = _parseRupiah(pendapatanController.text);
    final tanggungan = int.tryParse(tanggunganController.text.trim());
    final jurusan = jurusanController.text.trim();
    final domisili = domisiliController.text.trim();
    final biaya = _parseRupiah(biayaController.text);

    if (nama.isEmpty) {
      _showError('Nama lengkap harus diisi!');
      return;
    }

    if (kelas.isEmpty) {
      _showError('Kelas harus diisi!');
      return;
    }

    if (sekolah.isEmpty) {
      _showError('Sekolah harus diisi!');
      return;
    }

    if (_jumlahTerjawab < 15) {
      _showError('Semua pernyataan kuesioner minat harus dijawab!');
      return;
    }

    if (nilaiRaport < 0 || nilaiRaport > 100) {
      _showError('Nilai raport harus diisi dengan angka 0 sampai 100!');
      return;
    }

    if (pendapatanGabungan == null || pendapatanGabungan <= 0) {
      _showError('Pendapatan gabungan orang tua harus diisi dengan angka lebih dari 0!');
      return;
    }

    if (tanggungan == null || tanggungan < 1 || tanggungan > 7) {
      _showError('Jumlah tanggungan harus diisi dengan angka 1 sampai 7!');
      return;
    }

    if (jurusan.isEmpty) {
      _showError('Jurusan/program studi yang diminati harus diisi!');
      return;
    }

    if (domisili.isEmpty) {
      _showError('Domisili harus diisi!');
      return;
    }

    if (biaya == null || biaya <= 0) {
      _showError('Kemampuan biaya per semester harus diisi dengan angka lebih dari 0!');
      return;
    }

    final input = StudentInput(
      nama: nama,
      kelas: kelas,
      sekolah: sekolah,
      jawabanMinat: jawabanMinat.whereType<int>().toList(),
      nilaiRaport: nilaiRaport,
      pendapatanGabungan: pendapatanGabungan,
      jumlahTanggungan: tanggungan,
      jurusanDiminati: jurusan,
      domisili: domisili,
      kemampuanBiaya: biaya,
      pilihanJadwal: pilihanJadwal,
      bersediaKsk: bersediaKsk,
    );

    Navigator.push(
      context,
      slideRoute(ResultScreen(input: input)),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    kelasController.dispose();
    sekolahController.dispose();
    nilaiController.dispose();
    pendapatanController.dispose();
    tanggunganController.dispose();
    jurusanController.dispose();
    domisiliController.dispose();
    biayaController.dispose();
    super.dispose();
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
    );
  }

  Widget _textField(
    TextEditingController controller, {
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    IconData? icon,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon == null ? null : Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryColor, width: 1.5),
        ),
      ),
    );
  }

  Widget _sectionCard({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.08),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pilihanChip({
    required String label,
    required bool selected,
    required VoidCallback onSelected,
  }) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: selected ? Colors.white : primaryColor,
        ),
      ),
      selected: selected,
      selectedColor: primaryColor,
      backgroundColor: Colors.white,
      side: BorderSide(color: primaryColor),
      onSelected: (_) => onSelected(),
    );
  }

  Widget _pernyataanMinat(int nomor, String pernyataan) {
    final index = nomor - 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$nomor',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  pernyataan,
                  style: const TextStyle(fontSize: 14, height: 1.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: List.generate(5, (i) {
              final nilai = i + 1;
              return _pilihanChip(
                label: '$nilai',
                selected: jawabanMinat[index] == nilai,
                onSelected: () {
                  setState(() {
                    jawabanMinat[index] = nilai;
                  });
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _kelompokKuesioner(String judul, List<String> pernyataan, int mulai) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(pernyataan.length, (i) {
          return _pernyataanMinat(mulai + i, pernyataan[i]);
        }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        title: const Text('Input Data Siswa'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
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

      body: SafeArea(
        child: CenteredContent(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // A. Data Siswa
                _sectionCard(
                  icon: Icons.person_outline,
                  title: 'A. Data Siswa',
                  children: [
                    _label('Nama Lengkap'),
                    const SizedBox(height: 8),
                    _textField(
                      namaController,
                      hint: 'Masukkan nama lengkap',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 14),
                    _label('Kelas'),
                    const SizedBox(height: 8),
                    _textField(
                      kelasController,
                      hint: 'Contoh: XII RPL 1',
                      icon: Icons.class_outlined,
                    ),
                    const SizedBox(height: 14),
                    _label('Sekolah'),
                    const SizedBox(height: 8),
                    _textField(
                      sekolahController,
                      hint: 'Masukkan nama sekolah',
                      icon: Icons.school_outlined,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // B. Kuesioner Minat
                _sectionCard(
                  icon: Icons.psychology_outlined,
                  title: 'B. Kuesioner Minat',
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: _legendaSkala
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 2),
                                child: Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _teksRataRataMinat,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _kelompokKuesioner(
                      'A. Keinginan untuk berprestasi',
                      const [
                        'Saya berusaha meraih prestasi belajar yang tinggi agar lebih mudah diterima di perguruan tinggi.',
                        'Saya mempunyai target belajar sampai ke perguruan tinggi karena hal itu merupakan prestasi tersendiri.',
                        'Saya belajar lebih giat, termasuk mengikuti bimbingan/les persiapan seleksi masuk perguruan tinggi.',
                        'Saya mengembangkan kemampuan non-akademik untuk menunjang prestasi saya.',
                      ],
                      1,
                    ),
                    const SizedBox(height: 8),
                    _kelompokKuesioner(
                      'B. Keinginan untuk mencapai cita-cita',
                      const [
                        'Saya yakin melanjutkan pendidikan ke perguruan tinggi akan memudahkan saya mencapai cita-cita.',
                        'Saya memilih jurusan di perguruan tinggi yang sesuai dengan cita-cita saya.',
                        'Saya mempersiapkan diri untuk mengikuti seleksi masuk perguruan tinggi.',
                        'Saya mengikuti berbagai try out seleksi masuk perguruan tinggi.',
                      ],
                      5,
                    ),
                    const SizedBox(height: 8),
                    _kelompokKuesioner(
                      'C. Adanya perasaan senang',
                      const [
                        'Saya merasa senang bila diterima di perguruan tinggi pada jurusan yang saya inginkan.',
                        'Saya senang mengikuti kegiatan sosialisasi dari perguruan tinggi.',
                        'Saya senang berdiskusi tentang perguruan tinggi dengan orang tua dan teman-teman.',
                      ],
                      9,
                    ),
                    const SizedBox(height: 8),
                    _kelompokKuesioner(
                      'D. Ketertarikan terhadap informasi perguruan tinggi',
                      const [
                        'Saya tertarik mencari informasi tentang tata cara masuk perguruan tinggi.',
                        'Saya tertarik mencari informasi tentang peluang masuk jurusan yang saya inginkan di perguruan tinggi.',
                        'Saya mengikuti perkembangan informasi tentang pendidikan di perguruan tinggi.',
                        'Saya mengikuti expo perguruan tinggi untuk mengetahui karakteristik perguruan tinggi.',
                      ],
                      12,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // C. Data Penilaian
                _sectionCard(
                  icon: Icons.assignment_outlined,
                  title: 'C. Data Penilaian',
                  children: [
                    _label('Nilai Raport'),
                    const SizedBox(height: 8),
                    _textField(
                      nilaiController,
                      hint: 'Contoh: 85',
                      keyboardType: TextInputType.number,
                      icon: Icons.grade_outlined,
                    ),
                    const SizedBox(height: 14),
                    _label('Pendapatan Gabungan Orang Tua (Rp/bulan)'),
                    const SizedBox(height: 8),
                    _textField(
                      pendapatanController,
                      hint: 'Contoh: 3.500.000',
                      keyboardType: TextInputType.number,
                      icon: Icons.money_outlined,
                      inputFormatters: [_RupiahTextInputFormatter()],
                    ),
                    const SizedBox(height: 14),
                    _label('Jumlah Tanggungan'),
                    const SizedBox(height: 8),
                    _textField(
                      tanggunganController,
                      hint: 'Contoh: 5',
                      keyboardType: TextInputType.number,
                      icon: Icons.group_outlined,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Jumlah anak yang masih menjadi tanggungan orang tua (termasuk kamu).',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // D. Data Pendukung
                _sectionCard(
                  icon: Icons.info_outline,
                  title: 'D. Data Pendukung',
                  children: [
                    _label('Jurusan/Program Studi Diminati'),
                    const SizedBox(height: 8),
                    _textField(
                      jurusanController,
                      hint: 'Contoh: Sistem Informasi',
                      icon: Icons.school_outlined,
                    ),
                    const SizedBox(height: 14),
                    _label('Domisili'),
                    const SizedBox(height: 8),
                    _textField(
                      domisiliController,
                      hint: 'Contoh: Tangerang',
                      icon: Icons.location_on_outlined,
                    ),
                    const SizedBox(height: 14),
                    _label('Kemampuan Biaya per Semester (Rp)'),
                    const SizedBox(height: 8),
                    _textField(
                      biayaController,
                      hint: 'Contoh: 5.000.000',
                      keyboardType: TextInputType.number,
                      icon: Icons.money_outlined,
                      inputFormatters: [_RupiahTextInputFormatter()],
                    ),
                    const SizedBox(height: 14),
                    _label('Pilihan Kuliah'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _pilihanChip(
                          label: 'Reguler',
                          selected: pilihanJadwal == 'reguler',
                          onSelected: () {
                            setState(() {
                              pilihanJadwal = 'reguler';
                            });
                          },
                        ),
                        _pilihanChip(
                          label: 'Fleksibel',
                          selected: pilihanJadwal == 'fleksibel',
                          onSelected: () {
                            setState(() {
                              pilihanJadwal = 'fleksibel';
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _label('Kesediaan Kuliah Sambil Kerja'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _pilihanChip(
                          label: 'Ya',
                          selected: bersediaKsk == true,
                          onSelected: () {
                            setState(() {
                              bersediaKsk = true;
                            });
                          },
                        ),
                        _pilihanChip(
                          label: 'Tidak',
                          selected: bersediaKsk == false,
                          onSelected: () {
                            setState(() {
                              bersediaKsk = false;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Tombol lihat hasil
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _lihatHasil,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'LIHAT HASIL ANALISIS',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
