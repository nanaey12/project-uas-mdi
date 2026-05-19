import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive_layout.dart';
import '../../data/kuliner_data.dart';
import '../search/search_screen.dart';
import '../favorite/favorite_screen.dart';
import '../home/detail_kuliner_screen.dart';
import '../account/account_screen.dart';
import '../quiz/quiz_screen.dart';
import '../quiz/quiz_intro_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedNavIndex = 0;
  String _selectedKategori = 'Semua';
  final List<KulinerModel> _kuliner = List.from(daftarKuliner);

  List<KulinerModel> get _filtered {
    if (_selectedKategori == 'Semua') return _kuliner;
    return _kuliner.where((k) => k.kategori == _selectedKategori).toList();
  }

  void _toggleFavorite(int id) {
    setState(() {
      final i = _kuliner.indexWhere((k) => k.id == id);
      if (i != -1) _kuliner[i].isFavorite = !_kuliner[i].isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutral,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  _buildFilterChips(),
                  const SizedBox(height: 8),
                  Expanded(child: _buildGrid()),
                ],
              ),
            ),
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  // ── Top bar ──────────────────────────────────────
  Widget _buildTopBar() {
    final pad = Resp.hPadding(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad - 8, vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.menu_rounded,
                color: AppColors.black, size: 24),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AccountScreen(allKuliner: [],)),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.search_rounded,
                color: AppColors.black, size: 24),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ───────────────────────────────────────
  Widget _buildHeader() {
    final pad = Resp.hPadding(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, 4, pad, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Daftar Kuliner',
            style: GoogleFonts.plusJakartaSans(
              fontSize: Resp.isDesktop(context) ? 28 : 22,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Temukan kuliner khas Cianjur pilihanmu',
            style: AppTextStyles.body(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  // ── Filter chips ─────────────────────────────────
  Widget _buildFilterChips() {
    final pad = Resp.hPadding(context);
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: pad),
        itemCount: kategoriList.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final kat = kategoriList[i];
          final selected = kat == _selectedKategori;
          return GestureDetector(
            onTap: () => setState(() => _selectedKategori = kat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected
                      ? AppColors.primary
                      : const Color(0xFFDDDDDD),
                ),
              ),
              child: Text(
                kat,
                style: GoogleFonts.beVietnamPro(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: selected ? Colors.white : AppColors.black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Grid — kolom otomatis sesuai lebar layar ──────
  Widget _buildGrid() {
    final list = _filtered;
    final pad = Resp.hPadding(context);
    final cols = Resp.gridColumns(context);

    if (list.isEmpty) {
      return Center(
        child: Text(
          'Tidak ada kuliner di kategori ini',
          style: AppTextStyles.body(color: AppColors.textSecondary),
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.fromLTRB(pad, 0, pad, 20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: cols >= 4 ? 0.75 : 0.80,
      ),
      itemCount: list.length,
      itemBuilder: (_, i) => _KulinerCard(
        kuliner: list[i],
        onFavoriteTap: () => _toggleFavorite(list[i].id),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => DetailKulinerPage(kuliner: list[i]),
          ),
        ),
      ),
    );
  }

  // ── Bottom nav ───────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      _NavItem(icon: Icons.restaurant_menu_rounded, label: 'Explore'),
      _NavItem(icon: Icons.favorite_border_rounded, label: 'Saved'),
      _NavItem(icon: Icons.quiz_outlined, label: 'Quiz'),
      _NavItem(icon: Icons.person_outline_rounded, label: 'Account'),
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
            final selected = i == _selectedNavIndex;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  if (i == 1) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            FavoriteScreen(allKuliner: _kuliner),
                      ),
                    );
                    return;
                  }
                  if (i == 2) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const QuizIntroScreen(),
                      ),
                    );
                    return;
                  }
                  if (i == 3) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            AccountScreen(allKuliner: _kuliner),
                      ),
                    );
                    return;
                  }
                  setState(() => _selectedNavIndex = i);
                },
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primaryLight
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(items[i].icon,
                          size: 20,
                          color: selected
                              ? AppColors.primary
                              : AppColors.textSecondary),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[i].label,
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 10,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: selected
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

class _NavItem {
  final IconData icon;
  final String label;
  _NavItem({required this.icon, required this.label});
}

// ── Card ─────────────────────────────────────────
class _KulinerCard extends StatelessWidget {
  final KulinerModel kuliner;
  final VoidCallback onFavoriteTap;
  final VoidCallback onTap;

  const _KulinerCard({
    required this.kuliner,
    required this.onFavoriteTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 52,
              child: SizedBox.expand(
                child: Image.asset(
                  kuliner.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.primaryLight,
                    child: Center(
                      child: Icon(Icons.restaurant_rounded,
                          size: 28,
                          color: AppColors.primary.withValues(alpha: 0.3)),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 48,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'KHAS CIANJUR',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Expanded(
                      child: Text(
                        kuliner.nama,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.black,
                          height: 1.25,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: GestureDetector(
                        onTap: onFavoriteTap,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 180),
                          child: Icon(
                            kuliner.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            key: ValueKey(kuliner.isFavorite),
                            size: 18,
                            color: kuliner.isFavorite
                                ? AppColors.primary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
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