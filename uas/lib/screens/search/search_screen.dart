import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive_layout.dart';
import '../../data/kuliner_data.dart';
import '../home/detail_kuliner_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _ctrl = TextEditingController();
  final FocusNode _focus = FocusNode();

  List<String> _recents = ['Geco', 'Tauco', 'Bubur Ayam'];
  final List<String> _popular = [
    'Makanan Utama', 'Camilan', 'Oleh-oleh', 'Tauco',
  ];

  String _query = '';
  List<KulinerModel> _results = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
    _ctrl.addListener(() {
      final q = _ctrl.text.trim();
      setState(() {
        _query = q;
        _results = q.isEmpty
            ? []
            : daftarKuliner
                .where((k) =>
                    k.nama.toLowerCase().contains(q.toLowerCase()) ||
                    k.kategori.toLowerCase().contains(q.toLowerCase()))
                .toList();
      });
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _submit(String v) {
    if (v.trim().isEmpty) return;
    setState(() {
      _recents
        ..remove(v.trim())
        ..insert(0, v.trim());
      if (_recents.length > 5) _recents = _recents.sublist(0, 5);
    });
  }

  void _pick(String v) {
    _ctrl.text = v;
    _ctrl.selection = TextSelection.fromPosition(
        TextPosition(offset: v.length));
  }

  @override
  Widget build(BuildContext context) {
    final pad = Resp.hPadding(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildBar(pad),
            Expanded(
              child: _query.isNotEmpty ? _buildResults(pad) : _buildIdle(pad),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBar(double pad) {
    return Padding(
      padding: EdgeInsets.fromLTRB(pad - 4, 12, pad, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(Icons.arrow_back_rounded,
                  color: AppColors.primary, size: 22),
            ),
          ),
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.neutral,
                borderRadius: BorderRadius.circular(22),
              ),
              child: TextField(
                controller: _ctrl,
                focusNode: _focus,
                onSubmitted: _submit,
                style: GoogleFonts.beVietnamPro(fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Cari kuliner Cianjur...',
                  hintStyle: GoogleFonts.beVietnamPro(
                      fontSize: 14, color: const Color(0xFFAAAAAA)),
                  prefixIcon: const Icon(Icons.search_rounded,
                      color: Color(0xFFAAAAAA), size: 20),
                  suffixIcon: _query.isNotEmpty
                      ? GestureDetector(
                          onTap: () => _ctrl.clear(),
                          child: const Icon(Icons.close_rounded,
                              color: Color(0xFFAAAAAA), size: 18))
                      : null,
                  border: InputBorder.none,
                  filled: false,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdle(double pad) {
    return ListView(
      padding: EdgeInsets.fromLTRB(pad, 8, pad, 20),
      children: [
        if (_recents.isNotEmpty) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Pencarian Terakhir',
                  style: GoogleFonts.plusJakartaSans(
                      fontSize: 14, fontWeight: FontWeight.w700)),
              GestureDetector(
                onTap: () => setState(() => _recents.clear()),
                child: Text('Hapus Semua',
                    style: GoogleFonts.beVietnamPro(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ..._recents.map((item) => GestureDetector(
                onTap: () => _pick(item),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(children: [
                    const Icon(Icons.history_rounded,
                        size: 18, color: AppColors.textSecondary),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text(item,
                            style: GoogleFonts.beVietnamPro(fontSize: 14))),
                    GestureDetector(
                      onTap: () =>
                          setState(() => _recents.remove(item)),
                      child: const Icon(Icons.close_rounded,
                          size: 16, color: AppColors.textSecondary),
                    ),
                  ]),
                ),
              )),
          const SizedBox(height: 20),
        ],
        Text('Kategori Populer',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _popular.asMap().entries.map((e) {
            final first = e.key == 0;
            return GestureDetector(
              onTap: () => _pick(e.value),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: first ? AppColors.primary : AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(e.value,
                    style: GoogleFonts.beVietnamPro(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: first ? Colors.white : AppColors.primary)),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildResults(double pad) {
    if (_results.isEmpty) {
      return Center(
        child: Text('Kuliner "$_query" tidak ditemukan',
            style: AppTextStyles.body(color: AppColors.textSecondary)),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(pad, 8, pad, 20),
      itemCount: _results.length,
      separatorBuilder: (_, __) =>
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
      itemBuilder: (_, i) {
        final k = _results[i];
        return GestureDetector(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => DetailKulinerPage(kuliner: k)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 56, height: 56,
                  child: Image.asset(k.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                            color: AppColors.primaryLight,
                            child: Icon(Icons.restaurant_rounded,
                                size: 24,
                                color: AppColors.primary
                                    .withValues(alpha: 0.4)),
                          )),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(k.nama,
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 14, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(k.kategori,
                        style: GoogleFonts.beVietnamPro(
                            fontSize: 12, color: AppColors.primary)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  size: 14, color: AppColors.textSecondary),
            ]),
          ),
        );
      },
    );
  }
}