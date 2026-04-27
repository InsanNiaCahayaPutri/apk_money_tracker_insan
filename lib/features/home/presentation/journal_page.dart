import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class JournalPage extends ConsumerWidget {
  const JournalPage({super.key});

  static const filters = ['all', 'income', 'expense', 'food', 'transport'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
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
                const AuthSectionLabel('Filter Riwayat'),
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
          if (filteredTransactions.isEmpty)
            SectionPanel(
              child: Text(
                strings.isEnglish
                    ? 'There are no transactions in this filter. Try another category or add a new transaction.'
                    : 'Belum ada transaksi pada filter ini. Coba pilih kategori lain atau tambah transaksi baru.',
              ),
            ),
          ...filteredTransactions.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TransactionTile(entry: entry),
            ),
          ),
        ],
      ),
    );
  }
}
