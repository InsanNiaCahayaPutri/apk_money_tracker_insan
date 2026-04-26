import 'package:flutter/material.dart';

class TransactionEntry {
  const TransactionEntry({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.isIncome,
    required this.date,
    required this.note,
    required this.icon,
    required this.accountLabel,
  });

  final String id;
  final String title;
  final String category;
  final int amount;
  final bool isIncome;
  final DateTime date;
  final String note;
  final IconData icon;
  final String accountLabel;
}
