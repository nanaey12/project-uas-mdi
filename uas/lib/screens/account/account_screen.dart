// lib/screens/account/account_screen.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive_layout.dart';
import '../favorite/favorite_screen.dart';
import '../auth/login_screen.dart';
import '../../data/kuliner_data.dart';
import 'pengaturan_akun_screen.dart';
import 'tentang_aplikasi_screen.dart';

class AccountScreen extends StatelessWidget {
  final List<KulinerModel> allKuliner;
  final String namaUser;
  final String emailUser;

  const AccountScreen({
    super.key,
    required this.allKuliner,
    this.namaUser = 'Nayla Ramadhani',
    this.emailUser = 'nayla@gmail.com',
  });

  int get _jumlahFavorit => allKuliner.where((k) => k.isFavorite).length;

  @override
  Widget build(BuildContext context) {
    final pad = Resp.hPadding(context);

    return Scaffold(
      backgroundColor: AppColors.neutral,
      body: Column(
        children: [
          // ── Garis merah tipis di paling atas ──
          Container(height: 5, color: AppColors.primary),

          // ── Tombol back (← merah, background putih) ──
          SafeArea(
            bottom: false,
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(pad, 10, pad, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),

          // ── Scrollable content ─────────────────
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildProfileCard(context, pad),
                  const SizedBox(height: 16),
                  _buildStatsCard(context, pad),
                  const SizedBox(height: 16),
                  _buildMenuSection(context, pad),
                  const SizedBox(height: 16),
                  _buildLogoutButton(context, pad),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // ── Bottom Navigation ──────────────────
          _buildBottomNav(context),
        ],
      ),
    );
  }

  // ── Profile card ──────────────────────────────
  Widget _buildProfileCard(BuildContext context, double pad) {
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, 20, pad, 0),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 3),
                  color: const Color(0xFF1A1A2E),
                ),
                child: const ClipOval(
                  child: Icon(Icons.person_rounded,
                      size: 60, color: Colors.white70),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.edit_rounded,
                      size: 13, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            namaUser,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            emailUser,
            style: AppTextStyles.body(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  // ── Stats card ────────────────────────────────
  Widget _buildStatsCard(BuildContext context, double pad) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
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
          children: [
            Text(
              '$_jumlahFavorit',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'FAVORIT',
              style: GoogleFonts.beVietnamPro(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Menu section ──────────────────────────────
  Widget _buildMenuSection(BuildContext context, double pad) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              'AKUN SAYA',
              style: GoogleFonts.beVietnamPro(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
                letterSpacing: 1,
              ),
            ),
          ),
          Container(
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
              children: [
                _MenuItem(
                  icon: Icons.favorite_border_rounded,
                  label: 'Favorit Saya',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          FavoriteScreen(allKuliner: allKuliner),
                    ),
                  ),
                ),
                const _MenuDivider(),
                _MenuItem(
                  icon: Icons.settings_outlined,
                  label: 'Pengaturan Akun',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          PengaturanAkunScreen(namaAwal: namaUser),
                    ),
                  ),
                ),
                const _MenuDivider(),
                _MenuItem(
                  icon: Icons.info_outline_rounded,
                  label: 'Tentang Aplikasi',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const TentangAplikasiScreen(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Logout button ─────────────────────────────
  Widget _buildLogoutButton(BuildContext context, double pad) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad),
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              title: Text('Keluar',
                  style: GoogleFonts.plusJakartaSans(
                      fontWeight: FontWeight.w700)),
              content: Text('Yakin ingin keluar dari akun?',
                  style: GoogleFonts.beVietnamPro()),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Batal',
                      style: GoogleFonts.beVietnamPro(
                          color: AppColors.textSecondary)),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                  child: Text('Keluar',
                      style: GoogleFonts.beVietnamPro(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFEEEEEE)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.logout_rounded,
                  color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Keluar',
                style: GoogleFonts.beVietnamPro(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Bottom Navigation ─────────────────────────
  Widget _buildBottomNav(BuildContext context) {
    final items = [
      {'icon': Icons.restaurant_menu_rounded, 'label': 'Explore'},
      {'icon': Icons.favorite_border_rounded, 'label': 'Saved'},
      {'icon': Icons.quiz_outlined, 'label': 'Quiz'},
      {'icon': Icons.person_rounded, 'label': 'Profile'},
    ];

    return SafeArea(
      top: false,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: List.generate(items.length, (i) {
            final isSelected = i == 3; // Profile tab aktif
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  if (i != 3) Navigator.of(context).pop();
                },
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryLight
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        items[i]['icon'] as IconData,
                        size: 20,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[i]['label'] as String,
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 10,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ── Menu item widget ──────────────────────────────
class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.primary, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.beVietnamPro(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 14, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();
  @override
  Widget build(BuildContext context) {
    return const Divider(
        height: 1, indent: 64, endIndent: 16, color: Color(0xFFF0F0F0));
  }
}