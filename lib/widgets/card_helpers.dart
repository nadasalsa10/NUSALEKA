import 'package:flutter/material.dart';
import 'package:nusaleka/data/legend_data.dart';
import 'package:nusaleka/screens/detail_screen.dart';

/// Mengembalikan bentuk kartu standar dengan sudut membulat dan garis batas lembut
/// agar tampilan seluruh kartu di halaman Beranda seragam.
RoundedRectangleBorder cardShape([double r = 20]) {
  return RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(r),
    side: const BorderSide(color: Color(0xFFE6D9C7)),
  );
}

/// Membuka cerita lengkap dengan animasi Hero pada gambar kartu.
void openLegendDetail(
  BuildContext context,
  Map<String, String> legend,
  String heroTag,
) {
  final title = legend['title'];
  final fullLegend = legendList.firstWhere((item) => item.title == title);

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailScreen(legend: fullLegend, heroTag: heroTag),
    ),
  );
}
