
import 'package:flutter/material.dart';

class ClaimStatusBadge extends StatelessWidget {
  final String status;

  const ClaimStatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    // Menentukan warna badge berdasarkan status klaim.
    Color backgroundColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'diproses':
        backgroundColor = const Color(0xFFE0F2FE);
        textColor = const Color(0xFF2695D5);
        break;
      case 'dikirim':
      case 'siap diambil':
        backgroundColor = const Color(0xFFE4F6E7);
        textColor = const Color(0xFF57C763);
        break;
      case 'selesai':
        backgroundColor = const Color(0xFFF0F0F0);
        textColor = Colors.grey;
        break;
      default:
        backgroundColor = const Color(0xFFE4F6E7);
        textColor = const Color(0xFF57C763);
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 9,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
