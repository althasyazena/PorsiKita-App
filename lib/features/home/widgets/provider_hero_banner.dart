
import 'package:flutter/material.dart';

import '../../food/screens/upload_food_screen.dart';

class ProviderHeroBanner extends StatelessWidget {
  const ProviderHeroBanner({super.key});

  void _openUpload(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const UploadFoodScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF55C76A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'PORSIKITA COMMUNITY',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 13),
          const Text(
            'Makanan Berlebih?\nYuk, Bagikan!',
            style: TextStyle(
              fontFamily: 'Fredoka',
              fontSize: 24,
              fontWeight: FontWeight.w600,
              height: 1.25,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Makananmu bisa menjadi kebahagiaan '
            'untuk orang lain.',
            style: TextStyle(
              fontSize: 11,
              height: 1.5,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 17),
          SizedBox(
            height: 43,
            child: ElevatedButton.icon(
              onPressed: () => _openUpload(context),
              icon: const Icon(Icons.add_rounded, size: 19),
              label: const Text('Bagikan Makanan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF55C76A),
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 17,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}