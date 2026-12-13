
import 'package:flutter/material.dart';
import 'filter_screen.dart';
import '../widgets/legend_list_card.dart';

class LegendListScreen extends StatefulWidget {
  const LegendListScreen({super.key});

  @override
  State<LegendListScreen> createState() =>
      _LegendListScreenState();
}

class _LegendListScreenState extends State<LegendListScreen> {
  final TextEditingController searchController =
      TextEditingController();

  String searchQuery = '';

  final Set<String> favoriteLegends = {};

  final List<Map<String, String>> legends = [
    {
      'title': 'Malin Kundang',
      'region': 'Sumatera Barat',
      'description':
          'Kisah seorang anak yang durhaka kepada ibunya hingga mendapatkan hukuman.',
      'imagePath': 'assets/images/malin_kundang.png',
      'readTime': '7 menit baca',
    },
    {
      'title': 'Sangkuriang',
      'region': 'Jawa Barat',
      'description':
          'Kisah Sangkuriang dan asal mula terbentuknya Gunung Tangkuban Perahu.',
      'imagePath': 'assets/images/sangkuriang.png',
      'readTime': '8 menit baca',
    },
    {
      'title': 'Legenda Danau Toba',
      'region': 'Sumatera Utara',
      'description':
          'Cerita rakyat tentang asal mula terbentuknya Danau Toba.',
      'imagePath': 'assets/images/danau_toba.png',
      'readTime': '10 menit baca',
    },
    {
      'title': 'Roro Jonggrang',
      'region': 'Jawa Tengah',
      'description':
          'Kisah Roro Jonggrang dan legenda pembangunan seribu candi.',
      'imagePath': 'assets/images/roro_jonggrang.png',
      'readTime': '7 menit baca',
    },
    {
      'title': 'Timun Mas',
      'region': 'Jawa Tengah',
      'description':
          'Perjuangan Timun Mas untuk menyelamatkan diri dari Buto Ijo.',
      'imagePath': 'assets/images/timun_emas.png',
      'readTime': '5 menit baca',
    },
  ];

  List<Map<String, String>> get searchResults {
    return legends.where((legend) {
      final title = legend['title']!.toLowerCase();
      final region = legend['region']!.toLowerCase();

      return title.contains(searchQuery.toLowerCase()) ||
          region.contains(searchQuery.toLowerCase());
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF9EF),
        elevation: 0,
        title: const Text(
          'NUSALEKA',
          style: TextStyle(
            color: Color(0xFF654027),
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Jelajahi Cerita Nusantara',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Color(0xFF654027),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Temukan berbagai cerita rakyat dan legenda '
            'dari berbagai daerah di Indonesia.',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF80664F),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),

          TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Cari cerita atau daerah...',
              hintStyle: const TextStyle(
                color: Color(0xFF9A886F),
                fontSize: 13,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xFF80664F),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 14),

          OutlinedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FilterScreen(),
                ),
              );
            },
            icon: const Icon(Icons.tune),
            label: const Text('Filter Daerah'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF654027),
              side: const BorderSide(
                color: Color(0xFFE6D9C7),
              ),
              padding: const EdgeInsets.symmetric(
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          const SizedBox(height: 22),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Daftar Legenda',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF654027),
                ),
              ),
              Text(
                '${searchResults.length} Cerita',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF80664F),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          if (searchResults.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 35),
              child: Center(
                child: Text(
                  'Cerita tidak ditemukan.',
                  style: TextStyle(
                    color: Color(0xFF80664F),
                    fontSize: 13,
                  ),
                ),
              ),
            )
          else
            ...searchResults.map((legend) {
              final title = legend['title']!;

              return LegendListCard(
                title: title,
                region: legend['region']!,
                description: legend['description']!,
                imagePath: legend['imagePath']!,
                readTime: legend['readTime']!,
                isFavorite: favoriteLegends.contains(title),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Cerita $title dipilih.',
                      ),
                    ),
                  );
                },
                onFavoriteTap: () {
                  setState(() {
                    if (favoriteLegends.contains(title)) {
                      favoriteLegends.remove(title);
                    } else {
                      favoriteLegends.add(title);
                    }
                  });
                },
              );
            }),
        ],
      ),
    );
  }
}
