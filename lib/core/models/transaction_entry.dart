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

  TransactionEntry copyWith({
    String? id,
    String? title,
    String? category,
    int? amount,
    bool? isIncome,
    DateTime? date,
    String? note,
    IconData? icon,
    String? accountLabel,
  }) {
    return TransactionEntry(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      isIncome: isIncome ?? this.isIncome,
      date: date ?? this.date,
      note: note ?? this.note,
      icon: icon ?? this.icon,
      accountLabel: accountLabel ?? this.accountLabel,
    );
  }
}
