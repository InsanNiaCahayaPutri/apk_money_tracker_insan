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
    'bills',
    'shopping',
    'health',
    'education',
    'entertainment',
  ];
  static const _incomeCategories = [
    'salary',
    'freelance',
    'bonus',
    'investment',
    'gift',
  ];
  static const _quickAmounts = [50000, 100000, 250000, 500000];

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

  Future<void> _showSuccessFeedback(String title) async {
    Future.delayed(const Duration(milliseconds: 1100), () {
      if (mounted && Navigator.of(context, rootNavigator: true).canPop()) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    });
    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'success',
      barrierColor: Colors.black.withValues(alpha: 0.18),
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (dialogContext, animation, secondaryAnimation) =>
          const SizedBox.shrink(),
      transitionBuilder: (
        context,
        animation,
        secondaryAnimation,
        child,
      ) {
        final scale = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutBack,
        );
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: scale,
            child: Center(
              child: Container(
                width: 220,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: panelColor(context),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(
                        color: AppColors.mint,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: AppColors.deepTeal,
                        size: 34,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      context.strings.isEnglish ? 'Saved' : 'Tersimpan',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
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
    final parsedAmount = int.tryParse(_amountController.text.trim()) ?? 0;

    return AppCanvas(
      title: strings.entryTitle,
      subtitle: strings.entrySubtitle,
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  amountSurface,
                  Colors.white.withValues(alpha: 0.72),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: amountAccent.withValues(alpha: 0.12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        strings.isEnglish
                            ? 'Transaction amount'
                            : 'Nominal transaksi',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.84),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isIncome
                                ? Icons.south_west_rounded
                                : Icons.north_east_rounded,
                            size: 16,
                            color: amountAccent,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _isIncome ? 'Income' : 'Expense',
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(color: amountAccent),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.84),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: amountAccent.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Icon(
                              _isIncome
                                  ? Icons.south_west_rounded
                                  : Icons.north_east_rounded,
                              color: amountAccent,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  strings.isEnglish ? 'Amount' : 'Nominal',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 4),
                                      child: Text(
                                        'Rp',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                              color: amountAccent,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TextField(
                                        controller: _amountController,
                                        keyboardType: TextInputType.number,
                                        onChanged: (_) => setState(() {}),
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineLarge
                                            ?.copyWith(
                                              color: amountAccent,
                                              fontWeight: FontWeight.w800,
                                            ),
                                        decoration: InputDecoration(
                                          hintText: strings.isEnglish ? '0' : '0',
                                          hintStyle: Theme.of(context)
                                              .textTheme
                                              .headlineLarge
                                              ?.copyWith(
                                                color: amountAccent.withValues(
                                                  alpha: 0.25,
                                                ),
                                                fontWeight: FontWeight.w700,
                                              ),
                                          border: InputBorder.none,
                                          enabledBorder: InputBorder.none,
                                          focusedBorder: InputBorder.none,
                                          filled: false,
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: amountAccent.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.receipt_long_rounded,
                              size: 18,
                              color: amountAccent,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _isIncome
                                    ? (strings.isEnglish
                                          ? 'Record incoming money to keep the balance accurate.'
                                          : 'Catat uang masuk supaya saldo tetap akurat.')
                                    : (strings.isEnglish
                                          ? 'Record outgoing spending to keep the report realistic.'
                                          : 'Catat pengeluaran supaya laporan tetap realistis.'),
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: amountAccent,
                                ),
                              ),
                            ),
                          ],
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
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _quickAmounts.map((amount) {
                    return FilterChipCard(
                      label: formatCurrency(amount),
                      active: parsedAmount == amount,
                      onTap: () {
                        setState(() {
                          _amountController.text = amount.toString();
                        });
                      },
                    );
                  }).toList(),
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
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  decoration: InputDecoration(
                    labelText: strings.isEnglish ? 'Category list' : 'Daftar kategori',
                    prefixIcon: Icon(
                      iconForCategory(_selectedCategory),
                      color: amountAccent,
                    ),
                  ),
                  items: categories.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(strings.categoryLabel(category)),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedCategory = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: panelAltColor(context),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          iconForCategory(_selectedCategory),
                          color: amountAccent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              strings.isEnglish
                                  ? 'Selected category'
                                  : 'Kategori terpilih',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              strings.categoryLabel(_selectedCategory),
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthSectionLabel(
                  strings.isEnglish ? 'Notes' : 'Catatan',
                ),
                const SizedBox(height: 14),
                AppTextField(
                  label: strings.isEnglish
                      ? 'Transaction note'
                      : 'Catatan transaksi',
                  controller: _noteController,
                  icon: Icons.notes_rounded,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: panelAltColor(context),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lightbulb_outline_rounded,
                        color: AppColors.deepTeal,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          strings.isEnglish
                              ? 'Add a short note like where the money was used or who the payment was for.'
                              : 'Tambahkan catatan singkat seperti uang dipakai untuk apa atau pembayaran untuk siapa.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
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
              setState(() {
                _selectedDate = DateTime.now();
                _isIncome = false;
                _selectedCategory = _expenseCategories.first;
                _amountController.clear();
                _titleController.clear();
                _noteController.clear();
              });
              _showSuccessFeedback(
                strings.isEnglish
                    ? '$title has been added to your journal.'
                    : '$title sudah masuk ke jurnal transaksi.',
              );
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
