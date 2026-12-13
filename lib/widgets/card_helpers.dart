import 'package:flutter/material.dart';
import 'legend_image.dart';

/// Mengembalikan bentuk kartu standar dengan sudut membulat dan garis batas lembut
/// agar tampilan seluruh kartu di halaman Beranda seragam.
RoundedRectangleBorder cardShape([double r = 20]) {
  return RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(r),
    side: const BorderSide(color: Color(0xFFE6D9C7)),
  );
}

/// Membuka halaman pratinjau legenda dengan animasi Hero pada gambar kartu.
/// TODO: Sambungkan ke DetailScreen milik Aqila setelah halaman detail tersedia.
void openLegendDetail(
  BuildContext context,
  Map<String, String> legend,
  String heroTag,
) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => _LegendPreviewPage(
        legend: legend,
        heroTag: heroTag,
      ),
    ),
  );
}

/// Halaman pratinjau sementara agar navigasi dari kartu Beranda dan transisi Hero
/// dapat diuji sebelum DetailScreen selesai dibuat oleh anggota tim lain.
class _LegendPreviewPage extends StatelessWidget {
  final Map<String, String> legend;
  final String heroTag;

  const _LegendPreviewPage({
    required this.legend,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final title = legend['title'] ?? 'Legenda Nusantara';
    final region = legend['region'] ?? 'Nusantara';
    final description = legend['description'] ?? '';
    final imagePath = legend['imagePath'] ?? '';
    final readTime = legend['readTime'] ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFFFF9EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF9EF),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Color(0xFF654027)),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF654027),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Tag Hero harus sama dengan kartu asal agar gambar bertransisi mulus.
          Hero(
            tag: heroTag,
            child: LegendImage(
              imagePath: imagePath,
              height: 220,
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE2A0),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                region,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF654027),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF654027),
            ),
          ),
          if (readTime.isNotEmpty) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 15,
                  color: Color(0xFF9A886F),
                ),
                const SizedBox(width: 6),
                Text(
                  readTime,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF80664F),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE6D9C7)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ringkasan Cerita',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF654027),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF80664F),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Halaman pratinjau sementara — naskah cerita lengkap akan tersedia pada DetailScreen.',
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF9A886F),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
