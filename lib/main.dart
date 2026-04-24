import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

final onboardingCompletedProvider =
    NotifierProvider<OnboardingController, bool>(OnboardingController.new);
final navigationIndexProvider = NotifierProvider<NavigationController, int>(
  NavigationController.new,
);
final transactionsProvider = Provider<List<TransactionEntry>>((ref) {
  return const [
    TransactionEntry(
      title: 'Salary Deposit',
      category: 'Income',
      dateLabel: 'Today',
      amount: 7200000,
      isIncome: true,
      icon: Icons.wallet_rounded,
    ),
    TransactionEntry(
      title: 'Morning Coffee',
      category: 'Dining',
      dateLabel: 'Today',
      amount: 38000,
      isIncome: false,
      icon: Icons.local_cafe_rounded,
    ),
    TransactionEntry(
      title: 'Groceries',
      category: 'Household',
      dateLabel: 'Yesterday',
      amount: 265000,
      isIncome: false,
      icon: Icons.shopping_bag_rounded,
    ),
    TransactionEntry(
      title: 'Freelance Project',
      category: 'Side Income',
      dateLabel: 'Yesterday',
      amount: 1450000,
      isIncome: true,
      icon: Icons.laptop_mac_rounded,
    ),
    TransactionEntry(
      title: 'Commuter Card',
      category: 'Transport',
      dateLabel: '22 Apr',
      amount: 120000,
      isIncome: false,
      icon: Icons.train_rounded,
    ),
  ];
});

class OnboardingController extends Notifier<bool> {
  @override
  bool build() => false;

  void complete() => state = true;
}

class NavigationController extends Notifier<int> {
  @override
  int build() => 0;

  void setIndex(int index) => state = index;
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.deepTeal,
          brightness: Brightness.light,
          surface: AppColors.paper,
        ).copyWith(
          primary: AppColors.deepTeal,
          onPrimary: Colors.white,
          secondary: AppColors.coral,
          onSecondary: Colors.white,
          tertiary: AppColors.mint,
          surface: AppColors.paper,
          onSurface: AppColors.ink,
          error: const Color(0xFFBA1A1A),
          outline: const Color(0xFFBFC9C4),
        );

    final baseTextTheme = ThemeData.light().textTheme;

    final textTheme = baseTextTheme.copyWith(
      displayLarge: baseTextTheme.displayLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
        letterSpacing: -1.4,
      ),
      displayMedium: baseTextTheme.displayMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
        letterSpacing: -1.2,
      ),
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(color: AppColors.ink),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(color: AppColors.ink),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w700,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Insan Money Tracker',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: AppColors.paper,
        textTheme: textTheme,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: AppColors.ink,
          centerTitle: false,
          titleTextStyle: textTheme.headlineMedium?.copyWith(fontSize: 28),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white.withValues(alpha: 0.88),
          indicatorColor: AppColors.mint.withValues(alpha: 0.9),
          labelTextStyle: WidgetStateProperty.all(textTheme.labelMedium),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
      ),
      home: const AppGate(),
    );
  }
}

class AppGate extends ConsumerWidget {
  const AppGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasCompletedOnboarding = ref.watch(onboardingCompletedProvider);
    return hasCompletedOnboarding
        ? const MoneyTrackerShell()
        : const OnboardingScreen();
  }
}

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDFBF7), Color(0xFFF3EEE7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'INSAN EDITION',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            color: AppColors.deepTeal,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      height: 260,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        gradient: const LinearGradient(
                          colors: [AppColors.deepTeal, Color(0xFF2D7A6A)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 24,
                            right: 20,
                            child: _DecorativeOrb(
                              size: 88,
                              color: AppColors.coral.withValues(alpha: 0.92),
                            ),
                          ),
                          Positioned(
                            left: 22,
                            bottom: 24,
                            child: _DecorativeOrb(
                              size: 116,
                              color: AppColors.mint.withValues(alpha: 0.78),
                            ),
                          ),
                          Positioned(
                            right: 24,
                            bottom: 32,
                            child: Container(
                              width: 154,
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.show_chart_rounded,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    '+12%',
                                    style: theme.textTheme.headlineMedium
                                        ?.copyWith(color: Colors.white),
                                  ),
                                  Text(
                                    'smarter this month',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white.withValues(
                                        alpha: 0.78,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'Your wealth,\nthoughtfully tracked.',
                      style: theme.textTheme.displayMedium?.copyWith(
                        height: 1.02,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Catat pemasukan, pantau pengeluaran, dan pahami ritme keuanganmu dengan tampilan yang hangat dan mudah dibaca.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.ink.withValues(alpha: 0.78),
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: 28),
                    FilledButton(
                      onPressed: () => ref
                          .read(onboardingCompletedProvider.notifier)
                          .complete(),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.deepTeal,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text('Start tracking'),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Text(
                        'Designed from the Humanist Ledger direction in Stitch',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.ink.withValues(alpha: 0.52),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MoneyTrackerShell extends ConsumerWidget {
  const MoneyTrackerShell({super.key});

  static const _destinations = [
    NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.add_circle_rounded), label: 'Entry'),
    NavigationDestination(
      icon: Icon(Icons.receipt_long_rounded),
      label: 'Journal',
    ),
    NavigationDestination(
      icon: Icon(Icons.insights_rounded),
      label: 'Insights',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider);

    final screens = [
      const DashboardScreen(),
      const AddTransactionScreen(),
      const HistoryScreen(),
      const InsightsScreen(),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: NavigationBar(
            selectedIndex: currentIndex,
            height: 78,
            onDestinationSelected: (index) =>
                ref.read(navigationIndexProvider.notifier).setIndex(index),
            destinations: _destinations,
          ),
        ),
      ),
    );
  }
}

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final transactions = ref.watch(transactionsProvider);

    return AppCanvas(
      title: 'Atelier Balance',
      subtitle: 'Friday, 24 April',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: const LinearGradient(
                colors: [AppColors.deepTeal, Color(0xFF0E5D50)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total balance',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Rp 12.487.000',
                  style: theme.textTheme.displayMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _StatChip(
                        label: 'Income',
                        value: 'Rp 8.650.000',
                        background: AppColors.mint.withValues(alpha: 0.18),
                        foreground: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatChip(
                        label: 'Expense',
                        value: 'Rp 2.184.000',
                        background: Colors.white.withValues(alpha: 0.12),
                        foreground: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _QuickActionCard(
                  title: 'Add income',
                  subtitle: 'Record new cash-in',
                  icon: Icons.south_west_rounded,
                  color: AppColors.mintStrong,
                  onTap: () =>
                      ref.read(navigationIndexProvider.notifier).setIndex(1),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _QuickActionCard(
                  title: 'Add expense',
                  subtitle: 'Capture spending fast',
                  icon: Icons.north_east_rounded,
                  color: AppColors.coralSoft,
                  onTap: () =>
                      ref.read(navigationIndexProvider.notifier).setIndex(1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionTitle(
            title: 'Monthly pulse',
            actionLabel: 'Open insights',
            onTap: () => ref.read(navigationIndexProvider.notifier).setIndex(3),
          ),
          const SizedBox(height: 12),
          const PulseCard(),
          const SizedBox(height: 24),
          SectionTitle(
            title: 'Recent entries',
            actionLabel: 'See journal',
            onTap: () => ref.read(navigationIndexProvider.notifier).setIndex(2),
          ),
          const SizedBox(height: 12),
          ...transactions
              .take(4)
              .map(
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

class AddTransactionScreen extends ConsumerWidget {
  const AddTransactionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return AppCanvas(
      title: 'New Entry',
      subtitle: 'Shape today with one clean note',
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
                  'Amount',
                  style: theme.textTheme.labelLarge?.copyWith(
                    letterSpacing: 1.1,
                    color: AppColors.ink.withValues(alpha: 0.62),
                  ),
                ),
                const SizedBox(height: 12),
                Text('Rp 480.000', style: theme.textTheme.displayMedium),
                const SizedBox(height: 20),
                Row(
                  children: const [
                    Expanded(
                      child: _SegmentButton(
                        label: 'Income',
                        selected: false,
                        color: AppColors.mint,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _SegmentButton(
                        label: 'Expense',
                        selected: true,
                        color: AppColors.coralSoft,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text('Categories', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              CategoryChip(
                label: 'Dining',
                icon: Icons.restaurant_rounded,
                active: true,
              ),
              CategoryChip(label: 'Travel', icon: Icons.luggage_rounded),
              CategoryChip(
                label: 'Groceries',
                icon: Icons.local_grocery_store_rounded,
              ),
              CategoryChip(label: 'Lifestyle', icon: Icons.spa_rounded),
              CategoryChip(label: 'Bills', icon: Icons.bolt_rounded),
            ],
          ),
          const SizedBox(height: 24),
          Text('Details', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          const DetailCard(
            title: 'Transaction date',
            value: '24 April 2026',
            icon: Icons.calendar_today_rounded,
          ),
          const SizedBox(height: 12),
          const DetailCard(
            title: 'Notes',
            value: 'Dinner with project team at Cikini',
            icon: Icons.edit_note_rounded,
          ),
          const SizedBox(height: 28),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.deepTeal,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(58),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            child: const Text('Save entry'),
          ),
        ],
      ),
    );
  }
}

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(transactionsProvider);

    return AppCanvas(
      title: 'Journal',
      subtitle: 'April 2026',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              FilterChipCard(label: 'All', active: true),
              FilterChipCard(label: 'Income'),
              FilterChipCard(label: 'Expense'),
              FilterChipCard(label: 'Dining'),
              FilterChipCard(label: 'Transport'),
            ],
          ),
          const SizedBox(height: 24),
          _HistoryGroup(
            title: 'Today',
            entries: transactions
                .where((entry) => entry.dateLabel == 'Today')
                .toList(),
          ),
          const SizedBox(height: 16),
          _HistoryGroup(
            title: 'Earlier this week',
            entries: transactions
                .where((entry) => entry.dateLabel != 'Today')
                .toList(),
          ),
        ],
      ),
    );
  }
}

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return AppCanvas(
      title: 'Insights',
      subtitle: 'Monthly story',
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
                  'Spent this month',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.ink.withValues(alpha: 0.62),
                  ),
                ),
                const SizedBox(height: 8),
                Text('Rp 2.184.000', style: theme.textTheme.displayMedium),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  children: const [
                    FilterChipCard(label: 'Week'),
                    FilterChipCard(label: 'Month', active: true),
                    FilterChipCard(label: 'Year'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _ChartCard(),
          const SizedBox(height: 24),
          Text('Allocations', style: theme.textTheme.titleLarge),
          const SizedBox(height: 14),
          const InsightRow(
            label: 'Dining',
            amount: '36%',
            value: 0.36,
            color: AppColors.coral,
          ),
          const SizedBox(height: 12),
          const InsightRow(
            label: 'Transport',
            amount: '24%',
            value: 0.24,
            color: AppColors.deepTeal,
          ),
          const SizedBox(height: 12),
          const InsightRow(
            label: 'Household',
            amount: '18%',
            value: 0.18,
            color: AppColors.mintStrong,
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.mint,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Atelier insight', style: theme.textTheme.titleLarge),
                const SizedBox(height: 10),
                Text(
                  'Kamu membelanjakan 15% lebih sedikit untuk dining dibanding bulan lalu. Ritme pengeluaranmu sedang membaik.',
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.55),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppCanvas extends StatelessWidget {
  const AppCanvas({
    required this.title,
    required this.subtitle,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFDFBF7), Color(0xFFF4EFE7)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subtitle.toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.ink.withValues(alpha: 0.55),
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(title, style: theme.textTheme.headlineLarge),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.deepTeal,
                    child: Icon(Icons.person_rounded, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.title,
    required this.actionLabel,
    required this.onTap,
    super.key,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
        TextButton(onPressed: onTap, child: Text(actionLabel)),
      ],
    );
  }
}

class PulseCard extends StatelessWidget {
  const PulseCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'This month you spent 68% of your flexible budget.',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: 0.68,
              minHeight: 14,
              backgroundColor: AppColors.coralSoft,
              color: AppColors.deepTeal,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Your strongest discipline is transport. Dining still leads the month.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.ink.withValues(alpha: 0.72),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.ink),
            const SizedBox(height: 20),
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.ink.withValues(alpha: 0.72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.color,
  });

  final String label;
  final bool selected;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final background = selected ? color : AppColors.softSurface;
    return Container(
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelLarge),
    );
  }
}

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    required this.label,
    required this.icon,
    this.active = false,
    super.key,
  });

  final String label;
  final IconData icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: active ? AppColors.coralSoft : Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppColors.ink),
          const SizedBox(width: 10),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class DetailCard extends StatelessWidget {
  const DetailCard({
    required this.title,
    required this.value,
    required this.icon,
    super.key,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.softSurface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppColors.deepTeal),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.ink.withValues(alpha: 0.58),
                  ),
                ),
                const SizedBox(height: 6),
                Text(value, style: theme.textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FilterChipCard extends StatelessWidget {
  const FilterChipCard({required this.label, this.active = false, super.key});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: active ? AppColors.deepTeal : Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: active ? Colors.white : AppColors.ink,
        ),
      ),
    );
  }
}

class _HistoryGroup extends StatelessWidget {
  const _HistoryGroup({required this.title, required this.entries});

  final String title;
  final List<TransactionEntry> entries;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 14),
          ...entries.map(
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

class TransactionTile extends StatelessWidget {
  const TransactionTile({required this.entry, super.key});

  final TransactionEntry entry;

  @override
  Widget build(BuildContext context) {
    final amountColor = entry.isIncome ? AppColors.deepTeal : AppColors.coral;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: entry.isIncome ? AppColors.mint : Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(entry.icon, color: amountColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${entry.category} - ${entry.dateLabel}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.ink.withValues(alpha: 0.58),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${entry.isIncome ? '+' : '-'}${formatCurrency(entry.amount)}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: amountColor,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class InsightRow extends StatelessWidget {
  const InsightRow({
    required this.label,
    required this.amount,
    required this.value,
    required this.color,
    super.key,
  });

  final String label;
  final String amount;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
            ),
            Text(amount, style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 12,
            backgroundColor: AppColors.softSurface,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard();

  @override
  Widget build(BuildContext context) {
    final chartBars = [
      (label: 'Jan', income: 0.62, expense: 0.35),
      (label: 'Feb', income: 0.72, expense: 0.42),
      (label: 'Mar', income: 0.67, expense: 0.48),
      (label: 'Apr', income: 0.79, expense: 0.58),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Cash flow', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: chartBars
                .map(
                  (bar) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 170,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _MiniBar(
                                  heightFactor: bar.income,
                                  color: AppColors.mintStrong,
                                ),
                                const SizedBox(width: 8),
                                _MiniBar(
                                  heightFactor: bar.expense,
                                  color: AppColors.coral,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(bar.label),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _MiniBar extends StatelessWidget {
  const _MiniBar({required this.heightFactor, required this.color});

  final double heightFactor;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 22,
        height: 140 * heightFactor,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.background,
    required this.foreground,
  });

  final String label;
  final String value;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: foreground.withValues(alpha: 0.74),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _DecorativeOrb extends StatelessWidget {
  const _DecorativeOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class TransactionEntry {
  const TransactionEntry({
    required this.title,
    required this.category,
    required this.dateLabel,
    required this.amount,
    required this.isIncome,
    required this.icon,
  });

  final String title;
  final String category;
  final String dateLabel;
  final int amount;
  final bool isIncome;
  final IconData icon;
}

class AppColors {
  static const deepTeal = Color(0xFF004D40);
  static const ink = Color(0xFF1B1C1A);
  static const paper = Color(0xFFFBF9F5);
  static const softSurface = Color(0xFFF3EEE7);
  static const coral = Color(0xFFFF7043);
  static const coralSoft = Color(0xFFFFDBD0);
  static const mint = Color(0xFFBEEBE7);
  static const mintStrong = Color(0xFFA2CFCB);
}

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
