import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class StatisticsPage extends ConsumerWidget {
  const StatisticsPage({super.key});

  static const periods = ['Mingguan', 'Bulanan', 'Tahunan'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final summary = buildSummary(appState.transactions);

    return AppCanvas(
      title: 'Statistik & Laporan',
      subtitle: 'Ringkasan keuangan pribadi',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Laporan periode aktif',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  children: periods.map((period) {
                    return FilterChipCard(
                      label: period,
                      active: appState.periodFilter == period,
                      onTap: () => ref
                          .read(appStateProvider.notifier)
                          .setPeriodFilter(period),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                Text(
                  'Saldo bersih saat ini',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  formatCurrency(summary.balance),
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Laporan arus kas',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 14),
                ReportRow(
                  label: 'Total pemasukan',
                  value: formatCurrency(summary.totalIncome),
                  valueColor: const Color(0xFF004D40),
                ),
                const SizedBox(height: 10),
                ReportRow(
                  label: 'Total pengeluaran',
                  value: formatCurrency(summary.totalExpense),
                  valueColor: const Color(0xFFFF7043),
                ),
                const SizedBox(height: 10),
                ReportRow(
                  label: 'Sisa saldo',
                  value: formatCurrency(summary.balance),
                  valueColor: const Color(0xFF1B1C1A),
                ),
                const SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: summary.savingsRate,
                    minHeight: 14,
                    backgroundColor: const Color(0xFFFFDBD0),
                    color: const Color(0xFF004D40),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Tingkat tabungan ${(summary.savingsRate * 100).round()}% dari total pemasukan periode ini.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Catatan laporan keuangan'),
                SizedBox(height: 12),
                Text(
                  '- Pengeluaran terbesar bulan ini masih berada di kategori makan dan kebutuhan rumah.',
                ),
                SizedBox(height: 6),
                Text(
                  '- Pemasukan tambahan dari freelance membantu menjaga arus kas tetap aman.',
                ),
                SizedBox(height: 6),
                Text(
                  '- Jika pola saat ini konsisten, target tabungan bulanan masih dalam jalur yang sehat.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ReportRow extends StatelessWidget {
  const ReportRow({
    required this.label,
    required this.value,
    required this.valueColor,
    super.key,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label)),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: valueColor,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
