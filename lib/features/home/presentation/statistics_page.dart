import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/models/finance_summary.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class StatisticsPage extends ConsumerWidget {
  const StatisticsPage({super.key});

  static const periods = ['Mingguan', 'Bulanan', 'Tahunan'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final summary = buildSummary(appState.transactions);
    final hasTransactions = appState.transactions.isNotEmpty;
    final netCashflow = summary.totalIncome - summary.totalExpense;

    return AppCanvas(
      title: 'Statistik Keuangan',
      subtitle: 'Ringkasan keuangan pribadi',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: panelColor(context),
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
                  hasTransactions
                      ? formatCurrency(summary.balance)
                      : 'Belum ada saldo tercatat',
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
              color: panelColor(context),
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
                  value: hasTransactions
                      ? formatCurrency(summary.totalIncome)
                      : 'Belum ada data',
                  valueColor: const Color(0xFF004D40),
                ),
                const SizedBox(height: 10),
                ReportRow(
                  label: 'Total pengeluaran',
                  value: hasTransactions
                      ? formatCurrency(summary.totalExpense)
                      : 'Belum ada data',
                  valueColor: const Color(0xFFFF7043),
                ),
                const SizedBox(height: 10),
                ReportRow(
                  label: 'Arus kas bersih',
                  value: hasTransactions
                      ? formatCurrency(netCashflow)
                      : 'Belum ada data',
                  valueColor: netCashflow >= 0
                      ? const Color(0xFF004D40)
                      : const Color(0xFFFF7043),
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
                  hasTransactions
                      ? 'Tingkat tabungan ${(summary.savingsRate * 100).round()}% dari total pemasukan periode ini.'
                      : 'Grafik dan laporan akan aktif otomatis setelah saldo awal atau transaksi pertama disimpan.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: panelColor(context),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Grafik arus kas',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                CashflowChart(transactions: appState.transactions),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: panelColor(context),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: buildFinancialNotes(summary, hasTransactions),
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

class CashflowChart extends StatelessWidget {
  const CashflowChart({required this.transactions, super.key});

  final List<TransactionEntry> transactions;

  @override
  Widget build(BuildContext context) {
    final chartBars = buildCashflowBars(transactions);

    if (chartBars.isEmpty) {
      return Container(
        height: 180,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: panelAltColor(context),
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Text(
          'Belum ada data grafik. Simpan saldo awal atau transaksi agar statistik mulai terbaca.',
          textAlign: TextAlign.center,
        ),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: chartBars.map((bar) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              children: [
                SizedBox(
                  height: 160,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ChartBar(
                        heightFactor: bar.income,
                        color: const Color(0xFF004D40),
                      ),
                      const SizedBox(width: 8),
                      _ChartBar(
                        heightFactor: bar.expense,
                        color: const Color(0xFFFF7043),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(bar.label),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ChartBar extends StatelessWidget {
  const _ChartBar({required this.heightFactor, required this.color});

  final double heightFactor;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 128 * heightFactor,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

List<Widget> buildFinancialNotes(FinanceSummary summary, bool hasTransactions) {
  if (!hasTransactions) {
    return const [
      Text('Catatan laporan keuangan'),
      SizedBox(height: 12),
      Text(
        '- Belum ada transaksi yang bisa dianalisis. Setelah saldo awal dan transaksi pertama disimpan, laporan akan terisi otomatis.',
      ),
    ];
  }

  final notes = <String>[
    '- Pemasukan tercatat ${formatCurrency(summary.totalIncome)} dan pengeluaran berada di ${formatCurrency(summary.totalExpense)} untuk periode aktif.',
    summary.balance >= 0
        ? '- Saldo masih berada di zona aman. Pengeluaran belum melebihi total pemasukan yang sudah dicatat.'
        : '- Pengeluaran sudah melampaui pemasukan. Perlu evaluasi kategori dengan beban tertinggi.',
    '- Laporan ini akan terus berubah otomatis setiap kali kamu menambah transaksi baru.',
  ];

  return [
    const Text('Catatan laporan keuangan'),
    const SizedBox(height: 12),
    for (var index = 0; index < notes.length; index++) ...[
      Text(notes[index]),
      if (index != notes.length - 1) const SizedBox(height: 6),
    ],
  ];
}

List<({String label, double income, double expense})> buildCashflowBars(
  List<TransactionEntry> transactions,
) {
  if (transactions.isEmpty) {
    return const [];
  }

  final entries = [...transactions];
  entries.sort((a, b) => a.date.compareTo(b.date));
  final grouped = <String, ({int income, int expense})>{};

  for (final entry in entries) {
    final label = formatShortDateLabel(entry.date);
    final current = grouped[label] ?? (income: 0, expense: 0);
    grouped[label] = entry.isIncome
        ? (income: current.income + entry.amount, expense: current.expense)
        : (income: current.income, expense: current.expense + entry.amount);
  }

  final recent = grouped.entries.toList();
  final sliced = recent.length > 5 ? recent.sublist(recent.length - 5) : recent;
  var maxValue = 0;
  for (final item in sliced) {
    if (item.value.income > maxValue) {
      maxValue = item.value.income;
    }
    if (item.value.expense > maxValue) {
      maxValue = item.value.expense;
    }
  }

  if (maxValue == 0) {
    maxValue = 1;
  }

  return sliced
      .map(
        (item) => (
          label: item.key,
          income: item.value.income / maxValue,
          expense: item.value.expense / maxValue,
        ),
      )
      .toList();
}
