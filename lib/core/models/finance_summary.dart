class FinanceSummary {
  const FinanceSummary({
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
    required this.savingsRate,
  });

  final int totalIncome;
  final int totalExpense;
  final int balance;
  final double savingsRate;
}
