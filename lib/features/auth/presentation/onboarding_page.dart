import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDFBF7), Color(0xFFF3EEE7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Align(
                      alignment: Alignment.topRight,
                      child: BadgePill(
                        label: 'PENCATATAN KEUANGAN HARIAN',
                        color: Colors.white,
                        foreground: Color(0xFF004D40),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const HeroPanel(),
                    const SizedBox(height: 28),
                    Text(
                      'Atur uang harianmu dengan cara yang lebih tenang.',
                      style: theme.textTheme.displayMedium?.copyWith(
                        height: 1.06,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Insan Money Tracker membantu kamu mencatat pemasukan, memonitor pengeluaran, dan membaca laporan keuangan pribadi tanpa ribet seperti spreadsheet manual.',
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                    ),
                    const SizedBox(height: 22),
                    const FeatureRow(
                      icon: Icons.task_alt_rounded,
                      title: 'Catat transaksi secepat mungkin',
                      subtitle:
                          'Pengeluaran harian, top up, gaji, bonus, sampai project freelance.',
                    ),
                    const SizedBox(height: 12),
                    const FeatureRow(
                      icon: Icons.pie_chart_rounded,
                      title: 'Lihat statistik dan laporan',
                      subtitle:
                          'Pantau arus kas, kategori terbesar, dan ringkasan bulanan dalam satu aplikasi.',
                    ),
                    const SizedBox(height: 28),
                    FilledButton(
                      onPressed: () => ref
                          .read(appStateProvider.notifier)
                          .completeOnboarding(),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(58),
                      ),
                      child: const Text('Mulai dan pilih metode masuk'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FeatureRow extends StatelessWidget {
  const FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF3EEE7),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: const Color(0xFF004D40)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(subtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
