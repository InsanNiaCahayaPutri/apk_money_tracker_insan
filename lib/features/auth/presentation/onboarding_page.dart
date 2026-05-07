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
        metric: '24/7',
        metricLabel: strings.isEnglish ? 'Daily records' : 'Catatan harian',
        icon: Icons.wallet_rounded,
      ),
      (
        title: strings.onboardingTitleTwo,
        body: strings.onboardingBodyTwo,
        badge: strings.onboardingStatsBadge,
        metric: '4.8',
        metricLabel: strings.isEnglish ? 'Money view' : 'Kontrol uang',
        icon: Icons.bar_chart_rounded,
      ),
      (
        title: strings.onboardingTitleThree,
        body: strings.onboardingBodyThree,
        badge: strings.onboardingSetupBadge,
        metric: '1x',
        metricLabel: strings.isEnglish ? 'Opening setup' : 'Setup awal',
        icon: Icons.flag_rounded,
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
                Row(
                  children: [
                    BadgePill(
                      label: 'SanMoney Tracker',
                      color: panelColor(context),
                      foreground: AppColors.deepTeal,
                    ),
                    const Spacer(),
                    BadgePill(
                      label: slide.badge,
                      color: panelAltColor(context),
                      foreground: AppColors.deepTeal,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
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
                            _OnboardingHero(
                              title: item.title,
                              body: item.body,
                              metric: item.metric,
                              metricLabel: item.metricLabel,
                              icon: item.icon,
                            ),
                            const SizedBox(height: 28),
                            _OnboardingInfoCard(
                              currentPage: index,
                              totalPages: slides.length,
                              title: strings.onboardingCardTitle,
                              highlight: strings.onboardingCardHighlight,
                              hint: strings.onboardingCardHint,
                              swipeHint: strings.onboardingSwipeHint,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    ...List.generate(slides.length, (index) {
                      final active = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8),
                        width: active ? 30 : 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.deepTeal
                              : AppColors.mintStrong,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                    const Spacer(),
                    Text(
                      '0${_currentPage + 1}/0${slides.length}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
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

class _OnboardingHero extends StatelessWidget {
  const _OnboardingHero({
    required this.title,
    required this.body,
    required this.metric,
    required this.metricLabel,
    required this.icon,
  });

  final String title;
  final String body;
  final String metric;
  final String metricLabel;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(38),
        gradient: const LinearGradient(
          colors: [AppColors.deepTealDark, AppColors.deepTeal, AppColors.deepTealSoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepTeal.withValues(alpha: 0.22),
            blurRadius: 30,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Icon(icon, color: Colors.white),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        title,
                        style: theme.textTheme.displaySmall?.copyWith(
                          color: Colors.white,
                          height: 1.08,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        body,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withValues(alpha: 0.84),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              SizedBox(
                width: 112,
                child: Column(
                  children: [
                    _StatBadge(
                      value: metric,
                      label: metricLabel,
                    ),
                    const SizedBox(height: 12),
                    _MiniBadge(
                      title: context.strings.isEnglish ? 'Fast input' : 'Input cepat',
                      icon: Icons.bolt_rounded,
                    ),
                    const SizedBox(height: 12),
                    _MiniBadge(
                      title: context.strings.isEnglish ? 'Clean view' : 'Tampilan rapi',
                      icon: Icons.auto_awesome_rounded,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                const Icon(Icons.swipe_rounded, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    context.strings.isEnglish
                        ? 'Swipe to preview the next experience before you sign in.'
                        : 'Geser untuk melihat pengalaman berikutnya sebelum masuk.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.84),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  const _StatBadge({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.82),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(height: 10),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.84),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingInfoCard extends StatelessWidget {
  const _OnboardingInfoCard({
    required this.currentPage,
    required this.totalPages,
    required this.title,
    required this.highlight,
    required this.hint,
    required this.swipeHint,
  });

  final int currentPage;
  final int totalPages;
  final String title;
  final String highlight;
  final String hint;
  final String swipeHint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: panelAltColor(context),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.tips_and_updates_rounded,
                  color: AppColors.deepTeal,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      '0${currentPage + 1}/0$totalPages',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _OnboardingPoint(
            icon: Icons.check_circle_rounded,
            text: highlight,
          ),
          const SizedBox(height: 12),
          _OnboardingPoint(
            icon: Icons.auto_graph_rounded,
            text: hint,
          ),
          const SizedBox(height: 16),
          Text(
            swipeHint,
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPoint extends StatelessWidget {
  const _OnboardingPoint({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.deepTeal),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
