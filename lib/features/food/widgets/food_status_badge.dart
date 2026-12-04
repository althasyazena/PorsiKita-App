
import 'package:flutter/material.dart';

class FoodStatusBadge extends StatelessWidget {
  final String status;

  const FoodStatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final normalizedStatus = status.toLowerCase();

    final Color backgroundColor;
    final Color textColor;
    final String label;

    switch (normalizedStatus) {
      case 'available':
        backgroundColor = const Color(0xFFE5F5E5);
        textColor = const Color(0xFF009900);
        label = 'Tersedia';
        break;
      case 'empty':
      case 'out_of_stock':
      case 'soldout':
      case 'habis':
        backgroundColor = const Color(0xFFFFE8E8);
        textColor = const Color(0xFFD32F2F);
        label = 'Habis';
        break;
      case 'expired':
        backgroundColor = const Color(0xFFFFF3D9);
        textColor = const Color(0xFFB7791F);
        label = 'Kedaluwarsa';
        break;
      default:
        backgroundColor = const Color(0xFFF0F0F0);
        textColor = const Color(0xFF666666);
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}