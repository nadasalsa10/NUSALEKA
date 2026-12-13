import 'package:flutter/material.dart';
import '../widgets/card_helpers.dart';
import '../widgets/home_pick_card.dart';
import '../widgets/legend_image.dart';
import '../widgets/nusaleka_app_bar.dart';
import '../widgets/region_chip.dart';

/// Halaman Beranda NUSALEKA yang menampilkan rekomendasi utama,
/// filter cepat per daerah, dan daftar legenda pilihan.
class HomeScreen extends StatefulWidget {
  final ValueChanged<int> onTabChange;

  const HomeScreen({
    super.key,
    required this.onTabChange,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedRegion = 'Semua';

  // State favorit lokal sementara sebelum terhubung dengan FavoriteProvider.
  final Set<String> _favoriteLegends = {};

  final List<String> _regions = const [
    'Semua',
    'Sumatera Utara',
    'Sumatera Barat',
    'Jawa Barat',
    'Jawa Tengah',
  ];

  // Data legenda lokal selaras dengan struktur Map<String, String> milik Safa
  // dan memanfaatkan aset gambar yang tersedia di assets/images/.
  final List<Map<String, String>> _legends = const [
    {
      'title': 'Legenda Danau Toba',
      'region': 'Sumatera Utara',
      'description':
          'Kisah pemuda Toba dan putri ikan jelita yang menjadi asal-usul Danau Toba.',
      'imagePath': 'assets/images/danau_toba.png',
      'readTime': '10 menit membaca',
      'shortReadTime': '10 mnt',
    },
    {
      'title': 'Malin Kundang',
      'region': 'Sumatera Barat',
      'description':
          'Kisah seorang anak yang durhaka kepada ibunya hingga dikutuk menjadi batu.',
      'imagePath': 'assets/images/malin_kundang.png',
      'readTime': '7 menit membaca',
      'shortReadTime': '7 mnt',
    },
    {
      'title': 'Sangkuriang',
      'region': 'Jawa Barat',
      'description':
          'Tragedi cinta terhalang restu yang melahirkan kisah Gunung Tangkuban Perahu.',
      'imagePath': 'assets/images/sangkuriang.png',
      'readTime': '8 menit membaca',
      'shortReadTime': '8 mnt',
    },
    {
      'title': 'Roro Jonggrang',
      'region': 'Jawa Tengah',
      'description':
          'Kisah Roro Jonggrang dan legenda pembangunan seribu candi dalam semalam.',
      'imagePath': 'assets/images/roro_jonggrang.png',
      'readTime': '7 menit membaca',
      'shortReadTime': '7 mnt',
    },
    {
      'title': 'Timun Mas',
      'region': 'Jawa Tengah',
      'description':
          'Perjuangan cerdik Timun Mas menyelamatkan diri dari kejaran Buto Ijo.',
      'imagePath': 'assets/images/timun_emas.png',
      'readTime': '5 menit membaca',
      'shortReadTime': '5 mnt',
    },
  ];

  Map<String, String> get _featuredLegend => _legends.first;

  List<Map<String, String>> get _pickLegends {
    final picks = _legends.skip(1).toList();
    if (_selectedRegion == 'Semua') {
      return picks;
    }
    return picks
        .where((legend) => legend['region'] == _selectedRegion)
        .toList();
  }

  void _toggleFavorite(String title) {
    setState(() {
      if (_favoriteLegends.contains(title)) {
        _favoriteLegends.remove(title);
      } else {
        _favoriteLegends.add(title);
      }
    });
  }

  Widget _buildSearchBar() {
    return InkWell(
      onTap: () => widget.onTabChange(2),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE6D9C7)),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.search,
              color: Color(0xFF80664F),
              size: 20,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Cari legenda, tokoh, atau daerah...',
                style: TextStyle(
                  color: Color(0xFF9A886F),
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedCard(BuildContext context) {
    final legend = _featuredLegend;
    final title = legend['title']!;
    final region = legend['region']!;
    final description = legend['description']!;
    final imagePath = legend['imagePath']!;
    final readTime = legend['readTime']!;
    final isFavorite = _favoriteLegends.contains(title);
    const heroTag = 'home-featured-danau-toba';

    return Card(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: cardShape(20),
      child: InkWell(
        onTap: () => openLegendDetail(context, legend, heroTag),
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Hero(
                    tag: heroTag,
                    child: LegendImage(
                      imagePath: imagePath,
                      height: 190,
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE2A0),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.place_outlined,
                          size: 13,
                          color: Color(0xFF654027),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          region,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF654027),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: IconButton(
                    onPressed: () => _toggleFavorite(title),
                    tooltip: isFavorite
                        ? 'Hapus dari favorit'
                        : 'Tambah ke favorit',
                    // Menggunakan ikon hati agar konsisten dengan semua kartu lain.
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: const Color(0xFFA6402A),
                      size: 20,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      minimumSize: const Size(36, 36),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Color(0xFF9A886F),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        readTime,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF80664F),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF654027),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF80664F),
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: () =>
                          openLegendDetail(context, legend, heroTag),
                      iconAlignment: IconAlignment.end,
                      icon: const Icon(Icons.arrow_forward, size: 16),
                      label: const Text('Baca Cerita'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA6402A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 11,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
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

  @override
  Widget build(BuildContext context) {
    final picks = _pickLegends;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF9EF),
      appBar: const NusalekaAppBar(subtitle: 'Beranda'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
        children: [
          const Text(
            'NUSALEKA',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF654027),
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Jejak legenda Nusantara',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF80664F),
            ),
          ),
          const SizedBox(height: 16),
          _buildSearchBar(),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Rekomendasi Legenda',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF654027),
                ),
              ),
              TextButton.icon(
                onPressed: () => widget.onTabChange(1),
                iconAlignment: IconAlignment.end,
                icon: const Icon(Icons.arrow_forward, size: 15),
                label: const Text('Lihat semua'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFA6402A),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildFeaturedCard(context),
          const SizedBox(height: 24),
          const Text(
            'Jelajahi per Daerah',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF654027),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _regions.map((region) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: RegionChip(
                    region: region,
                    isSelected: _selectedRegion == region,
                    onTap: () {
                      setState(() {
                        _selectedRegion = region;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Legenda Pilihan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF654027),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Koleksi cerita adiluhung warisan leluhur',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF80664F),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: Color(0xFFF8F0E3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_outlined,
                  size: 18,
                  color: Color(0xFFD6A82F),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (picks.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE6D9C7)),
              ),
              child: const Center(
                child: Text(
                  'Belum ada legenda pilihan untuk daerah ini.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF80664F),
                  ),
                ),
              ),
            )
          else
            ...picks.map((legend) {
              final title = legend['title']!;
              final heroTag = 'home-pick-$title';
              return HomePickCard(
                title: title,
                region: legend['region']!,
                description: legend['description']!,
                imagePath: legend['imagePath']!,
                shortReadTime: legend['shortReadTime'] ?? '',
                heroTag: heroTag,
                isFavorite: _favoriteLegends.contains(title),
                onTap: () => openLegendDetail(context, legend, heroTag),
                onFavoriteTap: () => _toggleFavorite(title),
              );
            }),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => widget.onTabChange(1),
              icon: const Icon(Icons.explore_outlined, size: 19),
              label: const Text('Lihat Semua Legenda'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFA6402A),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                textStyle: const TextStyle(
                  fontSize: 14,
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
