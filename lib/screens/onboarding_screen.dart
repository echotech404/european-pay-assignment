import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/primary_button.dart';
import '../routes/app_routes.dart';

/// Simple data model for one onboarding page.
class _OnboardingPageData {
  final IconData icon; // placeholder "illustration"
  final String headline;
  final String subtext;

  const _OnboardingPageData({
    required this.icon,
    required this.headline,
    required this.subtext,
  });
}

const List<_OnboardingPageData> _pages = [
  _OnboardingPageData(
    icon: Icons.storefront_rounded,
    headline: 'Earn Cashback Everywhere You Shop',
    subtext:
        'Get instant rewards at local shops, cafes, and restaurants — automatically tracked, no coupons needed.',
  ),
  _OnboardingPageData(
    icon: Icons.credit_card_rounded,
    headline: 'Pay Any Way You Like',
    subtext:
        'Card, Apple Pay, Google Wallet, or QR — earn rewards no matter how you pay.',
  ),
  _OnboardingPageData(
    icon: Icons.qr_code_scanner_rounded,
    headline: 'Scan, Pay, and Get Rewarded Instantly',
    subtext:
        "Scan a merchant's QR code to pay in seconds and receive cashback instantly.",
  ),
];

/// 3 swipeable intro screens using a PageView. Users can also just
/// tap "Next" / "Get Started" instead of swiping.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNextPage() {
    if (_currentPage == _pages.length - 1) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.languageSelect);
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                // Fires whenever the user swipes to a new page.
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Placeholder illustration — swap for a real image asset.
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            color: AppColors.primaryNavy.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(page.icon, size: 84, color: AppColors.primaryNavy),
                        ),
                        const SizedBox(height: 36),
                        Text(
                          page.headline,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          page.subtext,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Dot indicators.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                final bool isActive = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.primaryNavy : AppColors.divider,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: PrimaryButton(
                label: isLastPage ? 'Get Started' : 'Next',
                onPressed: _goToNextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
