
import 'package:flutter/material.dart';

class ProviderEmptyState extends StatelessWidget {
  final IconData icon;
  final String message;

  const ProviderEmptyState({
    super.key,
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFEEF1EE),
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: const Color(0xFFADB5AE),
            size: 30,
          ),
          const SizedBox(height: 9),
          Text(
            message,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF929B94),
            ),
          ),
        ],
      ),
    );
  }
}