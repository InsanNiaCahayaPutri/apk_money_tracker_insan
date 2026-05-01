import 'package:flutter/widgets.dart';

class AppLanguageScope extends InheritedWidget {
  const AppLanguageScope({
    required this.strings,
    required super.child,
    super.key,
  });

  final AppStrings strings;

  static AppStrings of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<AppLanguageScope>();
    return scope?.strings ?? const AppStrings(languageCode: 'id');
  }

  @override
  bool updateShouldNotify(AppLanguageScope oldWidget) =>
      oldWidget.strings.languageCode != strings.languageCode;
}

extension AppStringsContext on BuildContext {
  AppStrings get strings => AppLanguageScope.of(this);
}

class AppStrings {
  const AppStrings({required this.languageCode});

  final String languageCode;

  bool get isEnglish => languageCode == 'en';

  String get appName => 'Insan Money Tracker';
  String get appDescription => isEnglish
      ? 'Track daily money flow, monitor spending, and keep your finances in order.'
      : 'Catat arus uang harian, pantau pengeluaran, dan jaga keuangan tetap rapi.';
  String get splashLoading => isEnglish
      ? 'Getting everything ready for you'
      : 'Menyiapkan semuanya untuk kamu';
  String get splashIconPlaceholder => isEnglish ? 'Logo' : 'Logo';

  String get onboardingDailyBadge =>
      isEnglish ? 'DAILY TRANSACTIONS' : 'TRANSAKSI HARIAN';
  String get onboardingStatsBadge =>
      isEnglish ? 'STATISTICS & REPORTS' : 'STATISTIK & LAPORAN';
  String get onboardingSetupBadge =>
      isEnglish ? 'FIRST SETUP' : 'SETUP PERTAMA';
  String get onboardingSwipeHint => isEnglish
      ? 'Swipe to preview the main features before you continue.'
      : 'Geser untuk melihat fitur utama sebelum lanjut masuk.';

  String get onboardingTitleOne => isEnglish
      ? 'Track money in and out without the hassle.'
      : 'Catat uang masuk dan keluar tanpa ribet.';
  String get onboardingBodyOne => isEnglish
      ? 'From daily needs, salary, bonuses, to freelance income. Every transaction stays organized in one app.'
      : 'Mulai dari kebutuhan harian, gaji, bonus, sampai pemasukan freelance. Semua transaksi tersusun rapi di satu aplikasi.';
  String get onboardingTitleTwo => isEnglish
      ? 'See financial stats that actually help.'
      : 'Lihat statistik yang benar-benar membantu.';
  String get onboardingBodyTwo => isEnglish
      ? 'Monitor cash flow, spending habits, and personal financial reports in a light and readable layout.'
      : 'Pantau arus kas, kebiasaan belanja, dan laporan keuangan pribadi dengan tampilan yang ringan dan mudah dibaca.';
  String get onboardingTitleThree => isEnglish
      ? 'Start from an opening balance that matches your reality.'
      : 'Mulai dari saldo awal yang sesuai kondisi kamu.';
  String get onboardingBodyThree => isEnglish
      ? 'After signing in or registering, set your opening balance so the dashboard and reports start from real numbers.'
      : 'Setelah masuk atau daftar, kamu bisa atur saldo awal supaya dashboard dan laporan langsung menghitung dari angka nyata.';
  String get nextSlide =>
      isEnglish ? 'Continue to next slide' : 'Lanjut slide berikutnya';
  String get continueToSignIn =>
      isEnglish ? 'Continue to sign-in methods' : 'Lanjut ke metode masuk';
  String get onboardingCardTitle =>
      isEnglish ? 'What you can do here' : 'Yang bisa kamu lakukan';
  String get onboardingCardHighlight => isEnglish
      ? 'Daily records, monthly reports, and balances that update automatically.'
      : 'Catatan harian, laporan bulanan, dan saldo yang terbarui otomatis.';
  String get onboardingCardHint => isEnglish
      ? 'Everything is prepared so you can start tracking right away.'
      : 'Semuanya disiapkan supaya kamu bisa langsung mulai mencatat.';

  String get home => isEnglish ? 'Home' : 'Beranda';
  String get transactions => isEnglish ? 'Transactions' : 'Transaksi';
  String get journal => isEnglish ? 'Journal' : 'Jurnal';
  String get statistics => isEnglish ? 'Statistics' : 'Statistik';
  String get profile => isEnglish ? 'Profile' : 'Profil';

  String categoryLabel(String key) => switch (key) {
    'food' => isEnglish ? 'Food & Drink' : 'Makan & Minum',
    'transport' => isEnglish ? 'Transportation' : 'Transportasi',
    'groceries' => isEnglish ? 'Home Groceries' : 'Belanja Rumah',
    'lifestyle' => isEnglish ? 'Lifestyle' : 'Gaya Hidup',
    'salary' => isEnglish ? 'Salary' : 'Gaji',
    'freelance' => 'Freelance',
    'bonus' => isEnglish ? 'Bonus' : 'Bonus',
    'opening_balance' => isEnglish ? 'Opening Balance' : 'Saldo Awal',
    _ => key,
  };

  String accountLabel(String key) => switch (key) {
    'main_account' => isEnglish ? 'Main Account' : 'Akun Utama',
    'income_wallet' => isEnglish ? 'Income Wallet' : 'Dompet Pemasukan',
    'payroll_account' => isEnglish ? 'Payroll Account' : 'Akun Payroll',
    _ => key,
  };

  String filterLabel(String key) => switch (key) {
    'all' => isEnglish ? 'All' : 'Semua',
    'income' => isEnglish ? 'Income' : 'Pemasukan',
    'expense' => isEnglish ? 'Expense' : 'Pengeluaran',
    'food' => categoryLabel('food'),
    'transport' => categoryLabel('transport'),
    'groceries' => categoryLabel('groceries'),
    'lifestyle' => categoryLabel('lifestyle'),
    'salary' => categoryLabel('salary'),
    'freelance' => categoryLabel('freelance'),
    'bonus' => categoryLabel('bonus'),
    _ => key,
  };

  String periodLabel(String key) => switch (key) {
    'weekly' => isEnglish ? 'Weekly' : 'Mingguan',
    'monthly' => isEnglish ? 'Monthly' : 'Bulanan',
    'yearly' => isEnglish ? 'Yearly' : 'Tahunan',
    _ => key,
  };

  String translatedRole(String value) =>
      value == 'Karyawan Swasta' && isEnglish ? 'Private Employee' : value;

  String translatedJoinedLabel(String value) =>
      value == 'Bergabung sejak Januari 2026' && isEnglish
      ? 'Joined since January 2026'
      : value;
}
