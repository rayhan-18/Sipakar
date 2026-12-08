import 'package:flutter/material.dart';
import '../models/student_input.dart';
import 'result_screen.dart';

class InputDataScreen extends StatefulWidget {
  const InputDataScreen({super.key});

  @override
  State<InputDataScreen> createState() => _InputDataScreenState();
}

class _InputDataScreenState extends State<InputDataScreen> {
  final namaController = TextEditingController();
  final ayahController = TextEditingController();
  final ibuController = TextEditingController();
  final nilaiController = TextEditingController();
  final tanggunganController = TextEditingController();

  double minat = 50;
  double kesediaanLuarKota = 50;

  final Color primaryColor = const Color(0xFF3157C8);
  final Color backgroundColor = const Color(0xFFF5F6FF);

  double? _parseRupiah(String text) {
    final bersih = text.replaceAll('.', '').replaceAll(',', '').replaceAll(' ', '').trim();
    if (bersih.isEmpty) return null;
    return double.tryParse(bersih);
  }

  double _parseSkor(String text) {
    return double.tryParse(text.replaceAll(',', '.').trim()) ?? -1;
  }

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

  String _labelSkor(double value) {
    if (value < 40) return 'Rendah';
    if (value < 70) return 'Sedang';
    return 'Tinggi';
  }

  double get _totalPenghasilan {
    return (_parseRupiah(ayahController.text) ?? 0) +
        (_parseRupiah(ibuController.text) ?? 0);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Tombol lihat hasil
  void _lihatHasil() {
    final nama = namaController.text.trim();
    final penghasilanAyah = _parseRupiah(ayahController.text);
    final penghasilanIbu = _parseRupiah(ibuController.text);
    final nilaiRaport = _parseSkor(nilaiController.text);
    final tanggungan = int.tryParse(tanggunganController.text.trim());

    if (nama.isEmpty) {
      _showError('Nama siswa harus diisi!');
      return;
    }

    if (ayahController.text.trim().isEmpty ||
        ibuController.text.trim().isEmpty) {
      _showError('Penghasilan ayah dan ibu harus diisi!');
      return;
    }

    if (penghasilanAyah == null ||
        penghasilanIbu == null ||
        penghasilanAyah < 0 ||
        penghasilanIbu < 0) {
      _showError('Penghasilan harus berupa angka yang valid!');
      return;
    }

    if (nilaiRaport < 0 || nilaiRaport > 100) {
      _showError('Nilai raport harus diisi dengan angka 0 sampai 100!');
      return;
    }

    if (tanggungan == null || tanggungan < 1) {
      _showError('Jumlah tanggungan harus diisi dengan angka minimal 1!');
      return;
    }

    final input = StudentInput(
      nama: nama,
      penghasilanAyah: penghasilanAyah,
      penghasilanIbu: penghasilanIbu,
      nilaiRaport: nilaiRaport,
      jumlahTanggungan: tanggungan,
      minat: minat,
      kesediaanLuarKota: kesediaanLuarKota,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(input: input),
      ),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    ayahController.dispose();
    ibuController.dispose();
    nilaiController.dispose();
    tanggunganController.dispose();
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
    void Function(String)? onChanged,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon == null ? null : Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul halaman
              const Text(
                'Lengkapi Data Dirimu',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                'Isi lima variabel penilaian dengan jujur agar rekomendasi yang diberikan sesuai dengan kondisimu.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 20),

              // Data siswa
              _sectionCard(
                children: [
                  _sectionTitle('Data Siswa'),
                  const SizedBox(height: 14),
                  _label('Nama Lengkap'),
                  const SizedBox(height: 8),
                  _textField(
                    namaController,
                    hint: 'Masukkan nama lengkap',
                    icon: Icons.person_outline,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Penghasilan orang tua
              _sectionCard(
                children: [
                  _sectionTitle('Penghasilan Orang Tua'),
                  const SizedBox(height: 14),
                  _label('Penghasilan Ayah (Rp per bulan)'),
                  const SizedBox(height: 8),
                  _textField(
                    ayahController,
                    hint: 'Contoh: 2500000',
                    keyboardType: TextInputType.number,
                    icon: Icons.money_outlined,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 14),
                  _label('Penghasilan Ibu (Rp per bulan)'),
                  const SizedBox(height: 8),
                  _textField(
                    ibuController,
                    hint: 'Contoh: 1000000 (isi 0 jika tidak ada)',
                    keyboardType: TextInputType.number,
                    icon: Icons.money_outlined,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Total penghasilan orang tua: ${_formatRupiah(_totalPenghasilan)}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Nilai raport
              _sectionCard(
                children: [
                  _sectionTitle('Nilai Raport'),
                  const SizedBox(height: 14),
                  _label('Rata-rata Nilai Raport (0 - 100)'),
                  const SizedBox(height: 8),
                  _textField(
                    nilaiController,
                    hint: 'Contoh: 75',
                    keyboardType: TextInputType.number,
                    icon: Icons.grade_outlined,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Jumlah tanggungan
              _sectionCard(
                children: [
                  _sectionTitle('Jumlah Tanggungan'),
                  const SizedBox(height: 14),
                  _label('Jumlah Tanggungan Keluarga'),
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

              // Minat melanjutkan pendidikan
              _sectionCard(
                children: [
                  _sectionTitle('Minat Melanjutkan Pendidikan'),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _labelSkor(minat),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                      Text(
                        '${minat.round()} / 100',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: minat,
                    min: 0,
                    max: 100,
                    divisions: 100,
                    activeColor: primaryColor,
                    label: '${minat.round()}',
                    onChanged: (value) {
                      setState(() {
                        minat = value;
                      });
                    },
                  ),
                  Text(
                    'Seberapa besar keinginanmu untuk melanjutkan pendidikan ke perguruan tinggi?',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Kesediaan kuliah di luar kota
              _sectionCard(
                children: [
                  _sectionTitle('Kesediaan Kuliah di Luar Kota'),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _labelSkor(kesediaanLuarKota),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                        ),
                      ),
                      Text(
                        '${kesediaanLuarKota.round()} / 100',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: kesediaanLuarKota,
                    min: 0,
                    max: 100,
                    divisions: 100,
                    activeColor: primaryColor,
                    label: '${kesediaanLuarKota.round()}',
                    onChanged: (value) {
                      setState(() {
                        kesediaanLuarKota = value;
                      });
                    },
                  ),
                  Text(
                    'Seberapa siap kamu kuliah di luar kota, termasuk kesiapan biaya hidup dan tinggal di perantauan?',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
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
    );
  }
}
