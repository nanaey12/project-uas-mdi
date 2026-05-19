import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive_layout.dart';
import '../../data/kuliner_data.dart';
import '../home/detail_kuliner_screen.dart';

class FavoriteScreen extends StatelessWidget {
  final List<KulinerModel> allKuliner;
  const FavoriteScreen({super.key, required this.allKuliner});

  List<KulinerModel> get _favs =>
      allKuliner.where((k) => k.isFavorite).toList();

  @override
  Widget build(BuildContext context) {
    final pad = Resp.hPadding(context);
    final cols = Resp.gridColumns(context);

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
                  Expanded(
                    child: Text('Favorit Saya',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary)),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: _favs.isEmpty
                  ? _buildEmpty()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(pad, 16, pad, 12),
                          child: Text(
                            'Menampilkan semua hidangan yang Anda simpan untuk nanti.',
                            style: AppTextStyles.body(
                                color: AppColors.textSecondary),
                          ),
                        ),
                        Expanded(
                          child: GridView.builder(
                            padding: EdgeInsets.fromLTRB(pad, 0, pad, 20),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: cols,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio:
                                  cols >= 4 ? 0.75 : 0.80,
                            ),
                            itemCount: _favs.length,
                            itemBuilder: (_, i) =>
                                _FavCard(kuliner: _favs[i]),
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

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.favorite_border_rounded,
              size: 64,
              color: AppColors.primary.withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          Text('Belum ada favorit',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Tap ikon ❤ di kartu kuliner\nuntuk menyimpan ke favorit',
              textAlign: TextAlign.center,
              style: AppTextStyles.body(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _FavCard extends StatelessWidget {
  final KulinerModel kuliner;
  const _FavCard({required this.kuliner});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => DetailKulinerPage(kuliner: kuliner)),
      ),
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
              child: Stack(
                children: [
                  SizedBox.expand(
                    child: Image.asset(kuliner.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                              color: AppColors.primaryLight,
                              child: Center(
                                child: Icon(Icons.restaurant_rounded,
                                    size: 28,
                                    color: AppColors.primary
                                        .withValues(alpha: 0.3)),
                              ),
                            )),
                  ),
                  // Rating badge
                  Positioned(
                    top: 8, right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 4)
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded,
                              size: 11, color: Color(0xFFFFC107)),
                          const SizedBox(width: 2),
                          Text('4.${(kuliner.id % 5) + 5}',
                              style: GoogleFonts.beVietnamPro(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 48,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('KHAS CIANJUR',
                        style: GoogleFonts.beVietnamPro(
                            fontSize: 8,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            letterSpacing: 0.6)),
                    const SizedBox(height: 3),
                    Expanded(
                      child: Text(kuliner.nama,
                          style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              height: 1.25),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(Icons.favorite_rounded,
                          size: 18, color: AppColors.primary),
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