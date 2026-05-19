import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive_layout.dart';
import '../../data/quiz_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<SoalModel> _soal;
  int _currentIndex = 0;
  String? _selectedJawaban;
  bool _sudahJawab = false;
  int _skorBenar = 0;
  final Map<int, String> _jawabanUser = {}; // id soal -> jawaban user

  @override
  void initState() {
    super.initState();
    // Acak soal
    _soal = List.from(daftarSoal)..shuffle(Random());
  }

  SoalModel get _soalSaatIni => _soal[_currentIndex];

  void _pilihJawaban(String huruf) {
    if (_sudahJawab) return;
    setState(() {
      _selectedJawaban = huruf;
      _sudahJawab = true;
      _jawabanUser[_soalSaatIni.id] = huruf;
      if (huruf == _soalSaatIni.jawabanBenar) _skorBenar++;
    });
  }

  void _lanjutkan() {
    if (_currentIndex < _soal.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedJawaban = null;
        _sudahJawab = false;
      });
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => HasilKuisScreen(
            soal: _soal,
            jawabanUser: _jawabanUser,
            skorBenar: _skorBenar,
          ),
        ),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final pad = Resp.hPadding(context);
    final soal = _soalSaatIni;
    final progress = (_currentIndex + 1) / _soal.length;

    return Scaffold(
      backgroundColor: AppColors.neutral,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: EdgeInsets.fromLTRB(pad - 8, 8, pad, 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: AppColors.primary, size: 22),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: Text(
                      'Kuis Kuliner',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Text(
                    'Pertanyaan ${_currentIndex + 1} dari ${_soal.length}',
                    style: GoogleFonts.beVietnamPro(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),

            // Progress bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: pad),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: const Color(0xFFEEEEEE),
                  valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                  minHeight: 5,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Konten soal (scrollable)
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: pad),
                child: Column(
                  children: [
                    // Card soal
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.hardEdge,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Gambar soal
                          if (soal.imagePath != null)
                            Stack(
                              children: [
                                AspectRatio(
                                  aspectRatio: 16 / 9,
                                  child: Image.asset(
                                    soal.imagePath!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      color: AppColors.primaryLight,
                                      child: Center(
                                        child: Icon(Icons.restaurant_rounded,
                                            size: 48,
                                            color: AppColors.primary
                                                .withValues(alpha: 0.3)),
                                      ),
                                    ),
                                  ),
                                ),
                                // Badge kategori
                                Positioned(
                                  top: 12,
                                  left: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.black.withValues(alpha: 0.6),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      soal.kategori == 'Bahan'
                                          ? 'BAHAN MASAKAN'
                                          : 'WARISAN BUDAYA',
                                      style: GoogleFonts.beVietnamPro(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                          // Teks pertanyaan
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Text(
                              soal.pertanyaan,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.black,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Pilihan jawaban
                    ...soal.pilihan.map((p) => _buildPilihan(p, soal)),

                    // Penjelasan setelah jawab
                    if (_sudahJawab) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: _selectedJawaban == soal.jawabanBenar
                              ? const Color(0xFFE8F5E9)
                              : const Color(0xFFFFF3E0),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _selectedJawaban == soal.jawabanBenar
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFFFF9800),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              _selectedJawaban == soal.jawabanBenar
                                  ? Icons.check_circle_rounded
                                  : Icons.info_rounded,
                              color: _selectedJawaban == soal.jawabanBenar
                                  ? const Color(0xFF4CAF50)
                                  : const Color(0xFFFF9800),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                soal.penjelasan,
                                style: GoogleFonts.beVietnamPro(
                                  fontSize: 13,
                                  color: AppColors.black,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Tombol lanjutkan
            if (_sudahJawab)
              Padding(
                padding: EdgeInsets.fromLTRB(pad, 8, pad, 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _lanjutkan,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      _currentIndex < _soal.length - 1
                          ? 'Lanjutkan'
                          : 'Lihat Hasil',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPilihan(PilihanModel p, SoalModel soal) {
    final isSelected = _selectedJawaban == p.huruf;
    final isBenar = p.huruf == soal.jawabanBenar;

    Color bgColor = Colors.white;
    Color borderColor = const Color(0xFFEEEEEE);
    Color textColor = AppColors.black;
    Color hurufBg = const Color(0xFFF0F0F0);
    Color hurufColor = AppColors.textSecondary;
    Widget? trailing;

    if (_sudahJawab) {
      if (isBenar) {
        bgColor = AppColors.primaryLight;
        borderColor = AppColors.primary;
        hurufBg = AppColors.primary;
        hurufColor = Colors.white;
        textColor = AppColors.primary;
        trailing = const Icon(Icons.check_circle_rounded,
            color: AppColors.primary, size: 20);
      } else if (isSelected && !isBenar) {
        bgColor = const Color(0xFFFFEBEE);
        borderColor = Colors.red;
        hurufBg = Colors.red;
        hurufColor = Colors.white;
        textColor = Colors.red;
        trailing =
            const Icon(Icons.cancel_rounded, color: Colors.red, size: 20);
      }
    } else if (isSelected) {
      bgColor = AppColors.primaryLight;
      borderColor = AppColors.primary;
      hurufBg = AppColors.primary;
      hurufColor = Colors.white;
      textColor = AppColors.primary;
    }

    return GestureDetector(
      onTap: () => _pilihJawaban(p.huruf),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: hurufBg,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  p.huruf,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: hurufColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                p.teks,
                style: GoogleFonts.beVietnamPro(
                  fontSize: 14,
                  fontWeight: isSelected || (isBenar && _sudahJawab)
                      ? FontWeight.w600
                      : FontWeight.w400,
                  color: textColor,
                ),
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              trailing,
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────
// Hasil Kuis Screen
// ─────────────────────────────────────────────────────
class HasilKuisScreen extends StatelessWidget {
  final List<SoalModel> soal;
  final Map<int, String> jawabanUser;
  final int skorBenar;

  const HasilKuisScreen({
    super.key,
    required this.soal,
    required this.jawabanUser,
    required this.skorBenar,
  });

  int get _totalSoal => soal.length;
  int get _skor => (skorBenar / _totalSoal * 100).round();

  String get _predikat {
    if (_skor >= 90) return 'Luar Biasa! 🏆';
    if (_skor >= 70) return 'Bagus Sekali! 🎉';
    if (_skor >= 50) return 'Cukup Baik! 👍';
    return 'Ayo Belajar Lagi! 📚';
  }

  // Hitung skor per kategori
  Map<String, Map<String, int>> get _skorPerKategori {
    final Map<String, Map<String, int>> result = {};
    for (final s in soal) {
      result.putIfAbsent(s.kategori, () => {'benar': 0, 'total': 0});
      result[s.kategori]!['total'] = result[s.kategori]!['total']! + 1;
      if (jawabanUser[s.id] == s.jawabanBenar) {
        result[s.kategori]!['benar'] = result[s.kategori]!['benar']! + 1;
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final pad = Resp.hPadding(context);
    final kategoriStats = _skorPerKategori;

    return Scaffold(
      backgroundColor: AppColors.neutral,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: EdgeInsets.fromLTRB(pad - 8, 8, pad, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: AppColors.primary, size: 22),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Text(
                    'Hasil Kuis',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: pad),
                child: Column(
                  children: [
                    const SizedBox(height: 24),

                    // Badge trophy
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.workspace_premium_rounded,
                            size: 52,
                            color: AppColors.primaryDark,
                          ),
                        ),
                        Positioned(
                          top: -6,
                          right: -6,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.star_rounded,
                                size: 16, color: Colors.white),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Label predikat
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _predikat,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Skor Kamu: $_skor/100',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Kamu menjawab $skorBenar dari $_totalSoal pertanyaan dengan benar.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body(color: AppColors.textSecondary),
                    ),

                    const SizedBox(height: 24),

                    // Skor per kategori
                    Row(
                      children: kategoriStats.entries.map((e) {
                        final persen =
                            ((e.value['benar']! / e.value['total']!) * 100)
                                .round();
                        return Expanded(
                          child: Container(
                            margin: EdgeInsets.only(
                              right: e.key == kategoriStats.keys.first ? 8 : 0,
                              left: e.key == kategoriStats.keys.last ? 8 : 0,
                            ),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  e.key == 'Bahan'
                                      ? Icons.restaurant_rounded
                                      : Icons.history_edu_rounded,
                                  color: AppColors.primary,
                                  size: 22,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Kategori: ${e.key}',
                                  style: GoogleFonts.beVietnamPro(
                                    fontSize: 13,
                                    color: AppColors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$persen%',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: persen / 100,
                                    backgroundColor: AppColors.primaryLight,
                                    valueColor: const AlwaysStoppedAnimation(
                                        AppColors.primary),
                                    minHeight: 4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 24),

                    // Tombol aksi
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryDark,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        icon: const Icon(Icons.explore_rounded,
                            color: Colors.white, size: 20),
                        label: Text(
                          'Lihat Rekomendasi Kuliner',
                          style: GoogleFonts.beVietnamPro(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                                builder: (_) => const QuizScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryLight,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.refresh_rounded,
                            color: AppColors.primary, size: 20),
                        label: Text(
                          'Main Lagi',
                          style: GoogleFonts.beVietnamPro(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
