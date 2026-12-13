
import 'package:flutter/material.dart';

class RegionChip extends StatelessWidget {
  final String region;
  final bool isSelected;
  final VoidCallback onTap;

  const RegionChip({
    super.key,
    required this.region,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF654027)
              : const Color(0xFFF8F0E3),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          region,
          style: TextStyle(
            fontSize: 12,
            color: isSelected
                ? Colors.white
                : const Color(0xFF80664F),
            fontWeight: isSelected
                ? FontWeight.w600
                : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
