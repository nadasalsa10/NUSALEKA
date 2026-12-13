import 'package:flutter/material.dart';
import 'package:nusaleka/models/legend.dart';
import 'package:nusaleka/theme/app_theme.dart';
import 'package:nusaleka/widgets/favorite_button.dart';
import 'package:nusaleka/widgets/legend_image.dart';

/// Kartu hasil pencarian. Bagian judul yang cocok dengan kata kunci
/// diberi warna merah dan garis bawah.
class SearchResultCard extends StatelessWidget {
  final Legend legend;
  final String query;
  final String heroTag;
  final VoidCallback onTap;

  const SearchResultCard({
    super.key,
    required this.legend,
    required this.query,
    required this.heroTag,
    required this.onTap,
  });

  // Membuat judul; bagian yang cocok dengan kata kunci diberi warna
  Widget _buildTitle() {
    final title = legend.title;
    final keyword = query.toLowerCase();
    final start = title.toLowerCase().indexOf(keyword);

    // Kalau kata kunci kosong atau tidak ada di judul, tampilkan biasa
    if (keyword.isEmpty || start == -1) {
      return Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppText.heading(20),
      );
    }

    // Judul dipotong jadi 3 bagian: sebelum, cocok, dan sesudah
    final end = start + keyword.length;
    final before = title.substring(0, start);
    final match = title.substring(start, end);
    final after = title.substring(end);

    return Text.rich(
      TextSpan(
        style: AppText.heading(20),
        children: [
          TextSpan(text: before),
          TextSpan(
            text: match,
            style: const TextStyle(
              color: AppColors.terracotta,
              decoration: TextDecoration.underline,
            ),
          ),
          TextSpan(text: after),
        ],
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Baris atas: gambar, daerah + judul, tombol favorit
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: heroTag,
                    child: LegendImage(
                      imagePath: legend.imageAsset,
                      height: 64,
                      width: 64,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.gold,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            legend.region,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.olive,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        _buildTitle(),
                      ],
                    ),
                  ),
                  FavoriteButton(
                    legend: legend,
                    circle: true,
                    size: 20,
                    circleColor: AppColors.sand,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Ringkasan cerita
              Text(
                legend.summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 12),

              // Baris bawah: waktu baca dan tulisan "Baca cerita"
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 15),
                      const SizedBox(width: 6),
                      Text(
                        '${legend.readMinutes} menit baca',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  const Row(
                    children: [
                      Text(
                        'Baca cerita',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.terracotta,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: AppColors.terracotta,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}