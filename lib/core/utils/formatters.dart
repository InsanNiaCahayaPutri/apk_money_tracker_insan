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

String formatDateLabel(DateTime date, {String languageCode = 'id'}) {
  final months = languageCode == 'en'
      ? const [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ]
      : const [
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

String formatShortDateLabel(DateTime date, {String languageCode = 'id'}) {
  final months = languageCode == 'en'
      ? const [
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May',
          'Jun',
          'Jul',
          'Aug',
          'Sep',
          'Oct',
          'Nov',
          'Dec',
        ]
      : const [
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

String formatLongDateLabel(DateTime date, {String languageCode = 'id'}) {
  final weekdays = languageCode == 'en'
      ? const [
          'Monday',
          'Tuesday',
          'Wednesday',
          'Thursday',
          'Friday',
          'Saturday',
          'Sunday',
        ]
      : const [
          'Senin',
          'Selasa',
          'Rabu',
          'Kamis',
          'Jumat',
          'Sabtu',
          'Minggu',
        ];
  final months = languageCode == 'en'
      ? const [
          'January',
          'February',
          'March',
          'April',
          'May',
          'June',
          'July',
          'August',
          'September',
          'October',
          'November',
          'December',
        ]
      : const [
          'Januari',
          'Februari',
          'Maret',
          'April',
          'Mei',
          'Juni',
          'Juli',
          'Agustus',
          'September',
          'Oktober',
          'November',
          'Desember',
        ];
  return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]} ${date.year}';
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
    case 'food':
      return Icons.restaurant_rounded;
    case 'transport':
      return Icons.train_rounded;
    case 'groceries':
      return Icons.local_grocery_store_rounded;
    case 'lifestyle':
      return Icons.spa_rounded;
    case 'bills':
      return Icons.receipt_rounded;
    case 'shopping':
      return Icons.shopping_bag_rounded;
    case 'health':
      return Icons.favorite_rounded;
    case 'education':
      return Icons.school_rounded;
    case 'entertainment':
      return Icons.movie_rounded;
    case 'salary':
      return Icons.wallet_rounded;
    case 'freelance':
      return Icons.laptop_mac_rounded;
    case 'bonus':
      return Icons.card_giftcard_rounded;
    case 'investment':
      return Icons.trending_up_rounded;
    case 'gift':
      return Icons.redeem_rounded;
    case 'opening_balance':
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
  if (filter == 'all') {
    return transactions;
  }
  if (filter == 'income') {
    return transactions.where((tx) => tx.isIncome).toList();
  }
  if (filter == 'expense') {
    return transactions.where((tx) => !tx.isIncome).toList();
  }
  return transactions.where((tx) => tx.category == filter).toList();
}
