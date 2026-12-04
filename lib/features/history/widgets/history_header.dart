
import 'package:flutter/material.dart';

class HistoryHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;

  const HistoryHeader({
    super.key,
    required this.title,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
      child: Row(
        children: [
          // Tombol kembali.
          GestureDetector(
            onTap: onBack ?? () => Navigator.maybePop(context),
            child: const Icon(
              Icons.arrow_back,
              size: 17,
              color: Color(0xFF222222),
            ),
          ),

          const SizedBox(width: 9),

          // Judul halaman.
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF222222),
            ),
          ),
        ],
      ),
    );
  }
}
