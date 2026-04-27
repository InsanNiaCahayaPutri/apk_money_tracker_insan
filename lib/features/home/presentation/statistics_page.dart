import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/models/finance_summary.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class StatisticsPage extends ConsumerWidget {
  const StatisticsPage({super.key});

  static const periods = ['weekly', 'monthly', 'yearly'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
    final summary = buildSummary(appState.transactions);
    final hasTransactions = appState.transactions.isNotEmpty;
    final netCashflow = summary.totalIncome - summary.totalExpense;

    return AppCanvas(
      title: strings.isEnglish ? 'Financial Statistics' : 'Statistik Keuangan',
      subtitle: strings.isEnglish
          ? 'Personal finance summary'
          : 'Ringkasan keuangan pribadi',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.isEnglish
                      ? 'Active period report'
                      : 'Laporan periode aktif',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  children: periods.map((period) {
                    return FilterChipCard(
                      label: strings.periodLabel(period),
                      active: appState.periodFilter == period,
                      onTap: () => ref
                          .read(appStateProvider.notifier)
                          .setPeriodFilter(period),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                Text(
                  strings.isEnglish
                      ? 'Current net balance'
                      : 'Saldo bersih saat ini',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  hasTransactions
                      ? formatCurrency(summary.balance)
                      : (strings.isEnglish
                            ? 'No balance recorded yet'
                            : 'Belum ada saldo tercatat'),
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthSectionLabel(
                  strings.isEnglish ? 'Financial Summary' : 'Ringkasan Nominal',
                ),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.isEnglish ? 'Total income' : 'Total pemasukan',
                  value: hasTransactions
                      ? formatCurrency(summary.totalIncome)
                      : (strings.isEnglish ? 'No data yet' : 'Belum ada data'),
                  accentColor: const Color(0xFF004D40),
                ),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.isEnglish
                      ? 'Total expenses'
                      : 'Total pengeluaran',
                  value: hasTransactions
                      ? formatCurrency(summary.totalExpense)
                      : (strings.isEnglish ? 'No data yet' : 'Belum ada data'),
                  accentColor: const Color(0xFFEA6A45),
                ),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.isEnglish
                      ? 'Net cash flow'
                      : 'Arus kas bersih',
                  value: hasTransactions
                      ? formatCurrency(netCashflow)
                      : (strings.isEnglish ? 'No data yet' : 'Belum ada data'),
                  accentColor: netCashflow >= 0
                      ? const Color(0xFF004D40)
                      : const Color(0xFFEA6A45),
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
                      ? (strings.isEnglish
                            ? 'Savings rate ${(summary.savingsRate * 100).round()}% of total income in this period.'
                            : 'Tingkat tabungan ${(summary.savingsRate * 100).round()}% dari total pemasukan periode ini.')
                      : (strings.isEnglish
                            ? 'Charts and reports will activate automatically after the opening balance or first transaction is saved.'
                            : 'Grafik dan laporan akan aktif otomatis setelah saldo awal atau transaksi pertama disimpan.'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.isEnglish ? 'Cash flow chart' : 'Grafik arus kas',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                CashflowChart(transactions: appState.transactions),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: buildFinancialNotes(context, summary, hasTransactions),
            ),
          ),
        ],
      ),
    );
  }
}

class SummaryMetricCard extends StatelessWidget {
  const SummaryMetricCard({
    required this.label,
    required this.value,
    required this.accentColor,
    super.key,
  });

  final String label;
  final String value;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: accentColor,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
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
        height: 196,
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
                      const SizedBox(width: 10),
                      _ChartBar(
                        heightFactor: bar.expense,
                        color: const Color(0xFFEA6A45),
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

List<Widget> buildFinancialNotes(
  BuildContext context,
  FinanceSummary summary,
  bool hasTransactions,
) {
  final strings = context.strings;
  if (!hasTransactions) {
    return [
      Text(strings.isEnglish ? 'Period insights' : 'Insight periode ini'),
      const SizedBox(height: 12),
      Text(
        strings.isEnglish
            ? 'No transactions are available to analyze yet. Once the opening balance and first transaction are saved, this section will update automatically.'
            : 'Belum ada transaksi yang bisa dianalisis. Setelah saldo awal dan transaksi pertama disimpan, laporan akan terisi otomatis.',
      ),
    ];
  }

  final notes = <String>[
    strings.isEnglish
        ? 'Recorded income reached ${formatCurrency(summary.totalIncome)} and expenses reached ${formatCurrency(summary.totalExpense)} in the active period.'
        : 'Pemasukan tercatat ${formatCurrency(summary.totalIncome)} dan pengeluaran berada di ${formatCurrency(summary.totalExpense)} untuk periode aktif.',
    summary.balance >= 0
        ? (strings.isEnglish
              ? 'The balance is still in a safe zone. Expenses have not exceeded the recorded income.'
              : 'Saldo masih berada di zona aman. Pengeluaran belum melebihi total pemasukan yang sudah dicatat.')
        : (strings.isEnglish
              ? 'Expenses have exceeded income. Review the categories with the highest burden.'
              : 'Pengeluaran sudah melampaui pemasukan. Perlu evaluasi kategori dengan beban tertinggi.'),
    strings.isEnglish
        ? 'These insights refresh automatically whenever you add a new transaction.'
        : 'Insight ini akan berubah otomatis setiap kali kamu menambah transaksi baru.',
  ];

  return [
    Text(strings.isEnglish ? 'Period insights' : 'Insight periode ini'),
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
