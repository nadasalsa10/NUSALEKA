import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nusaleka/models/legend.dart';
import 'package:nusaleka/providers/favorite_provider.dart';
import 'package:nusaleka/screens/detail_screen.dart';
import 'package:nusaleka/theme/app_theme.dart';
import 'package:nusaleka/widgets/favorite_card.dart';
import 'package:nusaleka/widgets/nusaleka_app_bar.dart';

/// Halaman Favorit Saya: menampilkan legenda yang sudah disimpan pengguna.
class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  // Membuka halaman detail legenda
  void openDetail(BuildContext context, Legend legend) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          legend: legend,
          heroTag: 'favorite-${legend.id}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Daftar favorit dari FavoriteProvider (otomatis update kalau berubah)
    final favorites = context.watch<FavoriteProvider>().favorites;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: const NusalekaAppBar(subtitle: 'Favorit'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Judul dan badge "Tersimpan Offline"
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Favorit Saya', style: AppText.heading(30)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE6D6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle, size: 7, color: AppColors.terracotta),
                    SizedBox(width: 6),
                    Text(
                      'Tersimpan Offline',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${favorites.length} cerita tersimpan di perangkat Anda',
            style: const TextStyle(fontSize: 14, color: AppColors.muted),
          ),
          const SizedBox(height: 18),

          // Kalau belum ada favorit tampilkan pesan, kalau ada tampilkan kartu
          if (favorites.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 50),
              child: Column(
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 48,
                    color: AppColors.terracotta,
                  ),
                  const SizedBox(height: 12),
                  Text('Belum ada favorit', style: AppText.heading(20)),
                  const SizedBox(height: 6),
                  const Text(
                    'Ketuk ikon hati pada legenda yang Anda sukai.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            )
          else
            ...favorites.map((legend) {
              return FavoriteCard(
                legend: legend,
                heroTag: 'favorite-${legend.id}',
                onTap: () => openDetail(context, legend),
              );
            }),

          // Kotak petunjuk di bagian bawah
          if (favorites.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.sand,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.favorite, color: AppColors.terracotta),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Petunjuk Koleksi',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Ketuk ikon hati untuk menghapus legenda dari '
                          'favorit. Cerita tersimpan dapat dinikmati kapan '
                          'saja meski tanpa koneksi internet.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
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