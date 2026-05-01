import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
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
  String _selectedCategory = 'food';
  DateTime _selectedDate = DateTime.now();

  static const _expenseCategories = [
    'food',
    'transport',
    'groceries',
    'lifestyle',
  ];
  static const _incomeCategories = ['salary', 'freelance', 'bonus'];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    _titleController = TextEditingController();
    _noteController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickTransactionDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2025, 1, 1),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
    final categories = _isIncome ? _incomeCategories : _expenseCategories;
    final amountAccent = _isIncome ? AppColors.deepTeal : AppColors.coral;
    final amountSurface = _isIncome
        ? const Color(0xFFDDF3EE)
        : const Color(0xFFFFE8E0);

    return AppCanvas(
      title: strings.isEnglish ? 'Add Transaction' : 'Tambah Transaksi',
      subtitle: strings.isEnglish
          ? 'Daily transaction form'
          : 'Form transaksi harian',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionPanel(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.isEnglish
                      ? 'Transaction amount'
                      : 'Nominal transaksi',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  height: 86,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: amountSurface,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: amountAccent.withValues(alpha: 0.12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.82),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          _isIncome
                              ? Icons.south_west_rounded
                              : Icons.north_east_rounded,
                          color: amountAccent,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text(
                        'Rp',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: amountAccent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: amountAccent,
                                fontWeight: FontWeight.w800,
                              ),
                          decoration: InputDecoration(
                            hintText: strings.isEnglish
                                ? '0'
                                : '0',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: SegmentButton(
                        label: 'Expense',
                        selected: !_isIncome,
                        color: const Color(0xFFFFD9CF),
                        onTap: () {
                          setState(() {
                            _isIncome = false;
                            _selectedCategory = _expenseCategories.first;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SegmentButton(
                        label: 'Income',
                        selected: _isIncome,
                        color: const Color(0xFFCFEFE9),
                        onTap: () {
                          setState(() {
                            _isIncome = true;
                            _selectedCategory = _incomeCategories.first;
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
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthSectionLabel('Detail Transaksi'),
                const SizedBox(height: 14),
                AppTextField(
                  label: strings.isEnglish
                      ? 'Transaction title'
                      : 'Nama transaksi',
                  controller: _titleController,
                  icon: Icons.edit_note_rounded,
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: categories.map((category) {
                    return CategoryChip(
                      label: strings.categoryLabel(category),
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
              ],
            ),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: _pickTransactionDate,
            borderRadius: BorderRadius.circular(24),
            child: SectionPanel(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: panelAltColor(context),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.calendar_today_rounded,
                          color: Color(0xFF004D40),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              strings.isEnglish
                                  ? 'Transaction date'
                                  : 'Tanggal transaksi',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              formatDateLabel(
                                _selectedDate,
                                languageCode: strings.languageCode,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      FilterChipCard(
                        label: strings.isEnglish ? 'Today' : 'Hari ini',
                        active: DateUtils.isSameDay(
                          _selectedDate,
                          DateTime.now(),
                        ),
                        onTap: () {
                          setState(() {
                            _selectedDate = DateTime.now();
                          });
                        },
                      ),
                      FilterChipCard(
                        label: strings.isEnglish ? 'Yesterday' : 'Kemarin',
                        active: DateUtils.isSameDay(
                          _selectedDate,
                          DateTime.now().subtract(const Duration(days: 1)),
                        ),
                        onTap: () {
                          setState(() {
                            _selectedDate = DateTime.now().subtract(
                              const Duration(days: 1),
                            );
                          });
                        },
                      ),
                      FilterChipCard(
                        label: strings.isEnglish
                            ? 'Pick date'
                            : 'Pilih tanggal',
                        onTap: _pickTransactionDate,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SectionPanel(
            child: AppTextField(
              label: strings.isEnglish
                  ? 'Transaction note'
                  : 'Catatan transaksi',
              controller: _noteController,
              icon: Icons.notes_rounded,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              final amount = int.tryParse(_amountController.text.trim());
              final title = _titleController.text.trim();
              final note = _noteController.text.trim();
              if (amount == null || amount <= 0 || title.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      strings.isEnglish
                          ? 'Please complete the transaction title and amount first.'
                          : 'Lengkapi nama transaksi dan nominal terlebih dahulu.',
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
                date: _selectedDate,
                note: note,
                icon: iconForCategory(_selectedCategory),
                accountLabel: _isIncome ? 'income_wallet' : 'payroll_account',
              );

              ref.read(appStateProvider.notifier).addTransaction(entry);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    strings.isEnglish
                        ? '$title was saved to the transaction journal.'
                        : '$title berhasil disimpan ke jurnal transaksi.',
                  ),
                ),
              );

              setState(() {
                _selectedDate = DateTime.now();
                _isIncome = false;
                _selectedCategory = _expenseCategories.first;
                _amountController.clear();
                _titleController.clear();
                _noteController.clear();
              });
            },
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(58),
            ),
            child: Text(
              strings.isEnglish ? 'Save transaction' : 'Simpan transaksi',
            ),
          ),
        ],
      ),
    );
  }
}
