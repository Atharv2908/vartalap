import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vartalap/core/config/app_colors.dart';
import 'package:vartalap/core/config/app_routes.dart';
import 'package:vartalap/core/config/app_text_styles.dart';

// ── Data model for each onboarding page ───────────────────────────────────────
class _OnboardingPage {
  final IconData icon;
  final String title;
  final String description;
  final Color iconBgColor;

  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
    required this.iconBgColor,
  });
}

const List<_OnboardingPage> _pages = [
  _OnboardingPage(
    icon: Icons.chat_bubble_rounded,
    iconBgColor: Color(0xFFEDE7FF),
    title: 'Text Messaging',
    description:
        'Stay connected with your friends and family through instant, real-time text messages. Express yourself with emojis, reactions, and rich formatting.',
  ),
  _OnboardingPage(
    icon: Icons.call_rounded,
    iconBgColor: Color(0xFFE8F5E9),
    title: 'Crystal-Clear\nAudio Calls',
    description:
        'Make high-quality voice calls to anyone, anywhere in the world — completely free. No static, no lag, just clear conversations.',
  ),
  _OnboardingPage(
    icon: Icons.videocam_rounded,
    iconBgColor: Color(0xFFE3F2FD),
    title: 'Face-to-Face\nVideo Calls',
    description:
        'See the people you care about with crisp HD video calls. Connect one-on-one or hop into a group call with multiple participants.',
  ),
  _OnboardingPage(
    icon: Icons.perm_media_rounded,
    iconBgColor: Color(0xFFFFF3E0),
    title: 'Media Sharing',
    description:
        'Share photos, videos, documents, and voice notes in an instant. Relive your memories and collaborate effortlessly with the people who matter.',
  ),
];

// ── Main Onboarding Screen ─────────────────────────────────────────────────────
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  late AnimationController _iconAnimController;

  @override
  void initState() {
    super.initState();
    _iconAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _iconAnimController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _iconAnimController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      context.goNamed(AppRoutes.phoneName);
    }
  }

  void _onSkip() => context.goNamed(AppRoutes.phoneName);

  void _onPageChanged(int index) {
    setState(() => _currentIndex = index);
    _iconAnimController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentIndex == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // ── Skip button ───────────────────────────────────────────────
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 12, right: 20),
                child: AnimatedOpacity(
                  opacity: isLast ? 0 : 1,
                  duration: const Duration(milliseconds: 300),
                  child: TextButton(
                    onPressed: isLast ? null : _onSkip,
                    child: Text(
                      'Skip',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── PageView ──────────────────────────────────────────────────
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, index) =>
                    _OnboardingPageView(page: _pages[index]),
              ),
            ),

            // ── Dots indicator ────────────────────────────────────────────
            _DotsIndicator(
              count: _pages.length,
              current: _currentIndex,
            ),

            const SizedBox(height: 32),

            // ── Next / Get Started button ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLast ? 'Get Started' : 'Next',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.white,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        isLast
                            ? Icons.arrow_forward_rounded
                            : Icons.arrow_forward_rounded,
                        size: 20,
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ── Single page content ────────────────────────────────────────────────────────
class _OnboardingPageView extends StatelessWidget {
  final _OnboardingPage page;

  const _OnboardingPageView({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration container
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              color: page.iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: page.iconBgColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withAlpha(40),
                      blurRadius: 30,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      page.icon,
                      color: AppColors.white,
                      size: 48,
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 52),

          // Title
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.headlineLarge.copyWith(
              color: AppColors.textPrimaryLight,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),

          const SizedBox(height: 20),

          // Description
          Text(
            page.description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondaryLight,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Dot indicators ─────────────────────────────────────────────────────────────
class _DotsIndicator extends StatelessWidget {
  final int count;
  final int current;

  const _DotsIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primary
                : AppColors.primary.withAlpha(60),
            borderRadius: BorderRadius.circular(100),
          ),
        );
      }),
    );
  }
}
