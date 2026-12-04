
import 'package:flutter/material.dart';

class ProviderStatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final int value;

  const ProviderStatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 130,
      ),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFEEF1EE),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: const Color(0xFF55C76A),
            size: 21,
          ),
          const SizedBox(height: 8),
          Text(
            value.toString(),
            style: const TextStyle(
              fontFamily: 'Fredoka',
              fontSize: 23,
              fontWeight: FontWeight.w600,
              color: Color(0xFF263238),
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF929B94),
            ),
          ),
        ],
      ),
    );
  }
}