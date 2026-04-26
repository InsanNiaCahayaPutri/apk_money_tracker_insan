import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final summary = buildSummary(appState.transactions);
    final recentTransactions = appState.transactions.take(4).toList();

    return AppCanvas(
      title: 'Ringkasan Keuangan',
      subtitle: 'Minggu, 26 April 2026',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BalanceHeroCard(summary: summary),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  title: 'Tambah pemasukan',
                  subtitle: 'Catat gaji, bonus, atau project',
                  icon: Icons.south_west_rounded,
                  color: const Color(0xFFA2CFCB),
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(1),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: QuickActionCard(
                  title: 'Lihat laporan',
                  subtitle: 'Buka statistik dan laporan keuangan',
                  icon: Icons.bar_chart_rounded,
                  color: const Color(0xFFFFDBD0),
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionTitle(
            title: 'Transaksi terbaru',
            actionLabel: 'Buka jurnal',
            onTap: () => ref.read(appStateProvider.notifier).setCurrentIndex(2),
          ),
          const SizedBox(height: 12),
          if (recentTransactions.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: panelColor(context),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                'Belum ada transaksi. Tambahkan transaksi pertamamu supaya dashboard mulai menghitung otomatis.',
              ),
            ),
          ...recentTransactions.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TransactionTile(entry: entry),
            ),
          ),
        ],
      ),
    );
  }
}

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFF1B1C1A)),
            const SizedBox(height: 20),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}
