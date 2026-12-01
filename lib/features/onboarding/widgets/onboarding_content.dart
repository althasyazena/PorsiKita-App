import 'package:flutter/material.dart';

class OnboardingContent extends StatelessWidget {
  final int pageIndex;

  const OnboardingContent({
    super.key,
    required this.pageIndex,
  });

  static const List<Map<String, String>> contents = [
    {
      'title': 'Selamatkan \n makanan surplus!',
      'description':
          'Bagikan makanan berlebih dari kegiatanmu agar bisa dinikmati oleh orang lain.',
    },
    {
      'title': 'Pilih dengan yakin',
      'description':
          'Temukan makanan yang tersedia di sekitarmu dan ambil sesuai informasi waktu serta lokasi pengambilan.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final content = contents[pageIndex];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Text(
            content['title']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'DMSans',
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Colors.black,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content['description']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              color: Color(0xFF777777),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}