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
      title: strings.statisticsTitle,
      subtitle: strings.statisticsSubtitle,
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
                        strings.tr('stats_active_period_report'),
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
                  strings.tr('stats_current_net_balance'),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  hasTransactions
                      ? formatCurrency(summary.balance)
                      : strings.tr('stats_no_balance_recorded'),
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
                          label: strings.tr('stats_income_side'),
                          value: formatCurrency(summary.totalIncome),
                          accent: AppColors.deepTeal,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _PeriodDetail(
                          label: strings.tr('stats_expense_side'),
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
                AuthSectionLabel(strings.tr('stats_financial_summary')),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.tr('stats_income_recorded'),
                  value: hasTransactions
                      ? formatCurrency(summary.totalIncome)
                      : strings.tr('common_no_data'),
                  accentColor: const Color(0xFF004D40),
                ),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.tr('stats_expense_recorded'),
                  value: hasTransactions
                      ? formatCurrency(summary.totalExpense)
                      : strings.tr('common_no_data'),
                  accentColor: const Color(0xFFEA6A45),
                ),
                const SizedBox(height: 14),
                SummaryMetricCard(
                  label: strings.tr('stats_net_result'),
                  value: hasTransactions
                      ? formatCurrency(netCashflow)
                      : strings.tr('common_no_data'),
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
                      ? '${strings.tr('stats_savings_rate_prefix')} ${(summary.savingsRate * 100).round()}% ${strings.tr('stats_savings_rate_suffix')}'
                      : strings.tr('stats_chart_report_activation'),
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
                  strings.tr('stats_cash_flow_chart'),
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
                  strings.tr('stats_financial_report'),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 14),
                if (!hasTransactions)
                  _InsightEmptyState(
                    message: strings.tr('stats_report_cards_empty'),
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
                                      strings.tr('stats_pdf_export_feedback'),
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
                                      strings.tr('stats_csv_export_feedback'),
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
                        title: strings.tr('stats_balance_position'),
                        subtitle: strings.tr('stats_balance_position_subtitle'),
                        icon: Icons.account_balance_wallet_rounded,
                        accent: AppColors.deepTeal,
                        value: formatCurrency(summary.balance),
                      ),
                      const SizedBox(height: 12),
                      FinancialReportCard(
                        title: strings.tr('stats_operational_inflow'),
                        subtitle: strings.tr('stats_operational_inflow_subtitle'),
                        icon: Icons.south_west_rounded,
                        accent: AppColors.mintStrong,
                        value: formatCurrency(summary.totalIncome),
                      ),
                      const SizedBox(height: 12),
                      FinancialReportCard(
                        title: strings.tr('stats_operational_outflow'),
                        subtitle: strings.tr('stats_operational_outflow_subtitle'),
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
            context.strings.tr('stats_no_chart_data'),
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
                label: context.strings.filterLabel('income'),
                color: AppColors.deepTeal,
              ),
              _ChartLegend(
                label: context.strings.filterLabel('expense'),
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
        strings.tr('stats_period_insights'),
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: 12),
      _InsightEmptyState(
        message: strings.tr('stats_no_transactions_insight'),
      ),
    ];
  }

  final noteCards = <({IconData icon, String title, String body, Color color})>[
    (
      icon: Icons.trending_up_rounded,
      title: strings.tr('stats_cash_flow_summary'),
      body:
          '${strings.tr('stats_cash_flow_summary_prefix')} ${formatCurrency(summary.totalIncome)} ${strings.tr('stats_cash_flow_summary_middle')} ${formatCurrency(summary.totalExpense)} ${strings.tr('stats_cash_flow_summary_suffix')}',
      color: AppColors.deepTeal,
    ),
    (
      icon: summary.balance >= 0
          ? Icons.verified_rounded
          : Icons.warning_amber_rounded,
      title: strings.tr('stats_balance_condition'),
      body: summary.balance >= 0
        ? strings.tr('stats_balance_condition_positive')
        : strings.tr('stats_balance_condition_negative'),
      color: summary.balance >= 0 ? AppColors.mintStrong : AppColors.coral,
    ),
    (
      icon: Icons.autorenew_rounded,
      title: strings.tr('stats_update_behavior'),
      body: strings.tr('stats_update_behavior_body'),
      color: const Color(0xFF6BBF59),
    ),
  ];

  return [
    Text(
      strings.tr('stats_period_insights'),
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
