import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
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

  static const _slides = [
    (
      title: 'Catat uang masuk dan keluar tanpa ribet.',
      body:
          'Mulai dari kebutuhan harian, gaji, bonus, sampai pemasukan freelance. Semua transaksi tersusun rapi di satu aplikasi.',
      badge: 'TRANSAKSI HARIAN',
    ),
    (
      title: 'Lihat statistik yang benar-benar membantu.',
      body:
          'Pantau arus kas, kebiasaan belanja, dan laporan keuangan pribadi dengan tampilan yang ringan dan mudah dibaca.',
      badge: 'STATISTIK & LAPORAN',
    ),
    (
      title: 'Mulai dari saldo awal yang sesuai kondisi kamu.',
      body:
          'Setelah masuk atau daftar, kamu bisa atur saldo awal supaya dashboard dan laporan langsung menghitung dari angka nyata.',
      badge: 'SETUP PERTAMA',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentPage];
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
                    itemCount: _slides.length,
                    itemBuilder: (context, index) {
                      final item = _slides[index];
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const HeroPanel(),
                            const SizedBox(height: 28),
                            Text(
                              item.title,
                              style: theme.textTheme.displayMedium?.copyWith(
                                height: 1.06,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              item.body,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                height: 1.55,
                              ),
                            ),
                            const SizedBox(height: 22),
                            Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: panelColor(context),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: panelAltColor(context),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(
                                      Icons.swipe_rounded,
                                      color: AppColors.deepTeal,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  const Expanded(
                                    child: Text(
                                      'Geser ke kiri atau kanan untuk melihat ringkasan fitur sebelum mulai masuk ke aplikasi.',
                                    ),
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
                  children: List.generate(_slides.length, (index) {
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
                    if (_currentPage < _slides.length - 1) {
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
                    _currentPage == _slides.length - 1
                        ? 'Lanjut ke metode masuk'
                        : 'Lanjut slide berikutnya',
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
