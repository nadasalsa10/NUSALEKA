import 'package:flutter/material.dart';
import 'package:nusaleka/models/legend.dart';
import 'package:nusaleka/theme/app_theme.dart';
import 'package:nusaleka/widgets/favorite_button.dart';
import 'package:nusaleka/widgets/legend_image.dart';

/// Kartu besar untuk halaman Favorit Saya.
class FavoriteCard extends StatelessWidget {
  final Legend legend;
  final String heroTag;
  final VoidCallback onTap;

  const FavoriteCard({
    super.key,
    required this.legend,
    required this.heroTag,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar dengan chip daerah (kiri atas) dan tombol hati (kanan atas)
            Stack(
              children: [
                Hero(
                  tag: heroTag,
                  child: LegendImage(
                    imagePath: legend.imageAsset,
                    height: 170,
                    width: double.infinity,
                  ),
                ),
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      legend.region,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.olive,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: FavoriteButton(
                    legend: legend,
                    circle: true,
                    size: 22,
                  ),
                ),
              ],
            ),

            // Informasi cerita
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul dan waktu baca
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          legend.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.heading(20),
                        ),
                      ),
                      const Icon(
                        Icons.access_time,
                        size: 15,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${legend.readMinutes} mnt',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Ringkasan
                  Text(
                    legend.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, height: 1.4),
                  ),
                  const SizedBox(height: 12),

                  // "Baca cerita" dan lokasi cerita
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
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
                      Text(
                        legend.place,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}