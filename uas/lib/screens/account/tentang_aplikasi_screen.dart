import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive_layout.dart';

class TentangAplikasiScreen extends StatelessWidget {
  const TentangAplikasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = Resp.hPadding(context);

    return Scaffold(
      backgroundColor: AppColors.neutral,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: EdgeInsets.fromLTRB(pad - 8, 8, pad - 8, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: AppColors.primary, size: 22),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Text(
                    'Tentang Aplikasi',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 32),

                    // Logo NGEUNAH
                    const Text(
                      'NGEUNAH',
                      style: TextStyle(
                        fontFamily: 'Adelia',
                        fontSize: 42,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Card konten
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: pad),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Warisan Rasa Cianjur',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.black,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'NGEUNAH hadir sebagai jembatan digital untuk melestarikan dan memperkenalkan kekayaan kuliner khas Cianjur. Kami percaya bahwa setiap rasa memiliki cerita, dan setiap hidangan adalah warisan budaya yang patut dijaga.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.beVietnamPro(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                                height: 1.7,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Misi kami adalah mempermudah Anda menjelajahi cita rasa otentik Bumi Parahyangan, langsung dari genggaman tangan. Nikmati kemudahan menemukan hidangan tradisional terbaik yang dirawat dengan cinta oleh masyarakat lokal.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.beVietnamPro(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                                height: 1.7,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Footer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Made with ',
                          style: GoogleFonts.beVietnamPro(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const Icon(Icons.favorite_rounded,
                            size: 14, color: AppColors.primary),
                        Text(
                          ' in Cianjur',
                          style: GoogleFonts.beVietnamPro(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '© 2026 NGEUNAH. Hak Cipta Dilindungi.',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 12,
                        color: const Color(0xFFBBBBBB),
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