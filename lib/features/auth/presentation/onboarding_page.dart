import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final slides = [
      (
        title: strings.onboardingTitleOne,
        body: strings.onboardingBodyOne,
        badge: strings.onboardingDailyBadge,
      ),
      (
        title: strings.onboardingTitleTwo,
        body: strings.onboardingBodyTwo,
        badge: strings.onboardingStatsBadge,
      ),
      (
        title: strings.onboardingTitleThree,
        body: strings.onboardingBodyThree,
        badge: strings.onboardingSetupBadge,
      ),
    ];
    final slide = slides[_currentPage];
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: pageDecoration(context),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: BadgePill(
                    label: slide.badge,
                    color: panelColor(context),
                    foreground: AppColors.deepTeal,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemCount: slides.length,
                    itemBuilder: (context, index) {
                      final item = slides[index];
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const HeroPanel(),
                            const SizedBox(height: 32),
                            Text(
                              item.title,
                              style: theme.textTheme.displayMedium?.copyWith(
                                height: 1.06,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              item.body,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                height: 1.55,
                              ),
                            ),
                            const SizedBox(height: 26),
                            SectionPanel(
                              padding: const EdgeInsets.all(18),
                              child: Row(
                                children: [
                                  const _SwipeBadge(),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(strings.onboardingSwipeHint),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: List.generate(slides.length, (index) {
                    final active = index == _currentPage;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      width: active ? 28 : 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: active
                            ? AppColors.deepTeal
                            : AppColors.mintStrong,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () {
                    if (_currentPage < slides.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                      );
                      return;
                    }
                    ref.read(appStateProvider.notifier).completeOnboarding();
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(58),
                  ),
                  child: Text(
                    _currentPage == slides.length - 1
                        ? strings.continueToSignIn
                        : strings.nextSlide,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeBadge extends StatelessWidget {
  const _SwipeBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.swipe_rounded, color: AppColors.deepTeal),
    );
  }
}
