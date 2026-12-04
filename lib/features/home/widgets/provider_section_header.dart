
import 'package:flutter/material.dart';

class ProviderSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const ProviderSectionHeader({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Fredoka',
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: Color(0xFF263238),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'Lihat semua',
            style: TextStyle(
              fontSize: 11,
              color: Color(0xFF55C76A),
            ),
          ),
        ),
      ],
    );
  }
}