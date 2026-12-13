import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nusaleka/models/legend.dart';
import 'package:nusaleka/providers/favorite_provider.dart';
import 'package:nusaleka/theme/app_theme.dart';

/// Tombol hati untuk menambah atau menghapus legenda dari favorit.
/// Status favorit diambil dari FavoriteProvider, jadi sama di semua halaman.
class FavoriteButton extends StatelessWidget {
  final Legend legend;

  // Kalau true, ikon hati diberi lingkaran di belakangnya
  final bool circle;

  // Ukuran ikon hati
  final double size;

  // Warna lingkaran (dipakai kalau circle = true)
  final Color circleColor;

  const FavoriteButton({
    super.key,
    required this.legend,
    this.circle = false,
    this.size = 22,
    this.circleColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final isFavorite = favoriteProvider.isFavorite(legend.id);

    return GestureDetector(
      onTap: () {
        favoriteProvider.toggleFavorite(legend);

        // Pesan singkat setelah tombol ditekan
        String message;
        if (isFavorite) {
          message = '${legend.title} dihapus dari favorit';
        } else {
          message = '${legend.title} disimpan ke favorit';
        }

        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: circle ? circleColor : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          size: size,
          color: isFavorite ? AppColors.terracotta : AppColors.muted,
        ),
      ),
    );
  }
}