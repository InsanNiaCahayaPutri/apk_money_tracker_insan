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

  bool get isEnglish => !['id', 'ms'].contains(languageCode);
  bool get isMalay => languageCode == 'ms';

  String get appName => 'SanMoney Tracker';
  String get appDescription => switch (languageCode) {
      'id' =>
        'Catat arus uang harian, pantau pengeluaran, dan jaga keuangan tetap rapi.',
      'ms' =>
        'Catat aliran wang harian, pantau perbelanjaan, dan kekalkan kewangan yang teratur.',
      _ =>
        'Track daily money flow, monitor spending, and keep your finances in order.',
    };
  String get splashLoading => switch (languageCode) {
      'id' => 'Menyiapkan semuanya untuk kamu',
      'ms' => 'Sedang menyediakan semuanya untuk anda',
      _ => 'Getting everything ready for you',
    };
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
    'food' => languageCode == 'id'
        ? 'Makan & Minum'
        : (isMalay ? 'Makan & Minum' : 'Food & Drink'),
    'transport' => languageCode == 'id'
        ? 'Transportasi'
        : (isMalay ? 'Pengangkutan' : 'Transportation'),
    'groceries' => languageCode == 'id'
        ? 'Belanja Rumah'
        : (isMalay ? 'Barangan Rumah' : 'Home Groceries'),
    'lifestyle' => languageCode == 'id'
        ? 'Gaya Hidup'
        : (isMalay ? 'Gaya Hidup' : 'Lifestyle'),
    'bills' => languageCode == 'id'
        ? 'Tagihan'
        : (isMalay ? 'Bil' : 'Bills'),
    'shopping' => languageCode == 'id'
        ? 'Belanja'
        : (isMalay ? 'Membeli-belah' : 'Shopping'),
    'health' => languageCode == 'id'
        ? 'Kesehatan'
        : (isMalay ? 'Kesihatan' : 'Health'),
    'education' => languageCode == 'id'
        ? 'Pendidikan'
        : (isMalay ? 'Pendidikan' : 'Education'),
    'entertainment' => languageCode == 'id'
        ? 'Hiburan'
        : (isMalay ? 'Hiburan' : 'Entertainment'),
    'salary' => languageCode == 'id'
        ? 'Gaji'
        : (isMalay ? 'Gaji' : 'Salary'),
    'freelance' => isMalay ? 'Kerja Bebas' : (languageCode == 'id' ? 'Freelance' : 'Freelance'),
    'bonus' => isMalay ? 'Bonus' : (languageCode == 'id' ? 'Bonus' : 'Bonus'),
    'investment' => languageCode == 'id'
        ? 'Investasi'
        : (isMalay ? 'Pelaburan' : 'Investment'),
    'gift' => languageCode == 'id'
        ? 'Hadiah'
        : (isMalay ? 'Hadiah' : 'Gift'),
    'opening_balance' => languageCode == 'id'
        ? 'Saldo Awal'
        : (isMalay ? 'Baki Permulaan' : 'Opening Balance'),
    _ => key,
  };

  String accountLabel(String key) => switch (key) {
    'main_account' => isEnglish ? 'Main Account' : 'Akun Utama',
    'income_wallet' => isEnglish ? 'Income Wallet' : 'Dompet Pemasukan',
    'payroll_account' => isEnglish ? 'Payroll Account' : 'Akun Payroll',
    _ => key,
  };

  String filterLabel(String key) => switch (key) {
    'all' => languageCode == 'id'
        ? 'Semua'
        : (isMalay ? 'Semua' : 'All'),
    'income' => languageCode == 'id'
        ? 'Pemasukan'
        : (isMalay ? 'Pendapatan' : 'Income'),
    'expense' => languageCode == 'id'
        ? 'Pengeluaran'
        : (isMalay ? 'Perbelanjaan' : 'Expense'),
    'food' => categoryLabel('food'),
    'transport' => categoryLabel('transport'),
    'groceries' => categoryLabel('groceries'),
    'lifestyle' => categoryLabel('lifestyle'),
    'bills' => categoryLabel('bills'),
    'shopping' => categoryLabel('shopping'),
    'health' => categoryLabel('health'),
    'education' => categoryLabel('education'),
    'entertainment' => categoryLabel('entertainment'),
    'salary' => categoryLabel('salary'),
    'freelance' => categoryLabel('freelance'),
    'bonus' => categoryLabel('bonus'),
    'investment' => categoryLabel('investment'),
    'gift' => categoryLabel('gift'),
    _ => key,
  };

  String periodLabel(String key) => switch (key) {
    'weekly' => languageCode == 'id'
        ? 'Mingguan'
        : (isMalay ? 'Mingguan' : 'Weekly'),
    'monthly' => languageCode == 'id'
        ? 'Bulanan'
        : (isMalay ? 'Bulanan' : 'Monthly'),
    'yearly' => languageCode == 'id'
        ? 'Tahunan'
        : (isMalay ? 'Tahunan' : 'Yearly'),
    _ => key,
  };

  String translatedRole(String value) =>
      value == 'Karyawan Swasta' && isEnglish ? 'Private Employee' : value;

  String translatedJoinedLabel(String value) =>
      value == 'Bergabung sejak Januari 2026' && isEnglish
      ? 'Joined since January 2026'
      : value;
}
