import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class EntryPage extends ConsumerStatefulWidget {
  const EntryPage({super.key});

  @override
  ConsumerState<EntryPage> createState() => _EntryPageState();
}

class _EntryPageState extends ConsumerState<EntryPage> {
  late final TextEditingController _amountController;
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  bool _isIncome = false;
  String _selectedCategory = 'Makan & Minum';

  static const _expenseCategories = [
    'Makan & Minum',
    'Transportasi',
    'Belanja Rumah',
    'Gaya Hidup',
  ];
  static const _incomeCategories = ['Gaji', 'Freelance', 'Bonus'];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(text: '165000');
    _titleController = TextEditingController(text: 'Makan siang tim');
    _noteController = TextEditingController(
      text: 'Rapat proyek dan makan siang dengan tim desain',
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = ref.watch(appStateProvider);
    final categories = _isIncome ? _incomeCategories : _expenseCategories;

    return AppCanvas(
      title: 'Tambah Transaksi',
      subtitle: 'Form transaksi harian',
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
                  'Nominal transaksi',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  style: Theme.of(context).textTheme.displaySmall,
                  decoration: const InputDecoration(
                    prefixText: 'Rp ',
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SegmentButton(
                        label: 'Expense',
                        selected: !_isIncome,
                        color: const Color(0xFFFFDBD0),
                        onTap: () {
                          setState(() {
                            _isIncome = false;
                            _selectedCategory = _expenseCategories.first;
                            _titleController.text = 'Makan siang tim';
                            _amountController.text = '165000';
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SegmentButton(
                        label: 'Income',
                        selected: _isIncome,
                        color: const Color(0xFFBEEBE7),
                        onTap: () {
                          setState(() {
                            _isIncome = true;
                            _selectedCategory = _incomeCategories.first;
                            _titleController.text = 'Bonus performa';
                            _amountController.text = '850000';
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Nama transaksi',
            controller: _titleController,
            icon: Icons.edit_note_rounded,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: categories.map((category) {
              return CategoryChip(
                label: category,
                icon: iconForCategory(category),
                active: _selectedCategory == category,
                onTap: () {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          AppTextField(
            label: 'Catatan transaksi',
            controller: _noteController,
            icon: Icons.notes_rounded,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              final amount = int.tryParse(_amountController.text.trim());
              final title = _titleController.text.trim();
              final note = _noteController.text.trim();
              if (amount == null || amount <= 0 || title.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Lengkapi nama transaksi dan nominal terlebih dahulu.',
                    ),
                  ),
                );
                return;
              }

              final entry = TransactionEntry(
                id: 'tx-${DateTime.now().microsecondsSinceEpoch}',
                title: title,
                category: _selectedCategory,
                amount: amount,
                isIncome: _isIncome,
                date: DateTime.now(),
                note: note,
                icon: iconForCategory(_selectedCategory),
                accountLabel: _isIncome ? 'Jago Pocket Income' : 'BCA Payroll',
              );

              ref.read(appStateProvider.notifier).addTransaction(entry);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '$title berhasil disimpan ke jurnal transaksi.',
                  ),
                ),
              );
            },
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(58),
            ),
            child: const Text('Simpan transaksi'),
          ),
        ],
      ),
    );
  }
}
