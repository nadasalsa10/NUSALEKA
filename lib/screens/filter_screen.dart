
import 'package:flutter/material.dart';
import '../widgets/region_chip.dart';
import '../widgets/filter_result_card.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String selectedRegion = 'Semua';
  String appliedRegion = 'Semua';

  final Set<String> favoriteLegends = {};

  final List<String> regions = [
    'Semua',
    'Sumatera Barat',
    'Jawa Barat',
    'Sumatera Utara',
    'Jawa Tengah',
    'DI Yogyakarta',
    'Bali',
    'Kalimantan Barat',
    'Papua',
  ];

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

  List<Map<String, String>> get filteredLegends {
    if (appliedRegion == 'Semua') {
      return legends;
    }

    return legends.where((legend) {
      return legend['region'] == appliedRegion;
    }).toList();
  }

  void resetFilter() {
    setState(() {
      selectedRegion = 'Semua';
      appliedRegion = 'Semua';
    });
  }

  void applyFilter() {
    setState(() {
      appliedRegion = selectedRegion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF9EF),
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.maybePop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF654027),
          ),
        ),
        title: const Text(
          'Filter Daerah',
          style: TextStyle(
            color: Color(0xFF654027),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Pilih Daerah Asal Cerita',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF654027),
                ),
              ),
              Text(
                selectedRegion == 'Semua'
                    ? 'Semua daerah'
                    : '1 Terpilih',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFFA6402A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: regions.map((region) {
              return RegionChip(
                region: region,
                isSelected: selectedRegion == region,
                onTap: () {
                  setState(() {
                    selectedRegion = region;
                  });
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F0E3),
              borderRadius: BorderRadius.circular(12),
              border: const Border(
                left: BorderSide(
                  color: Color(0xFFD6A82F),
                  width: 4,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daerah Terpilih: $appliedRegion',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF654027),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  appliedRegion == 'Semua'
                      ? 'Menampilkan seluruh legenda cerita rakyat Nusantara.'
                      : 'Menampilkan ${filteredLegends.length} legenda cerita rakyat dari $appliedRegion.',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF80664F),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Hasil Filter',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF654027),
                ),
              ),
              Text(
                '${filteredLegends.length} Cerita',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF80664F),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (filteredLegends.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 30),
              child: Center(
                child: Text(
                  'Belum ada legenda dari daerah ini.',
                  style: TextStyle(
                    color: Color(0xFF80664F),
                    fontSize: 13,
                  ),
                ),
              ),
            )
          else
            ...filteredLegends.map((legend) {
              final title = legend['title']!;

              return FilterResultCard(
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

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(14),
        decoration: const BoxDecoration(
          color: Color(0xFFFFF9EF),
          boxShadow: [
            BoxShadow(
              color: Color(0x15000000),
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: resetFilter,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF654027),
                    side: const BorderSide(
                      color: Color(0xFFE6D9C7),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                  ),
                  child: const Text('Atur Ulang'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: applyFilter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA6402A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                    elevation: 0,
                  ),
                  child: const Text('Terapkan Filter'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
