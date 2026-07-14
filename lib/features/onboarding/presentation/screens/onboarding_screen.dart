import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:taskflow_auth/core/config/theme/color_schemes.dart';
import 'package:taskflow_auth/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:taskflow_auth/shared/widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<OnboardingItem> onboardingItems = [
    OnboardingItem(
      title: 'Welcome to TaskFlow',
      subtitle: 'Manage your tasks efficiently and stay organized',
      icon: Icons.task_alt_outlined,
    ),
    OnboardingItem(
      title: 'Collaborate Seamlessly',
      subtitle: 'Share tasks with your team and track progress in real-time',
      icon: Icons.group_outlined,
    ),
    OnboardingItem(
      title: 'Stay on Top',
      subtitle: 'Get notifications and never miss any important deadlines',
      icon: Icons.notifications_outlined,
    ),
    OnboardingItem(
      title: 'Get Started Now',
      subtitle: 'Create your account and start managing tasks today',
      icon: Icons.rocket_launch_outlined,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _unfocusTextField() {
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Page View
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  _unfocusTextField();
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: onboardingItems.length,
                itemBuilder: (context, index) {
                  return _buildOnboardingPage(onboardingItems[index]);
                },
              ),
            ),

            // Indicators and Buttons
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Page Indicator
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: onboardingItems.length,
                    effect: WormEffect(
                      dotColor: AppColors.borderLight,
                      activeDotColor: AppColors.primaryLight,
                      dotHeight: 8,
                      dotWidth: 8,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Action Buttons
                  if (_currentPage < onboardingItems.length - 1)
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            label: 'Skip',
                            isOutlined: true,
                            onPressed: () {
                              _unfocusTextField();
                              _completeOnboarding(context);
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CustomButton(
                            label: 'Next',
                            onPressed: () {
                              _unfocusTextField();
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                          ),
                        ),
                      ],
                    )
                  else
                    CustomButton(
                      label: 'Get Started',
                      isFullWidth: true,
                      onPressed: () {
                        _unfocusTextField();
                        _completeOnboarding(context);
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingItem item) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                item.icon,
                size: 60,
                color: AppColors.primaryLight,
              ),
            ),
            const SizedBox(height: 32),

            // Title
            Text(
              item.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 12),

            // Subtitle
            Text(
              item.subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  void _completeOnboarding(BuildContext context) {
    context.read<OnboardingProvider>().completeOnboarding();
  }
}

class OnboardingItem {
  final String title;
  final String subtitle;
  final IconData icon;

  OnboardingItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
