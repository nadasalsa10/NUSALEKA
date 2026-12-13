import 'package:flutter/material.dart';
import 'package:nusaleka/data/legend_data.dart';
import 'package:nusaleka/models/legend.dart';
import 'package:nusaleka/screens/detail_screen.dart';
import 'package:nusaleka/theme/app_theme.dart';
import 'package:nusaleka/widgets/nusaleka_app_bar.dart';
import 'package:nusaleka/widgets/region_chip.dart';
import 'package:nusaleka/widgets/search_result_card.dart';

/// Halaman Cari Cerita: mencari legenda berdasarkan judul, daerah, atau tokoh.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();

  // Kata kunci yang sedang dicari
  String searchQuery = '';

  // Daftar pencarian populer
  final List<String> popularSearches = [
    'Danau Toba',
    'Sangkuriang',
    'Roro Jonggrang',
  ];

  // Hasil pencarian: legenda yang judul, daerah, atau tokohnya cocok
  List<Legend> get searchResults {
    final keyword = searchQuery.toLowerCase();

    // Kalau belum mengetik apa pun, tampilkan semua legenda
    if (keyword.isEmpty) {
      return legendList;
    }

    return legendList.where((legend) {
      final title = legend.title.toLowerCase();
      final region = legend.region.toLowerCase();
      final characters = legend.characters.join(' ').toLowerCase();

      return title.contains(keyword) ||
          region.contains(keyword) ||
          characters.contains(keyword);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Dipanggil saat pengguna mengetik
  void onSearchChanged(String value) {
    setState(() {
      searchQuery = value.trim();
    });
  }

  // Mengosongkan kolom pencarian
  void clearSearch() {
    searchController.clear();
    setState(() {
      searchQuery = '';
    });
  }

  // Memilih salah satu pencarian populer
  void selectPopular(String term) {
    searchController.text = term;
    setState(() {
      searchQuery = term;
    });
  }

  // Membuka halaman detail legenda
  void openDetail(Legend legend) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          legend: legend,
          heroTag: 'search-${legend.id}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = searchResults;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: const NusalekaAppBar(subtitle: 'Cari'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Judul halaman
          Text('Cari Cerita', style: AppText.heading(30)),
          const SizedBox(height: 4),
          const Text('Temukan legenda nusantara favoritmu'),
          const SizedBox(height: 20),

          // Kolom pencarian dan tombol Cari
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  onChanged: onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Cari legenda, tokoh, atau daerah...',
                    hintStyle: const TextStyle(
                      fontSize: 14,
                      color: AppColors.muted,
                    ),
                    prefixIcon: const Icon(Icons.search),
                    // Tombol X hanya muncul kalau ada tulisan
                    suffixIcon: searchController.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: clearSearch,
                            icon: const Icon(Icons.close),
                          ),
                    filled: true,
                    fillColor: const Color(0xFFF1EADC),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  // Menutup keyboard
                  FocusScope.of(context).unfocus();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(84, 54),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Cari'),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Pencarian populer
          const Text(
            'PENCARIAN POPULER',
            style: TextStyle(
              fontSize: 12,
              letterSpacing: 1,
              fontWeight: FontWeight.w600,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: popularSearches.map((term) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: RegionChip(
                    region: term,
                    isSelected: searchQuery == term,
                    onTap: () => selectPopular(term),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),

          // Jumlah hasil dan tulisan "Relevansi"
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: searchQuery.isEmpty
                    ? Text('Semua legenda', style: AppText.heading(18))
                    : Text.rich(
                        TextSpan(
                          style: AppText.heading(18),
                          children: [
                            TextSpan(
                              text: '${results.length} hasil ditemukan untuk \'',
                            ),
                            TextSpan(
                              text: searchQuery,
                              style: const TextStyle(
                                color: AppColors.terracotta,
                              ),
                            ),
                            const TextSpan(text: '\''),
                          ],
                        ),
                      ),
              ),
              const Row(
                children: [
                  Icon(Icons.filter_list, size: 18),
                  SizedBox(width: 4),
                  Text('Relevansi', style: TextStyle(fontSize: 13)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Daftar hasil, atau pesan kalau tidak ada yang cocok
          if (results.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Center(
                child: Text(
                  'Cerita tidak ditemukan.',
                  style: TextStyle(color: AppColors.muted),
                ),
              ),
            )
          else
            ...results.map((legend) {
              return SearchResultCard(
                legend: legend,
                query: searchQuery,
                heroTag: 'search-${legend.id}',
                onTap: () => openDetail(legend),
              );
            }),

          const SizedBox(height: 10),

          // Ajakan menyarankan cerita baru
          const Center(
            child: Text(
              'Tidak menemukan hikayat yang dicari?',
              style: TextStyle(fontSize: 13, color: AppColors.muted),
            ),
          ),
          Center(
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Fitur saran cerita segera hadir'),
                  ),
                );
              },
              child: const Text(
                'Sarankan cerita daerah baru',
                style: TextStyle(
                  color: AppColors.terracotta,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}