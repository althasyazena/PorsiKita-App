
import 'package:flutter/material.dart';

class OnboardingIllustration extends StatelessWidget {
  final String imagePath;

  const OnboardingIllustration({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Image.asset(
        imagePath,
        fit: BoxFit.contain,
      ),
    );
  }
}