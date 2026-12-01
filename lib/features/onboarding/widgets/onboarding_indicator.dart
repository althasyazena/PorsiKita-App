
import 'package:flutter/material.dart';

class OnboardingIndicator extends StatelessWidget {
  final int currentPage;
  final int pageCount;

  const OnboardingIndicator({
    super.key,
    required this.currentPage,
    required this.pageCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pageCount,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: currentPage == index ? 13 : 5,
          height: 5,
          decoration: BoxDecoration(
            color: currentPage == index
                ? const Color(0xFF57C763)
                : const Color(0xFFB7E7BC),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}