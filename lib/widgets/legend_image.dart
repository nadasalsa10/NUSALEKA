
import 'package:flutter/material.dart';

class LegendImage extends StatelessWidget {
  final String imagePath;
  final double height;
  final double width;

  const LegendImage({
    super.key,
    required this.imagePath,
    this.height = 120,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        imagePath,
        height: height,
        width: width,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height,
            width: width,
            color: const Color(0xFFF8F0E3),
            child: const Icon(
              Icons.image_outlined,
              size: 35,
              color: Color(0xFF80664F),
            ),
          );
        },
      ),
    );
  }
}
