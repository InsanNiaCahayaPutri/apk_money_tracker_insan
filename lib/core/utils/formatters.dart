import 'package:flutter/material.dart';
import 'package:apk_money_tracker_insan/core/models/finance_summary.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';

String formatCurrency(int amount) {
  final digits = amount.toString();
  final buffer = StringBuffer();

  for (var index = 0; index < digits.length; index++) {
    final reverseIndex = digits.length - index;
    buffer.write(digits[index]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write('.');
    }
  }

  return 'Rp $buffer';
}

String formatDateLabel(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

String formatShortDateLabel(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  return '${date.day} ${months[date.month - 1]}';
}

String initialsFor(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.length == 1) {
    return parts.first.substring(0, 1).toUpperCase();
  }
  return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
      .toUpperCase();
}

IconData iconForCategory(String category) {
  switch (category) {
    case 'Makan & Minum':
      return Icons.restaurant_rounded;
    case 'Transportasi':
      return Icons.train_rounded;
    case 'Belanja Rumah':
      return Icons.local_grocery_store_rounded;
    case 'Gaya Hidup':
      return Icons.spa_rounded;
    case 'Gaji':
      return Icons.wallet_rounded;
    case 'Freelance':
      return Icons.laptop_mac_rounded;
    case 'Bonus':
      return Icons.card_giftcard_rounded;
    case 'Saldo Awal':
      return Icons.flag_rounded;
    default:
      return Icons.payments_rounded;
  }
}

FinanceSummary buildSummary(List<TransactionEntry> transactions) {
  var income = 0;
  var expense = 0;

  for (final transaction in transactions) {
    if (transaction.isIncome) {
      income += transaction.amount;
    } else {
      expense += transaction.amount;
    }
  }

  final balance = income - expense;
  final savingsRate = income == 0 ? 0 : balance / income;

  return FinanceSummary(
    totalIncome: income,
    totalExpense: expense,
    balance: balance,
    savingsRate: savingsRate.clamp(0, 1).toDouble(),
  );
}

List<TransactionEntry> filterTransactions({
  required List<TransactionEntry> transactions,
  required String filter,
}) {
  if (filter == 'Semua') {
    return transactions;
  }
  if (filter == 'Income') {
    return transactions.where((tx) => tx.isIncome).toList();
  }
  if (filter == 'Expense') {
    return transactions.where((tx) => !tx.isIncome).toList();
  }
  return transactions.where((tx) => tx.category == filter).toList();
}
