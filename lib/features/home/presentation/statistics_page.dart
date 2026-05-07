import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/models/finance_summary.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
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
                        Icons.calendar_view_week_rounded,
                        color: AppColors.deepTeal,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        strings.isEnglish
                            ? 'Active period report'
                            : 'Laporan periode aktif',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ],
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
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: panelAltColor(context),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _PeriodDetail(
                          label: strings.isEnglish ? 'Income side' : 'Sisi masuk',
                          value: formatCurrency(summary.totalIncome),
                          accent: AppColors.deepTeal,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _PeriodDetail(
                          label: strings.isEnglish ? 'Expense side' : 'Sisi keluar',
                          value: formatCurrency(summary.totalExpense),
                          accent: AppColors.coral,
                        ),
                      ),
                    ],
                  ),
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
                  label: strings.isEnglish ? 'Income recorded' : 'Pemasukan tercatat',
                  value: hasTransactions
                      ? formatCurrency(summary.totalIncome)
                      : (strings.isEnglish ? 'No data yet' : 'Belum ada data'),
                  accentColor: const Color(0xFF004D40),
                ),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.isEnglish
                      ? 'Expense recorded'
                      : 'Pengeluaran tercatat',
                  value: hasTransactions
                      ? formatCurrency(summary.totalExpense)
                      : (strings.isEnglish ? 'No data yet' : 'Belum ada data'),
                  accentColor: const Color(0xFFEA6A45),
                ),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.isEnglish
                      ? 'Net result'
                      : 'Hasil bersih',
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
              children: [
                Text(
                  strings.isEnglish
                      ? 'Financial report'
                      : 'Laporan keuangan',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 14),
                if (!hasTransactions)
                  _InsightEmptyState(
                    message: strings.isEnglish
                        ? 'Financial report cards will appear after you save the first balance or transaction.'
                        : 'Kartu laporan keuangan akan muncul setelah saldo awal atau transaksi pertama disimpan.',
                  )
                else
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      strings.isEnglish
                                          ? 'PDF export can be connected here when report files are ready.'
                                          : 'Ekspor PDF bisa dihubungkan di sini saat file laporan sudah disiapkan.',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.picture_as_pdf_rounded),
                              label: const Text('PDF'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      strings.isEnglish
                                          ? 'CSV export can be connected here when transaction data is prepared.'
                                          : 'Ekspor CSV bisa dihubungkan di sini saat data transaksi sudah disiapkan.',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.table_view_rounded),
                              label: const Text('CSV'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      FinancialReportCard(
                        title: strings.isEnglish
                            ? 'Balance position'
                            : 'Posisi saldo',
                        subtitle: strings.isEnglish
                            ? 'Shows the final position based on recorded money in this session.'
                            : 'Menampilkan posisi akhir berdasarkan uang yang tercatat pada sesi ini.',
                        icon: Icons.account_balance_wallet_rounded,
                        accent: AppColors.deepTeal,
                        value: formatCurrency(summary.balance),
                      ),
                      const SizedBox(height: 12),
                      FinancialReportCard(
                        title: strings.isEnglish
                            ? 'Operational inflow'
                            : 'Arus masuk operasional',
                        subtitle: strings.isEnglish
                            ? 'Highlights all income movement collected from transaction entries.'
                            : 'Menyorot seluruh pergerakan pemasukan dari entri transaksi.',
                        icon: Icons.south_west_rounded,
                        accent: AppColors.mintStrong,
                        value: formatCurrency(summary.totalIncome),
                      ),
                      const SizedBox(height: 12),
                      FinancialReportCard(
                        title: strings.isEnglish
                            ? 'Operational outflow'
                            : 'Arus keluar operasional',
                        subtitle: strings.isEnglish
                            ? 'Highlights all spending movement that reduced the available balance.'
                            : 'Menyorot seluruh pergerakan pengeluaran yang mengurangi saldo tersedia.',
                        icon: Icons.north_east_rounded,
                        accent: AppColors.coral,
                        value: formatCurrency(summary.totalExpense),
                      ),
                    ],
                  ),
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

class _PeriodDetail extends StatelessWidget {
  const _PeriodDetail({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: panelColor(context),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class FinancialReportCard extends StatelessWidget {
  const FinancialReportCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.value,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: accent),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(subtitle),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: accent,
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
        height: 220,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: panelAltColor(context),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            context.strings.isEnglish
                ? 'No chart data yet. Save your opening balance or first transaction so the cash flow chart can start reading your activity.'
                : 'Belum ada data grafik. Simpan saldo awal atau transaksi pertama supaya grafik arus kas mulai membaca aktivitas keuanganmu.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _ChartLegend(
                label: context.strings.isEnglish ? 'Income' : 'Pemasukan',
                color: AppColors.deepTeal,
              ),
              _ChartLegend(
                label: context.strings.isEnglish ? 'Expense' : 'Pengeluaran',
                color: AppColors.coral,
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 188,
            child: CustomPaint(
              painter: _CashflowChartPainter(
                incomePoints: chartBars.map((bar) => bar.income).toList(),
                expensePoints: chartBars.map((bar) => bar.expense).toList(),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: chartBars.map((bar) {
              return Expanded(
                child: Text(
                  bar.label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.72),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _CashflowChartPainter extends CustomPainter {
  _CashflowChartPainter({
    required this.incomePoints,
    required this.expensePoints,
  });

  final List<double> incomePoints;
  final List<double> expensePoints;

  @override
  void paint(Canvas canvas, Size size) {
    const topPadding = 16.0;
    const bottomPadding = 18.0;
    final chartHeight = size.height - topPadding - bottomPadding;
    final chartWidth = size.width;

    final gridPaint = Paint()
      ..color = const Color(0x14000000)
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final y = topPadding + (chartHeight / 3) * i;
      canvas.drawLine(Offset(0, y), Offset(chartWidth, y), gridPaint);
    }

    _drawSeries(
      canvas: canvas,
      size: size,
      points: incomePoints,
      color: AppColors.deepTeal,
      fillColor: AppColors.mint.withValues(alpha: 0.18),
      topPadding: topPadding,
      bottomPadding: bottomPadding,
    );
    _drawSeries(
      canvas: canvas,
      size: size,
      points: expensePoints,
      color: AppColors.coral,
      fillColor: const Color(0xFFFFE2D9),
      topPadding: topPadding,
      bottomPadding: bottomPadding,
    );
  }

  void _drawSeries({
    required Canvas canvas,
    required Size size,
    required List<double> points,
    required Color color,
    required Color fillColor,
    required double topPadding,
    required double bottomPadding,
  }) {
    if (points.isEmpty) {
      return;
    }

    final chartHeight = size.height - topPadding - bottomPadding;
    final chartWidth = size.width;
    final spacing = points.length == 1 ? 0.0 : chartWidth / (points.length - 1);
    final offsets = <Offset>[];

    for (var i = 0; i < points.length; i++) {
      final x = points.length == 1 ? chartWidth / 2 : spacing * i;
      final y = topPadding + chartHeight - (chartHeight * points[i]);
      offsets.add(Offset(x, y));
    }

    final linePath = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (final point in offsets.skip(1)) {
      linePath.lineTo(point.dx, point.dy);
    }

    final fillPath = Path.from(linePath)
      ..lineTo(offsets.last.dx, size.height - bottomPadding)
      ..lineTo(offsets.first.dx, size.height - bottomPadding)
      ..close();

    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(linePath, linePaint);

    final pointPaint = Paint()..color = color;
    final pointInnerPaint = Paint()..color = Colors.white;
    for (final point in offsets) {
      canvas.drawCircle(point, 5, pointPaint);
      canvas.drawCircle(point, 2.3, pointInnerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CashflowChartPainter oldDelegate) {
    return oldDelegate.incomePoints != incomePoints ||
        oldDelegate.expensePoints != expensePoints;
  }
}

class _ChartLegend extends StatelessWidget {
  const _ChartLegend({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 128),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: panelColor(context),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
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
      Text(
        strings.isEnglish ? 'Period insights' : 'Insight periode ini',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: 12),
      _InsightEmptyState(
        message: strings.isEnglish
            ? 'No transactions are available to analyze yet. Once the opening balance and first transaction are saved, this section will update automatically.'
            : 'Belum ada transaksi yang bisa dianalisis. Setelah saldo awal dan transaksi pertama disimpan, insight akan terisi otomatis.',
      ),
    ];
  }

  final noteCards = <({IconData icon, String title, String body, Color color})>[
    (
      icon: Icons.trending_up_rounded,
      title: strings.isEnglish ? 'Cash flow summary' : 'Ringkasan arus kas',
      body: strings.isEnglish
          ? 'Income reached ${formatCurrency(summary.totalIncome)} while expenses stayed at ${formatCurrency(summary.totalExpense)} in the active period.'
          : 'Pemasukan mencapai ${formatCurrency(summary.totalIncome)} sementara pengeluaran berada di ${formatCurrency(summary.totalExpense)} pada periode aktif.',
      color: AppColors.deepTeal,
    ),
    (
      icon: summary.balance >= 0
          ? Icons.verified_rounded
          : Icons.warning_amber_rounded,
      title: strings.isEnglish ? 'Balance condition' : 'Kondisi saldo',
      body: summary.balance >= 0
        ? (strings.isEnglish
              ? 'Your balance is still in a healthy zone because spending has not passed the recorded income.'
              : 'Saldo masih berada di zona aman. Pengeluaran belum melebihi total pemasukan yang sudah dicatat.')
        : (strings.isEnglish
              ? 'Expenses have exceeded income. Review the categories with the biggest pressure first.'
              : 'Pengeluaran sudah melampaui pemasukan. Perlu evaluasi kategori dengan beban tertinggi.'),
      color: summary.balance >= 0 ? AppColors.mintStrong : AppColors.coral,
    ),
    (
      icon: Icons.autorenew_rounded,
      title: strings.isEnglish ? 'Update behavior' : 'Pembaruan insight',
      body: strings.isEnglish
          ? 'These insights refresh automatically whenever a new transaction is added to your journal.'
          : 'Insight ini akan berubah otomatis setiap kali ada transaksi baru yang masuk ke jurnal.',
      color: const Color(0xFF6BBF59),
    ),
  ];

  return [
    Text(
      strings.isEnglish ? 'Period insights' : 'Insight periode ini',
      style: Theme.of(context).textTheme.titleLarge,
    ),
    const SizedBox(height: 14),
    for (var index = 0; index < noteCards.length; index++) ...[
      _InsightCard(
        icon: noteCards[index].icon,
        title: noteCards[index].title,
        body: noteCards[index].body,
        color: noteCards[index].color,
      ),
      if (index != noteCards.length - 1) const SizedBox(height: 12),
    ],
  ];
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  body,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.55,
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

class _InsightEmptyState extends StatelessWidget {
  const _InsightEmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.55),
      ),
    );
  }
}

List<
  ({
    String label,
    double income,
    double expense,
    int incomeValue,
    int expenseValue,
  })
>
buildCashflowBars(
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
          incomeValue: item.value.income,
          expenseValue: item.value.expense,
        ),
      )
      .toList();
}
