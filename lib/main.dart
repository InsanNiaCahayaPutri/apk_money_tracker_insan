import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

final appStateProvider = NotifierProvider<AppStateController, AppState>(
  AppStateController.new,
);

class AppStateController extends Notifier<AppState> {
  @override
  AppState build() {
    return AppState(
      hasCompletedOnboarding: false,
      isLoggedIn: false,
      currentIndex: 0,
      selectedHistoryFilter: 'All',
      periodFilter: 'Month',
      user: const UserProfile(
        fullName: 'Insan Rahman',
        email: 'insan@moneytracker.app',
        role: 'Product Owner',
      ),
      settings: const AppSettings(),
      transactions: [
        TransactionEntry(
          id: 'tx-1',
          title: 'Salary Deposit',
          category: 'Income',
          amount: 7200000,
          isIncome: true,
          date: DateTime(2026, 4, 25),
          note: 'Monthly salary from PT Insan Digital',
          icon: Icons.wallet_rounded,
        ),
        TransactionEntry(
          id: 'tx-2',
          title: 'Morning Coffee',
          category: 'Dining',
          amount: 38000,
          isIncome: false,
          date: DateTime(2026, 4, 25),
          note: 'Cafe stop before campus',
          icon: Icons.local_cafe_rounded,
        ),
        TransactionEntry(
          id: 'tx-3',
          title: 'Groceries',
          category: 'Household',
          amount: 265000,
          isIncome: false,
          date: DateTime(2026, 4, 24),
          note: 'Weekly groceries refill',
          icon: Icons.shopping_bag_rounded,
        ),
        TransactionEntry(
          id: 'tx-4',
          title: 'Freelance Project',
          category: 'Side Income',
          amount: 1450000,
          isIncome: true,
          date: DateTime(2026, 4, 24),
          note: 'Landing page revision project',
          icon: Icons.laptop_mac_rounded,
        ),
        TransactionEntry(
          id: 'tx-5',
          title: 'Commuter Card',
          category: 'Transport',
          amount: 120000,
          isIncome: false,
          date: DateTime(2026, 4, 22),
          note: 'Weekly transport top up',
          icon: Icons.train_rounded,
        ),
      ],
    );
  }

  void completeOnboarding() {
    state = state.copyWith(hasCompletedOnboarding: true);
  }

  void login({required String email}) {
    state = state.copyWith(
      isLoggedIn: true,
      currentIndex: 0,
      user: state.user.copyWith(email: email),
    );
  }

  void logout() {
    state = state.copyWith(
      isLoggedIn: false,
      currentIndex: 0,
      selectedHistoryFilter: 'All',
    );
  }

  void setCurrentIndex(int index) {
    state = state.copyWith(currentIndex: index);
  }

  void setHistoryFilter(String filter) {
    state = state.copyWith(selectedHistoryFilter: filter);
  }

  void setPeriodFilter(String period) {
    state = state.copyWith(periodFilter: period);
  }

  void updateUser({required String fullName, required String role}) {
    state = state.copyWith(
      user: state.user.copyWith(fullName: fullName, role: role),
    );
  }

  void updateSettings({
    bool? biometricEnabled,
    bool? smartSuggestionsEnabled,
    bool? darkModeEnabled,
    String? currency,
  }) {
    state = state.copyWith(
      settings: state.settings.copyWith(
        biometricEnabled: biometricEnabled,
        smartSuggestionsEnabled: smartSuggestionsEnabled,
        darkModeEnabled: darkModeEnabled,
        currency: currency,
      ),
    );
  }

  void addTransaction(TransactionEntry entry) {
    state = state.copyWith(
      transactions: [entry, ...state.transactions],
      currentIndex: 0,
    );
  }
}

class AppState {
  const AppState({
    required this.hasCompletedOnboarding,
    required this.isLoggedIn,
    required this.currentIndex,
    required this.selectedHistoryFilter,
    required this.periodFilter,
    required this.user,
    required this.settings,
    required this.transactions,
  });

  final bool hasCompletedOnboarding;
  final bool isLoggedIn;
  final int currentIndex;
  final String selectedHistoryFilter;
  final String periodFilter;
  final UserProfile user;
  final AppSettings settings;
  final List<TransactionEntry> transactions;

  AppState copyWith({
    bool? hasCompletedOnboarding,
    bool? isLoggedIn,
    int? currentIndex,
    String? selectedHistoryFilter,
    String? periodFilter,
    UserProfile? user,
    AppSettings? settings,
    List<TransactionEntry>? transactions,
  }) {
    return AppState(
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedHistoryFilter:
          selectedHistoryFilter ?? this.selectedHistoryFilter,
      periodFilter: periodFilter ?? this.periodFilter,
      user: user ?? this.user,
      settings: settings ?? this.settings,
      transactions: transactions ?? this.transactions,
    );
  }
}

class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.email,
    required this.role,
  });

  final String fullName;
  final String email;
  final String role;

  UserProfile copyWith({String? fullName, String? email, String? role}) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      role: role ?? this.role,
    );
  }
}

class AppSettings {
  const AppSettings({
    this.biometricEnabled = true,
    this.smartSuggestionsEnabled = true,
    this.darkModeEnabled = false,
    this.currency = 'IDR',
  });

  final bool biometricEnabled;
  final bool smartSuggestionsEnabled;
  final bool darkModeEnabled;
  final String currency;

  AppSettings copyWith({
    bool? biometricEnabled,
    bool? smartSuggestionsEnabled,
    bool? darkModeEnabled,
    String? currency,
  }) {
    return AppSettings(
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      smartSuggestionsEnabled:
          smartSuggestionsEnabled ?? this.smartSuggestionsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      currency: currency ?? this.currency,
    );
  }
}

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
  });

  final String id;
  final String title;
  final String category;
  final int amount;
  final bool isIncome;
  final DateTime date;
  final String note;
  final IconData icon;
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
          tertiary: AppColors.mintStrong,
          surface: AppColors.paper,
          onSurface: AppColors.ink,
          outline: const Color(0xFFBFC9C4),
        );

    final baseTextTheme = ThemeData.light().textTheme;
    final textTheme = baseTextTheme.copyWith(
      displayLarge: baseTextTheme.displayLarge?.copyWith(
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
        letterSpacing: -1.4,
      ),
      displayMedium: baseTextTheme.displayMedium?.copyWith(
        fontWeight: FontWeight.w800,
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
          titleTextStyle: textTheme.headlineMedium?.copyWith(fontSize: 28),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white.withValues(alpha: 0.92),
          indicatorColor: AppColors.mint.withValues(alpha: 0.92),
          labelTextStyle: WidgetStatePropertyAll(textTheme.labelMedium),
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
    final appState = ref.watch(appStateProvider);

    if (!appState.hasCompletedOnboarding) {
      return const OnboardingScreen();
    }

    if (!appState.isLoggedIn) {
      return const LoginScreen();
    }

    return const MoneyTrackerShell();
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
                    const Align(
                      alignment: Alignment.topRight,
                      child: BadgePill(
                        label: 'PLAYSTORE READY FLOW',
                        color: Colors.white,
                        foreground: AppColors.deepTeal,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const HeroPanel(),
                    const SizedBox(height: 28),
                    Text(
                      'Your wealth,\nthoughtfully tracked.',
                      style: theme.textTheme.displayMedium?.copyWith(
                        height: 1.02,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Mulai dari onboarding, login, pencatatan transaksi, insight, profil, sampai logout dengan alur yang jelas dan siap dipresentasikan seperti aplikasi produksi.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: AppColors.ink.withValues(alpha: 0.78),
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const FeatureRow(
                      icon: Icons.flash_on_rounded,
                      title: 'Quick entry',
                      subtitle: 'Tambah transaksi hanya beberapa tap',
                    ),
                    const SizedBox(height: 12),
                    const FeatureRow(
                      icon: Icons.admin_panel_settings_rounded,
                      title: 'Secure account',
                      subtitle: 'Masuk, atur profil, lalu logout dengan aman',
                    ),
                    const SizedBox(height: 28),
                    FilledButton(
                      onPressed: () => ref
                          .read(appStateProvider.notifier)
                          .completeOnboarding(),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.deepTeal,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text('Continue to login'),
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

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _rememberMe = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: 'insan@moneytracker.app');
    _passwordController = TextEditingController(text: 'Insan123!');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDFBF7), Color(0xFFF4EFE7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeroPanel(compact: true),
                const SizedBox(height: 24),
                Text('Welcome back', style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(
                  'Akun demo sudah terisi otomatis supaya alurnya langsung bisa dicoba seperti aplikasi siap upload.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.ink.withValues(alpha: 0.74),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                AppTextField(
                  label: 'Email',
                  controller: _emailController,
                  icon: Icons.alternate_email_rounded,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Password',
                  controller: _passwordController,
                  icon: Icons.lock_rounded,
                  obscureText: true,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      activeColor: AppColors.deepTeal,
                      onChanged: (value) {
                        setState(() {
                          _rememberMe = value ?? true;
                        });
                      },
                    ),
                    const Expanded(
                      child: Text('Keep me signed in on this device'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    ref
                        .read(appStateProvider.notifier)
                        .login(email: _emailController.text.trim());
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(58),
                    backgroundColor: AppColors.deepTeal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Login to dashboard'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    _emailController.text = 'demo@moneytracker.app';
                    _passwordController.text = 'DemoPass2026!';
                    setState(() {});
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(54),
                    side: const BorderSide(color: AppColors.deepTeal),
                  ),
                  child: const Text('Use alternate demo account'),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Default autofill'),
                      SizedBox(height: 8),
                      Text('Email: insan@moneytracker.app'),
                      Text('Password: Insan123!'),
                    ],
                  ),
                ),
              ],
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
    NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final screens = [
      const DashboardScreen(),
      const AddTransactionScreen(),
      const HistoryScreen(),
      const InsightsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: appState.currentIndex, children: screens),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: NavigationBar(
            selectedIndex: appState.currentIndex,
            height: 78,
            onDestinationSelected: (index) =>
                ref.read(appStateProvider.notifier).setCurrentIndex(index),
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
    final appState = ref.watch(appStateProvider);
    final summary = buildSummary(appState.transactions);

    return AppCanvas(
      title: 'Atelier Balance',
      subtitle: 'Saturday, 25 April 2026',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BalanceHeroCard(summary: summary),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  title: 'Add income',
                  subtitle: 'Record new cash-in',
                  icon: Icons.south_west_rounded,
                  color: AppColors.mintStrong,
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(1),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: QuickActionCard(
                  title: 'Go profile',
                  subtitle: 'Profile and settings',
                  icon: Icons.person_outline_rounded,
                  color: AppColors.coralSoft,
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setCurrentIndex(4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionTitle(
            title: 'Monthly pulse',
            actionLabel: 'Open insights',
            onTap: () => ref.read(appStateProvider.notifier).setCurrentIndex(3),
          ),
          const SizedBox(height: 12),
          PulseCard(summary: summary),
          const SizedBox(height: 24),
          SectionTitle(
            title: 'Recent entries',
            actionLabel: 'See journal',
            onTap: () => ref.read(appStateProvider.notifier).setCurrentIndex(2),
          ),
          const SizedBox(height: 12),
          ...appState.transactions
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

class AddTransactionScreen extends ConsumerStatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  ConsumerState<AddTransactionScreen> createState() =>
      _AddTransactionScreenState();
}

class _AddTransactionScreenState extends ConsumerState<AddTransactionScreen> {
  late final TextEditingController _amountController;
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  bool _isIncome = false;
  String _selectedCategory = 'Dining';

  static const _categories = [
    ('Dining', Icons.restaurant_rounded),
    ('Transport', Icons.train_rounded),
    ('Groceries', Icons.local_grocery_store_rounded),
    ('Lifestyle', Icons.spa_rounded),
    ('Income', Icons.wallet_rounded),
    ('Side Income', Icons.laptop_mac_rounded),
  ];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(text: '480000');
    _titleController = TextEditingController(text: 'Team dinner');
    _noteController = TextEditingController(
      text: 'Auto-filled demo entry ready to save',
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
    final theme = Theme.of(context);

    return AppCanvas(
      title: 'New Entry',
      subtitle: 'Form can be submitted now',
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
                  'Amount',
                  style: theme.textTheme.labelLarge?.copyWith(
                    letterSpacing: 1.1,
                    color: AppColors.ink.withValues(alpha: 0.62),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  style: theme.textTheme.displaySmall,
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
                        label: 'Income',
                        selected: _isIncome,
                        color: AppColors.mint,
                        onTap: () {
                          setState(() {
                            _isIncome = true;
                            _selectedCategory = 'Income';
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SegmentButton(
                        label: 'Expense',
                        selected: !_isIncome,
                        color: AppColors.coralSoft,
                        onTap: () {
                          setState(() {
                            _isIncome = false;
                            _selectedCategory = 'Dining';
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
          Text('Transaction title', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Title',
            controller: _titleController,
            icon: Icons.edit_note_rounded,
          ),
          const SizedBox(height: 20),
          Text('Categories', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _categories.map((category) {
              return CategoryChip(
                label: category.$1,
                icon: category.$2,
                active: _selectedCategory == category.$1,
                onTap: () {
                  setState(() {
                    _selectedCategory = category.$1;
                    _isIncome = category.$1.contains('Income');
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          Text('Details', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          const DetailCard(
            title: 'Transaction date',
            value: '25 April 2026',
            icon: Icons.calendar_today_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Notes',
            controller: _noteController,
            icon: Icons.notes_rounded,
          ),
          const SizedBox(height: 28),
          FilledButton(
            onPressed: () {
              final rawAmount = int.tryParse(_amountController.text.trim());
              final title = _titleController.text.trim();
              final note = _noteController.text.trim();

              if (rawAmount == null || rawAmount <= 0 || title.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Isi nominal dan judul transaksi dulu sebelum disimpan.',
                    ),
                  ),
                );
                return;
              }

              final newEntry = TransactionEntry(
                id: 'tx-${DateTime.now().microsecondsSinceEpoch}',
                title: title,
                category: _selectedCategory,
                amount: rawAmount,
                isIncome: _isIncome,
                date: DateTime.now(),
                note: note,
                icon: iconForCategory(_selectedCategory),
              );

              ref.read(appStateProvider.notifier).addTransaction(newEntry);

              setState(() {
                _isIncome = false;
                _selectedCategory = 'Dining';
                _amountController.text = '165000';
                _titleController.text = 'Weekly lunch';
                _noteController.text = 'Ready for the next demo entry';
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$title berhasil ditambahkan ke transaksi.'),
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.deepTeal,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(58),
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

  static const filters = ['All', 'Income', 'Expense', 'Dining', 'Transport'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final filteredTransactions = filterTransactions(
      transactions: appState.transactions,
      filter: appState.selectedHistoryFilter,
    );

    return AppCanvas(
      title: 'Journal',
      subtitle: 'Every movement in one place',
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: filters.map((filter) {
              return FilterChipCard(
                label: filter,
                active: appState.selectedHistoryFilter == filter,
                onTap: () => ref
                    .read(appStateProvider.notifier)
                    .setHistoryFilter(filter),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          HistoryGroup(title: 'Latest records', entries: filteredTransactions),
        ],
      ),
    );
  }
}

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  static const periods = ['Week', 'Month', 'Year'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final summary = buildSummary(appState.transactions);

    return AppCanvas(
      title: 'Insights',
      subtitle: 'Readable financial story',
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
                  'Spent this month',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.ink.withValues(alpha: 0.62),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  formatCurrency(summary.totalExpense),
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  children: periods.map((period) {
                    return FilterChipCard(
                      label: period,
                      active: appState.periodFilter == period,
                      onTap: () => ref
                          .read(appStateProvider.notifier)
                          .setPeriodFilter(period),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const ChartCard(),
          const SizedBox(height: 24),
          Text('Allocations', style: Theme.of(context).textTheme.titleLarge),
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
        ],
      ),
    );
  }
}

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final summary = buildSummary(appState.transactions);

    return AppCanvas(
      title: 'Profile',
      subtitle: 'Account and preferences',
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
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 28,
                      backgroundColor: AppColors.deepTeal,
                      child: Icon(Icons.person_rounded, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appState.user.fullName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(appState.user.email),
                          Text(appState.user.role),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: StatBox(
                        label: 'Balance',
                        value: formatCurrency(summary.balance),
                        color: AppColors.mint,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatBox(
                        label: 'Entries',
                        value: '${appState.transactions.length}',
                        color: AppColors.coralSoft,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SettingsTile(
            icon: Icons.settings_rounded,
            title: 'Open settings',
            subtitle: 'Currency, security, smart suggestions',
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
          const SizedBox(height: 12),
          SettingsTile(
            icon: Icons.edit_rounded,
            title: 'Quick edit profile',
            subtitle: 'Update display name and role',
            onTap: () {
              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (context) => const EditProfileSheet(),
              );
            },
          ),
          const SizedBox(height: 12),
          SettingsTile(
            icon: Icons.logout_rounded,
            title: 'Logout',
            subtitle: 'Return to login screen',
            onTap: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout now?'),
                  content: const Text(
                    'This will return you to the login screen while keeping demo data in place.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );

              if (confirmed == true && context.mounted) {
                ref.read(appStateProvider.notifier).logout();
              }
            },
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appStateProvider).settings;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Automation and preferences',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.biometricEnabled,
                  activeThumbColor: AppColors.deepTeal,
                  title: const Text('Biometric lock'),
                  subtitle: const Text('Ready for secure sign-in flow'),
                  onChanged: (value) => ref
                      .read(appStateProvider.notifier)
                      .updateSettings(biometricEnabled: value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.smartSuggestionsEnabled,
                  activeThumbColor: AppColors.deepTeal,
                  title: const Text('Smart suggestions'),
                  subtitle: const Text(
                    'Show habit hints like a production app',
                  ),
                  onChanged: (value) => ref
                      .read(appStateProvider.notifier)
                      .updateSettings(smartSuggestionsEnabled: value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: settings.darkModeEnabled,
                  activeThumbColor: AppColors.deepTeal,
                  title: const Text('Dark mode toggle'),
                  subtitle: const Text(
                    'Preference is clickable and stored in memory',
                  ),
                  onChanged: (value) => ref
                      .read(appStateProvider.notifier)
                      .updateSettings(darkModeEnabled: value),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: settings.currency,
                  decoration: const InputDecoration(labelText: 'Currency'),
                  items: const [
                    DropdownMenuItem(value: 'IDR', child: Text('IDR - Rupiah')),
                    DropdownMenuItem(value: 'USD', child: Text('USD - Dollar')),
                    DropdownMenuItem(
                      value: 'SGD',
                      child: Text('SGD - Singapore Dollar'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      ref
                          .read(appStateProvider.notifier)
                          .updateSettings(currency: value);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EditProfileSheet extends ConsumerStatefulWidget {
  const EditProfileSheet({super.key});

  @override
  ConsumerState<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends ConsumerState<EditProfileSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _roleController;

  @override
  void initState() {
    super.initState();
    final user = ref.read(appStateProvider).user;
    _nameController = TextEditingController(text: user.fullName);
    _roleController = TextEditingController(text: user.role);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Update profile', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          AppTextField(
            label: 'Full name',
            controller: _nameController,
            icon: Icons.person_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Role',
            controller: _roleController,
            icon: Icons.badge_rounded,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              ref
                  .read(appStateProvider.notifier)
                  .updateUser(
                    fullName: _nameController.text.trim(),
                    role: _roleController.text.trim(),
                  );
              Navigator.of(context).pop();
            },
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
              backgroundColor: AppColors.deepTeal,
              foregroundColor: Colors.white,
            ),
            child: const Text('Save profile'),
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
    required this.profileName,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final String profileName;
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
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.deepTeal,
                    child: Text(
                      initialsFor(profileName),
                      style: const TextStyle(color: Colors.white),
                    ),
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

class HeroPanel extends StatelessWidget {
  const HeroPanel({this.compact = false, super.key});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: compact ? 180 : 260,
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
            child: DecorativeOrb(
              size: compact ? 60 : 88,
              color: AppColors.coral.withValues(alpha: 0.92),
            ),
          ),
          Positioned(
            left: 22,
            bottom: 24,
            child: DecorativeOrb(
              size: compact ? 82 : 116,
              color: AppColors.mint.withValues(alpha: 0.78),
            ),
          ),
          Positioned(
            right: 24,
            bottom: 32,
            child: Container(
              width: compact ? 132 : 154,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.show_chart_rounded, color: Colors.white, size: 28),
                  SizedBox(height: 16),
                  Text(
                    '+12%',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'smarter this month',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureRow extends StatelessWidget {
  const FeatureRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.softSurface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppColors.deepTeal),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(subtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BadgePill extends StatelessWidget {
  const BadgePill({
    required this.label,
    required this.color,
    required this.foreground,
    super.key,
  });

  final String label;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class BalanceHeroCard extends StatelessWidget {
  const BalanceHeroCard({required this.summary, super.key});

  final FinanceSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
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
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            formatCurrency(summary.balance),
            style: Theme.of(
              context,
            ).textTheme.displayMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: StatChip(
                  label: 'Income',
                  value: formatCurrency(summary.totalIncome),
                  background: AppColors.mint.withValues(alpha: 0.18),
                  foreground: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatChip(
                  label: 'Expense',
                  value: formatCurrency(summary.totalExpense),
                  background: Colors.white.withValues(alpha: 0.12),
                  foreground: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PulseCard extends StatelessWidget {
  const PulseCard({required this.summary, super.key});

  final FinanceSummary summary;

  @override
  Widget build(BuildContext context) {
    final progress = summary.totalIncome == 0
        ? 0.0
        : (summary.totalExpense / summary.totalIncome).clamp(0.0, 1.0);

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
            'This month you spent ${(progress * 100).round()}% of your income flow.',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 14,
              backgroundColor: AppColors.coralSoft,
              color: AppColors.deepTeal,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Profile, settings, and logout sudah aktif. Form transaksi juga siap lanjut ke penyimpanan interaktif.',
          ),
        ],
      ),
    );
  }
}

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}

class SegmentButton extends StatelessWidget {
  const SegmentButton({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: 52,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? color : AppColors.softSurface,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(label, style: Theme.of(context).textTheme.labelLarge),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    required this.label,
    required this.icon,
    required this.onTap,
    this.active = false,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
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
                Text(title),
                const SizedBox(height: 6),
                Text(value, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    required this.controller,
    required this.icon,
    this.obscureText = false,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class FilterChipCard extends StatelessWidget {
  const FilterChipCard({
    required this.label,
    required this.onTap,
    this.active = false,
    super.key,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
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
      ),
    );
  }
}

class HistoryGroup extends StatelessWidget {
  const HistoryGroup({required this.title, required this.entries, super.key});

  final String title;
  final List<TransactionEntry> entries;

  @override
  Widget build(BuildContext context) {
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
          Text(title, style: Theme.of(context).textTheme.titleLarge),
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
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text('${entry.category} - ${formatDateLabel(entry.date)}'),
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

class ChartCard extends StatelessWidget {
  const ChartCard({super.key});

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
            children: chartBars.map((bar) {
              return Expanded(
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
                            MiniBar(
                              heightFactor: bar.income,
                              color: AppColors.mintStrong,
                            ),
                            const SizedBox(width: 8),
                            MiniBar(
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
              );
            }).toList(),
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
            Expanded(child: Text(label)),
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

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(26),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.softSurface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: AppColors.deepTeal),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(subtitle),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class StatBox extends StatelessWidget {
  const StatBox({
    required this.label,
    required this.value,
    required this.color,
    super.key,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 6),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}

class StatChip extends StatelessWidget {
  const StatChip({
    required this.label,
    required this.value,
    required this.background,
    required this.foreground,
    super.key,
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

class MiniBar extends StatelessWidget {
  const MiniBar({required this.heightFactor, required this.color, super.key});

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

class DecorativeOrb extends StatelessWidget {
  const DecorativeOrb({required this.size, required this.color, super.key});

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
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        TextButton(onPressed: onTap, child: Text(actionLabel)),
      ],
    );
  }
}

class FinanceSummary {
  const FinanceSummary({
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
  });

  final int totalIncome;
  final int totalExpense;
  final int balance;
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

  return FinanceSummary(
    totalIncome: income,
    totalExpense: expense,
    balance: income - expense,
  );
}

List<TransactionEntry> filterTransactions({
  required List<TransactionEntry> transactions,
  required String filter,
}) {
  if (filter == 'All') {
    return transactions;
  }
  if (filter == 'Income') {
    return transactions.where((tx) => tx.isIncome).toList();
  }
  if (filter == 'Expense') {
    return transactions.where((tx) => !tx.isIncome).toList();
  }
  return transactions.where((tx) => tx.category == filter).toList();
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

String formatDateLabel(DateTime date) {
  final months = [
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
  ];
  return '${date.day} ${months[date.month - 1]}';
}

IconData iconForCategory(String category) {
  switch (category) {
    case 'Dining':
      return Icons.restaurant_rounded;
    case 'Transport':
      return Icons.train_rounded;
    case 'Groceries':
      return Icons.local_grocery_store_rounded;
    case 'Lifestyle':
      return Icons.spa_rounded;
    case 'Income':
      return Icons.wallet_rounded;
    case 'Side Income':
      return Icons.laptop_mac_rounded;
    default:
      return Icons.payments_rounded;
  }
}

String initialsFor(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.length == 1) {
    return parts.first.substring(0, 1).toUpperCase();
  }
  return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
      .toUpperCase();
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
