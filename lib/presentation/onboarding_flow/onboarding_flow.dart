import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import './widgets/onboarding_page_widget.dart';
import '../../core/app_export.dart';

/// Onboarding Flow screen that introduces healthcare app features
/// through multi-page interactive experience optimized for mobile education
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingPages = [
    {
      "title": "Healthcare at Your Fingertips",
      "description":
          "Book appointments, order medical products, and manage your health records all in one secure platform.",
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_19d85f07f-1764675861970.png",
      "semanticLabel":
          "Healthcare professional in white coat using tablet device in modern medical office with natural lighting"
    },
    {
      "title": "Role-Based Experience",
      "description":
          "Customized dashboards for patients, doctors, and nurses. Each role gets tools designed for their specific needs.",
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_13e1de3b8-1764646515688.png",
      "semanticLabel":
          "Diverse medical team including doctor, nurse, and patient collaborating around digital tablet in hospital setting"
    },
    {
      "title": "Shop Medical Products",
      "description":
          "Browse and purchase medical supplies, medications, and health products with secure checkout and fast delivery.",
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1cc77b8a6-1768683532632.png",
      "semanticLabel":
          "Modern pharmacy shelves stocked with organized medical products and medications in clean white environment"
    },
    {
      "title": "Your Data is Secure",
      "description":
          "HIPAA-compliant security with encrypted storage. Your health information is protected with industry-leading standards.",
      "image":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1997ee4ca-1764672412138.png",
      "semanticLabel":
          "Digital security concept showing padlock icon on smartphone screen with medical cross symbol and blue lighting"
    }
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);

    if (mounted) {
      Navigator.of(context, rootNavigator: true)
          .pushReplacementNamed(AppRoutes.login);
    }
  }

  Future<void> _skipOnboarding() async {
    await _completeOnboarding();
  }

  void _nextPage() {
    if (_currentPage < _onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (_currentPage < _onboardingPages.length - 1)
                    TextButton(
                      onPressed: _skipOnboarding,
                      child: Text(
                        'Skip',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingPages.length,
                itemBuilder: (context, index) {
                  return OnboardingPageWidget(
                    title: _onboardingPages[index]["title"] as String,
                    description:
                        _onboardingPages[index]["description"] as String,
                    imageUrl: _onboardingPages[index]["image"] as String,
                    semanticLabel:
                        _onboardingPages[index]["semanticLabel"] as String,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: _onboardingPages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: theme.colorScheme.primary,
                      dotColor:
                          theme.colorScheme.primary.withValues(alpha: 0.3),
                      dotHeight: 8,
                      dotWidth: 8,
                      expansionFactor: 4,
                      spacing: 8,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: Text(
                        _currentPage < _onboardingPages.length - 1
                            ? 'Next'
                            : 'Get Started',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
