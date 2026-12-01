
import 'package:flutter/material.dart';
import '../widgets/onboarding_button.dart';
import '../widgets/onboarding_illustration.dart';
import '../widgets/onboarding_content.dart';
import '../widgets/onboarding_top_bar.dart';
import '../widgets/onboarding_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> _images = [
    'assets/images/onboarding-img-1.png',
    'assets/images/onboarding-img-2.png',
  ];

  void _nextPage() {
    if (_currentPage < _images.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finishOnboarding() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Onboarding selesai!'),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            OnboardingTopBar(
              currentPage: _currentPage,
              onBack: _previousPage,
              onSkip: _finishOnboarding,
            ),

            // Onboarding pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPage(index);
                },
              ),
            ),

            // Page indicator
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: OnboardingIndicator(
                currentPage: _currentPage,
                pageCount: _images.length,
              ),
            ),

            // Next / Get Started button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
              child: OnboardingButton(
                text: _currentPage == _images.length - 1
                    ? 'Mulai'
                    : 'Next',
                onPressed: _nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(int index) {
    return Column(
      children: [
        // Illustration
        Expanded(
          flex: 6,
          child: SizedBox(
            width: double.infinity,
            child: index == 1
                ? Image.asset(
                    _images[index],
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: OnboardingIllustration(
                      imagePath: _images[index],
                    ),
                  ),
          ),
        ),

        const SizedBox(height: 12),

        // Onboarding Content
        OnboardingContent(
          pageIndex: index,
        ),

        const Spacer(flex: 2),
      ],
    );
  }
}