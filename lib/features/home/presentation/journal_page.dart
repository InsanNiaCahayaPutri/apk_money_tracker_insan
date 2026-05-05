import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class JournalPage extends ConsumerWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
    final hasAnyTransaction = appState.transactions.isNotEmpty;
    final dynamicCategories = appState.transactions
        .where((entry) => entry.category != 'opening_balance')
        .map((entry) => entry.category)
        .toSet()
        .toList()
      ..sort();
    final filters = [
      'all',
      'income',
      'expense',
      ...dynamicCategories,
      if (!dynamicCategories.contains(appState.selectedHistoryFilter) &&
          appState.selectedHistoryFilter != 'all' &&
          appState.selectedHistoryFilter != 'income' &&
          appState.selectedHistoryFilter != 'expense')
        appState.selectedHistoryFilter,
    ];
    final filteredTransactions = filterTransactions(
      transactions: appState.transactions,
      filter: appState.selectedHistoryFilter,
    );

    return AppCanvas(
      title: strings.isEnglish ? 'Transaction Journal' : 'Jurnal Transaksi',
      subtitle: strings.isEnglish
          ? 'Daily finance history'
          : 'Riwayat keuangan harian',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionPanel(
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthSectionLabel(
                  strings.isEnglish ? 'Transaction filters' : 'Filter riwayat',
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: filters.map((filter) {
                    return FilterChipCard(
                      label: strings.filterLabel(filter),
                      active: appState.selectedHistoryFilter == filter,
                      onTap: () => ref
                          .read(appStateProvider.notifier)
                          .setHistoryFilter(filter),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (!hasAnyTransaction) ...[
            SectionPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AuthSectionLabel(
                    strings.isEnglish ? 'Journal Preview' : 'Gambaran Jurnal',
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _JournalInfoCard(
                          icon: Icons.receipt_long_rounded,
                          title: strings.isEnglish
                              ? 'Daily records'
                              : 'Catatan harian',
                          subtitle: strings.isEnglish
                              ? 'Every transaction you save will appear here in time order.'
                              : 'Setiap transaksi yang kamu simpan akan muncul di sini sesuai urutan waktu.',
                          color: const Color(0xFFBEEBE7),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _JournalInfoCard(
                          icon: Icons.tune_rounded,
                          title: strings.isEnglish
                              ? 'Smart filters'
                              : 'Filter cepat',
                          subtitle: strings.isEnglish
                              ? 'Use category and type filters after your journal starts filling up.'
                              : 'Gunakan filter kategori dan jenis transaksi setelah jurnal mulai terisi.',
                          color: const Color(0xFFFFDBD0),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: panelAltColor(context),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5F2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.lightbulb_outline_rounded,
                            color: Color(0xFF004D40),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            strings.isEnglish
                                ? 'Once you add income or expense entries, this page will become your daily transaction archive and make it easier to review spending patterns.'
                                : 'Setelah kamu menambahkan transaksi pemasukan atau pengeluaran, halaman ini akan menjadi arsip transaksi harian yang memudahkan kamu meninjau pola pengeluaran.',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(height: 1.55),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
          if (filteredTransactions.isEmpty)
            SectionPanel(
              child: Text(
                hasAnyTransaction
                    ? (strings.isEnglish
                          ? 'There are no transactions in this filter. Try another category or add a new transaction.'
                          : 'Belum ada transaksi pada filter ini. Coba pilih kategori lain atau tambah transaksi baru.')
                    : (strings.isEnglish
                          ? 'Your journal is still empty. Add your first transaction so this page can start recording your financial activity.'
                          : 'Jurnal kamu masih kosong. Tambahkan transaksi pertamamu supaya halaman ini mulai mencatat aktivitas keuanganmu.'),
              ),
            ),
          ...filteredTransactions.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TransactionTile(
                entry: entry,
                onEdit: () async {
                  await showTransactionEditorSheet(
                    context: context,
                    entry: entry,
                    onSave: (updatedEntry) {
                      ref
                          .read(appStateProvider.notifier)
                          .updateTransaction(updatedEntry);
                    },
                  );
                },
                onDelete: () {
                  ref
                      .read(appStateProvider.notifier)
                      .deleteTransaction(entry.id);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JournalInfoCard extends StatelessWidget {
  const _JournalInfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF1B1C1A)),
          ),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
