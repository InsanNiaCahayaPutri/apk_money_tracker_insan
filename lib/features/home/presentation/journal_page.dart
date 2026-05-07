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
                        Icons.tune_rounded,
                        color: Color(0xFF004D40),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AuthSectionLabel(
                            strings.isEnglish
                                ? 'Transaction filters'
                                : 'Filter riwayat',
                          ),
                          const SizedBox(height: 4),
                          Text(
                            strings.isEnglish
                                ? 'Choose a type or category to focus the journal.'
                                : 'Pilih jenis atau kategori supaya jurnal lebih fokus.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 46,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: filters.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final filter = filters[index];
                      return FilterChipCard(
                        label: strings.filterLabel(filter),
                        active: appState.selectedHistoryFilter == filter,
                        onTap: () => ref
                            .read(appStateProvider.notifier)
                            .setHistoryFilter(filter),
                      );
                    },
                  ),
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
                  Text(
                    strings.isEnglish
                        ? 'This page will store your daily transaction history in chronological order so it is easier to review where your money goes.'
                        : 'Halaman ini akan menyimpan riwayat transaksi harianmu secara berurutan agar lebih mudah meninjau ke mana uangmu digunakan.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(height: 1.55),
                  ),
                  const SizedBox(height: 14),
                  Column(
                    children: [
                      _JournalContentLine(
                        icon: Icons.receipt_long_rounded,
                        title: strings.isEnglish
                            ? 'Daily records'
                            : 'Catatan harian',
                        subtitle: strings.isEnglish
                            ? 'Every income and expense entry you save will appear here automatically.'
                            : 'Setiap pemasukan dan pengeluaran yang kamu simpan akan muncul di sini secara otomatis.',
                      ),
                      const SizedBox(height: 12),
                      _JournalContentLine(
                        icon: Icons.tune_rounded,
                        title: strings.isEnglish
                            ? 'Smart filters'
                            : 'Filter cepat',
                        subtitle: strings.isEnglish
                            ? 'Use the filters above to sort journal entries by type or category once the list starts filling up.'
                            : 'Gunakan filter di atas untuk menyaring jurnal berdasarkan jenis atau kategori saat daftar transaksi mulai terisi.',
                      ),
                      const SizedBox(height: 12),
                      _JournalContentLine(
                        icon: Icons.insights_rounded,
                        title: strings.isEnglish
                            ? 'Review spending habits'
                            : 'Tinjau pola pengeluaran',
                        subtitle: strings.isEnglish
                            ? 'A filled journal helps you review recurring spending habits more clearly.'
                            : 'Jurnal yang terisi akan membantumu melihat kebiasaan pengeluaran berulang dengan lebih jelas.',
                      ),
                    ],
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

class _JournalContentLine extends StatelessWidget {
  const _JournalContentLine({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: panelColor(context),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF004D40)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
          ),
        ],
      ),
    );
  }
}
