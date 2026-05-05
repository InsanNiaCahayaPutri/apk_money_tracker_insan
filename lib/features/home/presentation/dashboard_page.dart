import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
    final summary = buildSummary(appState.transactions);
    final recentTransactions = appState.transactions.take(4).toList();
    final currentDateLabel = formatLongDateLabel(
      DateTime.now(),
      languageCode: strings.languageCode,
    );

    return AppCanvas(
      title: strings.isEnglish ? 'Financial Overview' : 'Ringkasan Keuangan',
      subtitle: currentDateLabel,
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BalanceHeroCard(summary: summary),
          const SizedBox(height: 24),
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthSectionLabel(
                  strings.isEnglish
                      ? 'Access Recording & Reports'
                      : 'Akses Pencatatan & Laporan',
                ),
                const SizedBox(height: 14),
                QuickActionCard(
                  title: strings.isEnglish
                      ? 'Add transaction'
                      : 'Tambah transaksi',
                  subtitle: strings.isEnglish
                      ? 'Open the transaction form to record income or expenses in one place.'
                      : 'Buka form transaksi untuk mencatat pemasukan atau pengeluaran dalam satu tempat.',
                  icon: Icons.south_west_rounded,
                  color: const Color(0xFFA2CFCB),
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(1),
                ),
                const SizedBox(height: 14),
                QuickActionCard(
                  title: strings.isEnglish
                      ? 'Open statistics'
                      : 'Buka statistik',
                  subtitle: strings.isEnglish
                      ? 'View cash flow charts and financial summaries without searching through menus.'
                      : 'Lihat grafik arus kas dan ringkasan laporan keuangan tanpa mencari menu lain.',
                  icon: Icons.bar_chart_rounded,
                  color: const Color(0xFFFFDBD0),
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionTitle(
            title: strings.isEnglish
                ? 'Recent transactions'
                : 'Transaksi terbaru',
            actionLabel: strings.isEnglish ? 'Open journal' : 'Buka jurnal',
            onTap: () => ref.read(appStateProvider.notifier).setCurrentIndex(2),
          ),
          const SizedBox(height: 12),
          if (recentTransactions.isEmpty)
            SectionPanel(
              padding: const EdgeInsets.all(20),
              child: Text(
                strings.isEnglish
                    ? 'No transactions yet. Add your first transaction so the dashboard starts calculating automatically.'
                    : 'Belum ada transaksi. Tambahkan transaksi pertamamu supaya dashboard mulai menghitung otomatis.',
              ),
            ),
          ...recentTransactions.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TransactionTile(
                entry: entry,
                onEdit: () async {
                  await showTransactionEditorSheet(
                    context: context,
                    entry: entry,
                    onSave: (updatedEntry) {
                      ref
                          .read(appStateProvider.notifier)
                          .updateTransaction(updatedEntry);
                    },
                  );
                },
                onDelete: () {
                  ref
                      .read(appStateProvider.notifier)
                      .deleteTransaction(entry.id);
                },
              ),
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
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.58),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: const Color(0xFF1B1C1A)),
            ),
            const SizedBox(height: 18),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}
