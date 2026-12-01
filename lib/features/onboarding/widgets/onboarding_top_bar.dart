
import 'package:flutter/material.dart';

class OnboardingTopBar extends StatelessWidget {
  final int currentPage;
  final VoidCallback onBack;
  final VoidCallback onSkip;

  const OnboardingTopBar({
    super.key,
    required this.currentPage,
    required this.onBack,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 28,
        vertical: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (currentPage > 0)
            TextButton(
              onPressed: onBack,
              child: const Text(
                'Kembali',
                style: TextStyle(
                  color: Color(0xFF999999),
                  fontFamily: 'DMSans',
                ),
              ),
            )
          else
            const SizedBox(width: 70),

          TextButton(
            onPressed: onSkip,
            child: const Text(
              'Lewati',
              style: TextStyle(
                color: Color(0xFF999999),
                fontFamily: 'DMSans',
              ),
            ),
          ),
        ],
      ),
    );
  }
}