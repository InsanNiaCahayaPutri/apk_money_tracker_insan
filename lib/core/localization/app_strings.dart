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

  static const _supported = {
    'id',
    'en',
    'ms',
    'es',
    'fr',
    'de',
    'ar',
    'hi',
    'ja',
    'ko',
    'zh',
    'th',
  };

  String _lang() => _supported.contains(languageCode) ? languageCode : 'en';

  String tr(String key) {
    final lang = _lang();
    final table = _translations[key] ?? _extraTranslations[key];
    if (table == null) {
      return key;
    }
    return table[lang] ?? table['en'] ?? key;
  }

  String get appName => 'SanMoney Tracker';
  String get appDescription => tr('app_description');
  String get splashLoading => tr('splash_loading');
  String get splashIconPlaceholder => 'Logo';

  String get onboardingDailyBadge => tr('onboarding_daily_badge');
  String get onboardingStatsBadge => tr('onboarding_stats_badge');
  String get onboardingSetupBadge => tr('onboarding_setup_badge');
  String get onboardingSwipeHint => tr('onboarding_swipe_hint');
  String get onboardingTitleOne => tr('onboarding_title_one');
  String get onboardingBodyOne => tr('onboarding_body_one');
  String get onboardingTitleTwo => tr('onboarding_title_two');
  String get onboardingBodyTwo => tr('onboarding_body_two');
  String get onboardingTitleThree => tr('onboarding_title_three');
  String get onboardingBodyThree => tr('onboarding_body_three');
  String get nextSlide => tr('next_slide');
  String get continueToSignIn => tr('continue_to_signin');
  String get onboardingCardTitle => tr('onboarding_card_title');
  String get onboardingCardHighlight => tr('onboarding_card_highlight');
  String get onboardingCardHint => tr('onboarding_card_hint');

  String get home => tr('nav_home');
  String get transactions => tr('nav_transactions');
  String get journal => tr('nav_journal');
  String get statistics => tr('nav_statistics');
  String get profile => tr('nav_profile');
  String get dashboardTitle => tr('dashboard_title');
  String get dashboardRecent => tr('dashboard_recent');
  String get dashboardOpenJournal => tr('dashboard_open_journal');
  String get entryTitle => tr('entry_title');
  String get entrySubtitle => tr('entry_subtitle');
  String get journalTitle => tr('journal_title');
  String get journalSubtitle => tr('journal_subtitle');
  String get statisticsTitle => tr('statistics_title');
  String get statisticsSubtitle => tr('statistics_subtitle');
  String get profileTitle => tr('profile_title');
  String get profileSubtitle => tr('profile_subtitle');
  String get settingsTitle => tr('settings_title');
  String get dashboardAccessLabel => tr('dashboard_access_label');
  String get dashboardAddTransactionTitle =>
      tr('dashboard_add_transaction_title');
  String get dashboardAddTransactionSubtitle =>
      tr('dashboard_add_transaction_subtitle');
  String get dashboardOpenStatisticsTitle =>
      tr('dashboard_open_statistics_title');
  String get dashboardOpenStatisticsSubtitle =>
      tr('dashboard_open_statistics_subtitle');
  String get dashboardEmptyState => tr('dashboard_empty_state');
  String promoTitle(int index) => tr('promo_title_${index + 1}');
  String promoSubtitle(int index) => tr('promo_subtitle_${index + 1}');
  String get profileAccountInformation => tr('profile_account_information');
  String get profileCurrentBalance => tr('profile_current_balance');
  String get profileTotalTransactions => tr('profile_total_transactions');
  String get profileUpdateTitle => tr('profile_update_title');
  String get profileUpdateSubtitle => tr('profile_update_subtitle');
  String get profileSettingsTitle => tr('profile_settings_title');
  String get profileSettingsSubtitle => tr('profile_settings_subtitle');
  String get profileSignOutTitle => tr('profile_signout_title');
  String get profileSignOutBody => tr('profile_signout_body');
  String get cancelLabel => tr('cancel_label');
  String get signOutLabel => tr('signout_label');
  String get fullNameLabel => tr('full_name_label');
  String get roleLabel => tr('role_label');
  String get phoneLabel => tr('phone_label');
  String get cityLabel => tr('city_label');
  String get saveProfileChangesLabel => tr('save_profile_changes_label');
  String get settingsIntro => tr('settings_intro');
  String get settingsSecurityTitle => tr('settings_security_title');
  String get settingsBiometricTitle => tr('settings_biometric_title');
  String get settingsBiometricSubtitle => tr('settings_biometric_subtitle');
  String get settingsReminderTitle => tr('settings_reminder_title');
  String get settingsReminderSubtitle => tr('settings_reminder_subtitle');
  String get settingsBudgetAlertTitle => tr('settings_budget_alert_title');
  String get settingsBudgetAlertSubtitle =>
      tr('settings_budget_alert_subtitle');
  String get settingsSuggestionTitle => tr('settings_suggestion_title');
  String get settingsSuggestionSubtitle => tr('settings_suggestion_subtitle');
  String get settingsDarkModeTitle => tr('settings_dark_mode_title');
  String get settingsDarkModeSubtitle => tr('settings_dark_mode_subtitle');
  String get settingsPreferencesTitle => tr('settings_preferences_title');
  String get settingsPrimaryCurrencyLabel =>
      tr('settings_primary_currency_label');
  String get settingsAppLanguageLabel => tr('settings_app_language_label');
  String get settingsReportFrequencyLabel =>
      tr('settings_report_frequency_label');
  String get settingsSupportTitle => tr('settings_support_title');
  String get supportHelpCenterTitle => tr('support_help_center_title');
  String get supportHelpCenterSubtitle => tr('support_help_center_subtitle');
  String get supportHelpCenterBody => tr('support_help_center_body');
  String get supportContactTitle => tr('support_contact_title');
  String get supportContactSubtitle => tr('support_contact_subtitle');
  String get supportContactBody => tr('support_contact_body');
  String get supportGuideTitle => tr('support_guide_title');
  String get supportGuideSubtitle => tr('support_guide_subtitle');
  String get supportGuideBody => tr('support_guide_body');
  String get supportActionLabel => tr('support_action_label');
  String get supportActionFeedback => tr('support_action_feedback');
  String get appVersionLabel => tr('app_version_label');
  String get latestBuildLabel => tr('latest_build_label');

  String languageName(String code) => switch (code) {
    'id' => tr('language_name_id'),
    'en' => tr('language_name_en'),
    'ms' => tr('language_name_ms'),
    'es' => tr('language_name_es'),
    'fr' => tr('language_name_fr'),
    'de' => tr('language_name_de'),
    'ar' => tr('language_name_ar'),
    'hi' => tr('language_name_hi'),
    'ja' => tr('language_name_ja'),
    'ko' => tr('language_name_ko'),
    'zh' => tr('language_name_zh'),
    'th' => tr('language_name_th'),
    _ => code.toUpperCase(),
  };

  String transactionEntriesCount(int count) => '$count ${tr('entries_label')}';

  String categoryLabel(String key) => switch (key) {
    'food' => tr('cat_food'),
    'transport' => tr('cat_transport'),
    'groceries' => tr('cat_groceries'),
    'lifestyle' => tr('cat_lifestyle'),
    'bills' => tr('cat_bills'),
    'shopping' => tr('cat_shopping'),
    'health' => tr('cat_health'),
    'education' => tr('cat_education'),
    'entertainment' => tr('cat_entertainment'),
    'salary' => tr('cat_salary'),
    'freelance' => tr('cat_freelance'),
    'bonus' => tr('cat_bonus'),
    'investment' => tr('cat_investment'),
    'gift' => tr('cat_gift'),
    'opening_balance' => tr('cat_opening_balance'),
    _ => key,
  };

  String accountLabel(String key) => switch (key) {
    'main_account' => tr('account_main'),
    'income_wallet' => tr('account_income_wallet'),
    'payroll_account' => tr('account_payroll'),
    _ => key,
  };

  String filterLabel(String key) => switch (key) {
    'all' => tr('filter_all'),
    'income' => tr('filter_income'),
    'expense' => tr('filter_expense'),
    _ => categoryLabel(key),
  };

  String periodLabel(String key) => switch (key) {
    'weekly' => tr('period_weekly'),
    'monthly' => tr('period_monthly'),
    'yearly' => tr('period_yearly'),
    _ => key,
  };

  String translatedRole(String value) =>
      value == 'Karyawan Swasta' ? tr('role_private_employee') : value;

  String translatedJoinedLabel(String value) =>
      value == 'Bergabung sejak Januari 2026' ? tr('joined_since') : value;

  static const Map<String, Map<String, String>> _extraTranslations = {
    'common_edit_transaction': {
      'id': 'Edit transaksi',
      'en': 'Edit transaction',
    },
    'common_transaction_title': {
      'id': 'Nama transaksi',
      'en': 'Transaction title',
    },
    'common_amount': {'id': 'Nominal', 'en': 'Amount'},
    'common_note': {'id': 'Catatan', 'en': 'Note'},
    'common_complete_title_amount': {
      'id': 'Lengkapi nama dan nominal terlebih dahulu.',
      'en': 'Complete the title and amount first.',
    },
    'common_save_changes': {'id': 'Simpan perubahan', 'en': 'Save changes'},
    'common_available_balance': {
      'id': 'Saldo tersedia',
      'en': 'Available balance',
    },
    'common_no_balance': {'id': 'Belum ada saldo', 'en': 'No balance yet'},
    'common_income_this_month': {
      'id': 'Pemasukan bulan ini',
      'en': 'Income this month',
    },
    'common_expense_this_month': {
      'id': 'Pengeluaran bulan ini',
      'en': 'Expense this month',
    },
    'common_no_data': {'id': 'Belum ada data', 'en': 'No data yet'},
    'common_stable': {'id': 'Stabil', 'en': 'Stable'},
    'common_cash_flow_this_month': {
      'id': 'arus kas bulan ini',
      'en': 'cash flow this month',
    },
    'stats_active_period_report': {
      'id': 'Laporan periode aktif',
      'en': 'Active period report',
    },
    'stats_current_net_balance': {
      'id': 'Saldo bersih saat ini',
      'en': 'Current net balance',
    },
    'stats_no_balance_recorded': {
      'id': 'Belum ada saldo tercatat',
      'en': 'No balance recorded yet',
    },
    'stats_income_side': {'id': 'Sisi masuk', 'en': 'Income side'},
    'stats_expense_side': {'id': 'Sisi keluar', 'en': 'Expense side'},
    'stats_financial_summary': {
      'id': 'Ringkasan nominal',
      'en': 'Financial summary',
    },
    'stats_income_recorded': {
      'id': 'Pemasukan tercatat',
      'en': 'Income recorded',
    },
    'stats_expense_recorded': {
      'id': 'Pengeluaran tercatat',
      'en': 'Expense recorded',
    },
    'stats_net_result': {'id': 'Hasil bersih', 'en': 'Net result'},
    'stats_savings_rate_prefix': {
      'id': 'Tingkat tabungan',
      'en': 'Savings rate',
    },
    'stats_savings_rate_suffix': {
      'id': 'dari total pemasukan periode ini.',
      'en': 'of total income in this period.',
    },
    'stats_chart_report_activation': {
      'id':
          'Grafik dan laporan akan aktif otomatis setelah saldo awal atau transaksi pertama disimpan.',
      'en':
          'Charts and reports will activate automatically after the opening balance or first transaction is saved.',
    },
    'stats_cash_flow_chart': {'id': 'Grafik arus kas', 'en': 'Cash flow chart'},
    'stats_financial_report': {
      'id': 'Laporan keuangan',
      'en': 'Financial report',
    },
    'stats_report_cards_empty': {
      'id':
          'Kartu laporan keuangan akan muncul setelah saldo awal atau transaksi pertama disimpan.',
      'en':
          'Financial report cards will appear after you save the first balance or transaction.',
    },
    'stats_pdf_export_feedback': {
      'id':
          'Ekspor PDF bisa dihubungkan di sini saat file laporan sudah disiapkan.',
      'en': 'PDF export can be connected here when report files are ready.',
    },
    'stats_csv_export_feedback': {
      'id':
          'Ekspor CSV bisa dihubungkan di sini saat data transaksi sudah disiapkan.',
      'en':
          'CSV export can be connected here when transaction data is prepared.',
    },
    'stats_balance_position': {'id': 'Posisi saldo', 'en': 'Balance position'},
    'stats_balance_position_subtitle': {
      'id':
          'Menampilkan posisi akhir berdasarkan uang yang tercatat pada sesi ini.',
      'en': 'Shows the final position based on recorded money in this session.',
    },
    'stats_operational_inflow': {
      'id': 'Arus masuk operasional',
      'en': 'Operational inflow',
    },
    'stats_operational_inflow_subtitle': {
      'id': 'Menyorot seluruh pergerakan pemasukan dari entri transaksi.',
      'en':
          'Highlights all income movement collected from transaction entries.',
    },
    'stats_operational_outflow': {
      'id': 'Arus keluar operasional',
      'en': 'Operational outflow',
    },
    'stats_operational_outflow_subtitle': {
      'id':
          'Menyorot seluruh pergerakan pengeluaran yang mengurangi saldo tersedia.',
      'en':
          'Highlights all spending movement that reduced the available balance.',
    },
    'stats_no_chart_data': {
      'id':
          'Belum ada data grafik. Simpan saldo awal atau transaksi pertama supaya grafik arus kas mulai membaca aktivitas keuanganmu.',
      'en':
          'No chart data yet. Save your opening balance or first transaction so the cash flow chart can start reading your activity.',
    },
    'stats_period_insights': {
      'id': 'Insight periode ini',
      'en': 'Period insights',
    },
    'stats_no_transactions_insight': {
      'id':
          'Belum ada transaksi yang bisa dianalisis. Setelah saldo awal dan transaksi pertama disimpan, insight akan terisi otomatis.',
      'en':
          'No transactions are available to analyze yet. Once the opening balance and first transaction are saved, this section will update automatically.',
    },
    'stats_cash_flow_summary': {
      'id': 'Ringkasan arus kas',
      'en': 'Cash flow summary',
    },
    'stats_cash_flow_summary_prefix': {
      'id': 'Pemasukan mencapai',
      'en': 'Income reached',
    },
    'stats_cash_flow_summary_middle': {
      'id': 'sementara pengeluaran berada di',
      'en': 'while expenses stayed at',
    },
    'stats_cash_flow_summary_suffix': {
      'id': 'pada periode aktif.',
      'en': 'in the active period.',
    },
    'stats_balance_condition': {
      'id': 'Kondisi saldo',
      'en': 'Balance condition',
    },
    'stats_balance_condition_positive': {
      'id':
          'Saldo masih berada di zona aman. Pengeluaran belum melebihi total pemasukan yang sudah dicatat.',
      'en':
          'Your balance is still in a healthy zone because spending has not passed the recorded income.',
    },
    'stats_balance_condition_negative': {
      'id':
          'Pengeluaran sudah melampaui pemasukan. Perlu evaluasi kategori dengan beban tertinggi.',
      'en':
          'Expenses have exceeded income. Review the categories with the biggest pressure first.',
    },
    'stats_update_behavior': {
      'id': 'Pembaruan insight',
      'en': 'Update behavior',
    },
    'stats_update_behavior_body': {
      'id':
          'Insight ini akan berubah otomatis setiap kali ada transaksi baru yang masuk ke jurnal.',
      'en':
          'These insights refresh automatically whenever a new transaction is added to your journal.',
    },
    'dashboard_access_label': {
      'id': 'Akses Pencatatan & Laporan',
      'en': 'Recording & Report Access',
      'ms': 'Akses Catatan & Laporan',
      'es': 'Acceso a registros e informes',
      'fr': 'Acces aux enregistrements et rapports',
      'de': 'Zugriff auf Erfassung und Berichte',
      'ar': 'الوصول إلى التسجيل والتقارير',
      'hi': 'रिकॉर्ड और रिपोर्ट एक्सेस',
      'ja': '記録とレポートへのアクセス',
      'ko': '기록 및 보고서 접근',
      'zh': '记录与报告入口',
      'th': 'การเข้าถึงการบันทึกและรายงาน',
    },
    'dashboard_add_transaction_title': {
      'id': 'Tambah transaksi',
      'en': 'Add transaction',
      'ms': 'Tambah transaksi',
      'es': 'Agregar transaccion',
      'fr': 'Ajouter une transaction',
      'de': 'Transaktion hinzufuegen',
      'ar': 'إضافة معاملة',
      'hi': 'लेनदेन जोड़ें',
      'ja': '取引を追加',
      'ko': '거래 추가',
      'zh': '添加交易',
      'th': 'เพิ่มธุรกรรม',
    },
    'dashboard_add_transaction_subtitle': {
      'id':
          'Buka form transaksi untuk mencatat pemasukan atau pengeluaran dalam satu tempat.',
      'en':
          'Open the transaction form to record income or expenses in one place.',
      'ms':
          'Buka borang transaksi untuk merekod pendapatan atau perbelanjaan di satu tempat.',
      'es':
          'Abre el formulario para registrar ingresos o gastos en un solo lugar.',
      'fr':
          'Ouvrez le formulaire pour enregistrer revenus ou depenses au meme endroit.',
      'de':
          'Oeffne das Formular, um Einnahmen oder Ausgaben an einem Ort zu erfassen.',
      'ar': 'افتح نموذج المعاملة لتسجيل الدخل أو المصروفات في مكان واحد.',
      'hi': 'आय या खर्च एक ही जगह दर्ज करने के लिए लेनदेन फ़ॉर्म खोलें।',
      'ja': '取引フォームを開いて、収入や支出を1か所で記録できます。',
      'ko': '거래 양식을 열어 수입과 지출을 한곳에서 기록하세요.',
      'zh': '打开交易表单，在一个页面记录收入或支出。',
      'th': 'เปิดแบบฟอร์มธุรกรรมเพื่อบันทึกรายรับหรือรายจ่ายในที่เดียว',
    },
    'dashboard_open_statistics_title': {
      'id': 'Buka statistik',
      'en': 'Open statistics',
      'ms': 'Buka statistik',
      'es': 'Abrir estadisticas',
      'fr': 'Ouvrir les statistiques',
      'de': 'Statistiken oeffnen',
      'ar': 'فتح الإحصاءات',
      'hi': 'आंकड़े खोलें',
      'ja': '統計を開く',
      'ko': '통계 열기',
      'zh': '打开统计',
      'th': 'เปิดสถิติ',
    },
    'dashboard_open_statistics_subtitle': {
      'id':
          'Lihat grafik arus kas dan ringkasan laporan keuangan tanpa mencari menu lain.',
      'en':
          'View cash flow charts and financial summaries without searching through other menus.',
      'ms':
          'Lihat carta aliran tunai dan ringkasan kewangan tanpa mencari menu lain.',
      'es':
          'Consulta graficos de flujo de caja y resumenes financieros sin buscar otros menus.',
      'fr':
          'Consultez les graphiques de tresorerie et les resumes financiers sans chercher ailleurs.',
      'de':
          'Sieh Cashflow-Grafiken und Finanzuebersichten ohne andere Menues zu durchsuchen.',
      'ar':
          'اعرض مخططات التدفق النقدي والملخصات المالية دون البحث في قوائم أخرى.',
      'hi': 'दूसरे मेनू ढूंढे बिना कैश फ्लो चार्ट और वित्तीय सारांश देखें।',
      'ja': '他のメニューを探さずにキャッシュフローと財務概要を確認できます。',
      'ko': '다른 메뉴를 찾지 않고 현금 흐름과 재무 요약을 확인하세요.',
      'zh': '无需查找其他菜单，即可查看现金流图表和财务摘要。',
      'th': 'ดูกราฟกระแสเงินสดและสรุปการเงินได้ทันทีโดยไม่ต้องหาเมนูอื่น',
    },
    'dashboard_empty_state': {
      'id':
          'Belum ada transaksi. Tambahkan transaksi pertamamu supaya dashboard mulai menghitung otomatis.',
      'en':
          'No transactions yet. Add your first transaction so the dashboard can start calculating automatically.',
      'ms':
          'Belum ada transaksi. Tambah transaksi pertama supaya papan pemuka mula mengira secara automatik.',
      'es':
          'Aun no hay transacciones. Agrega la primera para que el panel empiece a calcular automaticamente.',
      'fr':
          'Aucune transaction pour le moment. Ajoutez la premiere pour lancer les calculs automatiques.',
      'de':
          'Noch keine Transaktionen. Fuege die erste hinzu, damit das Dashboard automatisch rechnen kann.',
      'ar':
          'لا توجد معاملات بعد. أضف معاملتك الأولى ليبدأ النظام بالحساب تلقائيا.',
      'hi':
          'अभी कोई लेनदेन नहीं है। पहला लेनदेन जोड़ें ताकि डैशबोर्ड अपने आप गणना शुरू करे।',
      'ja': 'まだ取引がありません。最初の取引を追加すると自動計算が始まります。',
      'ko': '아직 거래가 없습니다. 첫 거래를 추가하면 대시보드가 자동으로 계산을 시작합니다.',
      'zh': '还没有交易。添加第一笔交易后，仪表板会自动开始计算。',
      'th': 'ยังไม่มีธุรกรรม เพิ่มรายการแรกเพื่อให้แดชบอร์ดเริ่มคำนวณอัตโนมัติ',
    },
    'promo_title_1': {
      'id': 'Catat pengeluaran lebih cepat',
      'en': 'Record spending faster',
      'ms': 'Catat perbelanjaan dengan lebih cepat',
      'es': 'Registra gastos mas rapido',
      'fr': 'Enregistrez les depenses plus vite',
      'de': 'Ausgaben schneller erfassen',
      'ar': 'سجل المصروفات بشكل أسرع',
      'hi': 'खर्च तेजी से दर्ज करें',
      'ja': '支出をすばやく記録',
      'ko': '지출을 더 빠르게 기록',
      'zh': '更快记录支出',
      'th': 'บันทึกรายจ่ายได้รวดเร็วขึ้น',
    },
    'promo_subtitle_1': {
      'id': 'Simpan transaksi harian langsung dari form utama.',
      'en': 'Save daily transactions directly from the main form.',
      'ms': 'Simpan transaksi harian terus dari borang utama.',
      'es':
          'Guarda transacciones diarias directamente desde el formulario principal.',
      'fr':
          'Enregistrez les transactions quotidiennes directement depuis le formulaire principal.',
      'de': 'Speichere taegliche Transaktionen direkt im Hauptformular.',
      'ar': 'احفظ المعاملات اليومية مباشرة من النموذج الرئيسي.',
      'hi': 'मुख्य फ़ॉर्म से सीधे दैनिक लेनदेन सहेजें।',
      'ja': 'メインフォームから毎日の取引を直接保存できます。',
      'ko': '메인 양식에서 일일 거래를 바로 저장하세요.',
      'zh': '直接从主表单保存每日交易。',
      'th': 'บันทึกธุรกรรมรายวันได้ทันทีจากฟอร์มหลัก',
    },
    'promo_title_2': {
      'id': 'Pantau arus kas mingguan',
      'en': 'Track weekly cash flow',
      'ms': 'Pantau aliran tunai mingguan',
      'es': 'Controla el flujo semanal',
      'fr': 'Suivez le flux hebdomadaire',
      'de': 'Woechentlichen Cashflow verfolgen',
      'ar': 'تابع التدفق النقدي الأسبوعي',
      'hi': 'साप्ताहिक कैश फ्लो देखें',
      'ja': '週間キャッシュフローを確認',
      'ko': '주간 현금 흐름 추적',
      'zh': '跟踪每周现金流',
      'th': 'ติดตามกระแสเงินสดรายสัปดาห์',
    },
    'promo_subtitle_2': {
      'id': 'Cek statistik dan laporan keuangan dari satu tempat.',
      'en': 'Check statistics and financial reports from one place.',
      'ms': 'Semak statistik dan laporan kewangan dari satu tempat.',
      'es': 'Consulta estadisticas e informes financieros desde un solo lugar.',
      'fr': 'Consultez statistiques et rapports financiers au meme endroit.',
      'de': 'Pruefe Statistiken und Finanzberichte an einem Ort.',
      'ar': 'تحقق من الإحصاءات والتقارير المالية من مكان واحد.',
      'hi': 'एक ही जगह से आँकड़े और वित्तीय रिपोर्ट देखें।',
      'ja': '統計と財務レポートを1か所で確認できます。',
      'ko': '한곳에서 통계와 재무 보고서를 확인하세요.',
      'zh': '在一个页面查看统计和财务报告。',
      'th': 'ตรวจสอบสถิติและรายงานการเงินได้จากที่เดียว',
    },
    'promo_title_3': {
      'id': 'Atur aplikasi sesuai kebutuhan',
      'en': 'Adjust the app your way',
      'ms': 'Laraskan aplikasi ikut keperluan',
      'es': 'Ajusta la app a tu manera',
      'fr': 'Adaptez l application a vos besoins',
      'de': 'Passe die App an deine Beduerfnisse an',
      'ar': 'اضبط التطبيق حسب احتياجك',
      'hi': 'ऐप को अपनी जरूरत के अनुसार सेट करें',
      'ja': '必要に合わせてアプリを調整',
      'ko': '필요에 맞게 앱 설정',
      'zh': '按你的需求调整应用',
      'th': 'ปรับแอปให้เหมาะกับการใช้งานของคุณ',
    },
    'promo_subtitle_3': {
      'id': 'Ubah mata uang, bahasa, dan keamanan akun kapan saja.',
      'en': 'Change currency, language, and account security any time.',
      'ms': 'Tukar mata wang, bahasa, dan keselamatan akaun bila-bila masa.',
      'es':
          'Cambia moneda, idioma y seguridad de la cuenta en cualquier momento.',
      'fr': 'Changez devise, langue et securite du compte a tout moment.',
      'de': 'Aendere Waehrung, Sprache und Kontosicherheit jederzeit.',
      'ar': 'غيّر العملة واللغة وأمان الحساب في أي وقت.',
      'hi': 'कभी भी मुद्रा, भाषा और खाता सुरक्षा बदलें।',
      'ja': '通貨、言語、アカウント保護をいつでも変更できます。',
      'ko': '통화, 언어, 계정 보안을 언제든 변경하세요.',
      'zh': '随时更改货币、语言和账户安全设置。',
      'th': 'เปลี่ยนสกุลเงิน ภาษา และความปลอดภัยของบัญชีได้ทุกเมื่อ',
    },
    'profile_account_information': {
      'id': 'Informasi Akun',
      'en': 'Account Information',
      'ms': 'Maklumat Akaun',
      'es': 'Informacion de la cuenta',
      'fr': 'Informations du compte',
      'de': 'Kontoinformationen',
      'ar': 'معلومات الحساب',
      'hi': 'खाता जानकारी',
      'ja': 'アカウント情報',
      'ko': '계정 정보',
      'zh': '账户信息',
      'th': 'ข้อมูลบัญชี',
    },
    'profile_current_balance': {
      'id': 'Saldo saat ini',
      'en': 'Current balance',
      'ms': 'Baki semasa',
      'es': 'Saldo actual',
      'fr': 'Solde actuel',
      'de': 'Aktueller Kontostand',
      'ar': 'الرصيد الحالي',
      'hi': 'वर्तमान शेष',
      'ja': '現在の残高',
      'ko': '현재 잔액',
      'zh': '当前余额',
      'th': 'ยอดคงเหลือปัจจุบัน',
    },
    'profile_total_transactions': {
      'id': 'Total transaksi',
      'en': 'Total transactions',
      'ms': 'Jumlah transaksi',
      'es': 'Total de transacciones',
      'fr': 'Total des transactions',
      'de': 'Gesamttransaktionen',
      'ar': 'إجمالي المعاملات',
      'hi': 'कुल लेनदेन',
      'ja': '取引総数',
      'ko': '총 거래 수',
      'zh': '交易总数',
      'th': 'จำนวนธุรกรรมทั้งหมด',
    },
    'entries_label': {
      'id': 'catatan',
      'en': 'entries',
      'ms': 'catatan',
      'es': 'registros',
      'fr': 'entrees',
      'de': 'Eintraege',
      'ar': 'سجلات',
      'hi': 'एंट्री',
      'ja': '件',
      'ko': '건',
      'zh': '条记录',
      'th': 'รายการ',
    },
    'profile_update_title': {
      'id': 'Perbarui profil',
      'en': 'Update profile',
      'ms': 'Kemas kini profil',
      'es': 'Actualizar perfil',
      'fr': 'Mettre a jour le profil',
      'de': 'Profil aktualisieren',
      'ar': 'تحديث الملف الشخصي',
      'hi': 'प्रोफ़ाइल अपडेट करें',
      'ja': 'プロフィールを更新',
      'ko': '프로필 업데이트',
      'zh': '更新资料',
      'th': 'อัปเดตโปรไฟล์',
    },
    'profile_update_subtitle': {
      'id': 'Nama, pekerjaan, nomor HP, dan domisili',
      'en': 'Name, role, phone number, and city',
      'ms': 'Nama, peranan, nombor telefon, dan bandar',
      'es': 'Nombre, rol, telefono y ciudad',
      'fr': 'Nom, role, telephone et ville',
      'de': 'Name, Rolle, Telefonnummer und Stadt',
      'ar': 'الاسم والدور ورقم الهاتف والمدينة',
      'hi': 'नाम, भूमिका, फोन नंबर और शहर',
      'ja': '氏名、役割、電話番号、居住地',
      'ko': '이름, 역할, 전화번호, 도시',
      'zh': '姓名、身份、电话和城市',
      'th': 'ชื่อ บทบาท เบอร์โทร และเมือง',
    },
    'profile_settings_title': {
      'id': 'Pengaturan aplikasi',
      'en': 'App settings',
      'ms': 'Tetapan aplikasi',
      'es': 'Configuracion de la app',
      'fr': 'Parametres de l application',
      'de': 'App-Einstellungen',
      'ar': 'إعدادات التطبيق',
      'hi': 'ऐप सेटिंग्स',
      'ja': 'アプリ設定',
      'ko': '앱 설정',
      'zh': '应用设置',
      'th': 'การตั้งค่าแอป',
    },
    'profile_settings_subtitle': {
      'id': 'Mata uang, keamanan, bahasa, dan laporan berkala',
      'en': 'Currency, security, language, and scheduled reports',
      'ms': 'Mata wang, keselamatan, bahasa, dan laporan berkala',
      'es': 'Moneda, seguridad, idioma e informes programados',
      'fr': 'Devise, securite, langue et rapports planifies',
      'de': 'Waehrung, Sicherheit, Sprache und geplante Berichte',
      'ar': 'العملة والأمان واللغة والتقارير المجدولة',
      'hi': 'मुद्रा, सुरक्षा, भाषा और निर्धारित रिपोर्ट',
      'ja': '通貨、セキュリティ、言語、定期レポート',
      'ko': '통화, 보안, 언어, 정기 보고서',
      'zh': '货币、安全、语言和定期报告',
      'th': 'สกุลเงิน ความปลอดภัย ภาษา และรายงานตามรอบ',
    },
    'profile_signout_title': {
      'id': 'Keluar dari akun?',
      'en': 'Sign out of your account?',
      'ms': 'Log keluar daripada akaun?',
      'es': 'Cerrar sesion de la cuenta?',
      'fr': 'Se deconnecter du compte ?',
      'de': 'Vom Konto abmelden?',
      'ar': 'تسجيل الخروج من الحساب؟',
      'hi': 'क्या आप खाते से साइन आउट करना चाहते हैं?',
      'ja': 'アカウントからサインアウトしますか？',
      'ko': '계정에서 로그아웃하시겠습니까?',
      'zh': '要退出当前账户吗？',
      'th': 'ออกจากบัญชีนี้หรือไม่',
    },
    'profile_signout_body': {
      'id':
          'Kamu akan kembali ke halaman login dan bisa masuk lagi kapan saja.',
      'en':
          'You will return to the sign-in page and can log back in at any time.',
      'ms':
          'Anda akan kembali ke halaman log masuk dan boleh masuk semula pada bila-bila masa.',
      'es':
          'Volveras a la pagina de inicio de sesion y podras entrar de nuevo cuando quieras.',
      'fr':
          'Vous reviendrez a la page de connexion et pourrez vous reconnecter a tout moment.',
      'de':
          'Du kehrst zur Anmeldeseite zurueck und kannst dich jederzeit erneut anmelden.',
      'ar': 'ستعود إلى صفحة تسجيل الدخول ويمكنك الدخول مجددا في أي وقت.',
      'hi': 'आप लॉगिन पेज पर लौटेंगे और कभी भी फिर से साइन इन कर सकेंगे।',
      'ja': 'サインイン画面に戻り、いつでも再度ログインできます。',
      'ko': '로그인 화면으로 돌아가며 언제든 다시 로그인할 수 있습니다.',
      'zh': '你将返回登录页，并可随时重新登录。',
      'th': 'คุณจะกลับไปที่หน้าเข้าสู่ระบบและสามารถเข้าสู่ระบบใหม่ได้ทุกเมื่อ',
    },
    'cancel_label': {
      'id': 'Batal',
      'en': 'Cancel',
      'ms': 'Batal',
      'es': 'Cancelar',
      'fr': 'Annuler',
      'de': 'Abbrechen',
      'ar': 'إلغاء',
      'hi': 'रद्द करें',
      'ja': 'キャンセル',
      'ko': '취소',
      'zh': '取消',
      'th': 'ยกเลิก',
    },
    'signout_label': {
      'id': 'Keluar',
      'en': 'Sign out',
      'ms': 'Log keluar',
      'es': 'Cerrar sesion',
      'fr': 'Se deconnecter',
      'de': 'Abmelden',
      'ar': 'تسجيل الخروج',
      'hi': 'साइन आउट',
      'ja': 'サインアウト',
      'ko': '로그아웃',
      'zh': '退出登录',
      'th': 'ออกจากระบบ',
    },
    'full_name_label': {
      'id': 'Nama lengkap',
      'en': 'Full name',
      'ms': 'Nama penuh',
      'es': 'Nombre completo',
      'fr': 'Nom complet',
      'de': 'Vollstaendiger Name',
      'ar': 'الاسم الكامل',
      'hi': 'पूरा नाम',
      'ja': '氏名',
      'ko': '이름',
      'zh': '姓名',
      'th': 'ชื่อเต็ม',
    },
    'role_label': {
      'id': 'Pekerjaan',
      'en': 'Role',
      'ms': 'Peranan',
      'es': 'Rol',
      'fr': 'Role',
      'de': 'Rolle',
      'ar': 'الدور',
      'hi': 'भूमिका',
      'ja': '役割',
      'ko': '역할',
      'zh': '角色',
      'th': 'บทบาท',
    },
    'phone_label': {
      'id': 'Nomor HP',
      'en': 'Phone number',
      'ms': 'Nombor telefon',
      'es': 'Numero de telefono',
      'fr': 'Numero de telephone',
      'de': 'Telefonnummer',
      'ar': 'رقم الهاتف',
      'hi': 'फोन नंबर',
      'ja': '電話番号',
      'ko': '전화번호',
      'zh': '电话号码',
      'th': 'หมายเลขโทรศัพท์',
    },
    'city_label': {
      'id': 'Domisili',
      'en': 'City',
      'ms': 'Bandar',
      'es': 'Ciudad',
      'fr': 'Ville',
      'de': 'Stadt',
      'ar': 'المدينة',
      'hi': 'शहर',
      'ja': '居住地',
      'ko': '도시',
      'zh': '城市',
      'th': 'เมือง',
    },
    'save_profile_changes_label': {
      'id': 'Simpan perubahan profil',
      'en': 'Save profile changes',
      'ms': 'Simpan perubahan profil',
      'es': 'Guardar cambios del perfil',
      'fr': 'Enregistrer les modifications du profil',
      'de': 'Profilaenderungen speichern',
      'ar': 'حفظ تغييرات الملف الشخصي',
      'hi': 'प्रोफ़ाइल परिवर्तन सहेजें',
      'ja': 'プロフィール変更を保存',
      'ko': '프로필 변경 저장',
      'zh': '保存资料更改',
      'th': 'บันทึกการเปลี่ยนแปลงโปรไฟล์',
    },
    'settings_intro': {
      'id': 'Sesuaikan aplikasi dengan cara kamu mengelola keuangan harian.',
      'en': 'Adjust the app to match how you manage daily finances.',
      'ms': 'Laraskan aplikasi dengan cara anda mengurus kewangan harian.',
      'es': 'Ajusta la app a tu forma de manejar las finanzas diarias.',
      'fr':
          'Ajustez l application a votre facon de gerer les finances quotidiennes.',
      'de':
          'Passe die App daran an, wie du deine taeglichen Finanzen verwaltest.',
      'ar': 'اضبط التطبيق بما يناسب طريقة إدارتك لأموالك اليومية.',
      'hi': 'ऐप को अपनी दैनिक वित्तीय आदतों के अनुसार समायोजित करें।',
      'ja': '日々の家計管理に合わせてアプリを調整できます。',
      'ko': '일상적인 자금 관리 방식에 맞게 앱을 조정하세요.',
      'zh': '根据你的日常财务管理方式调整应用。',
      'th': 'ปรับแอปให้เข้ากับวิธีจัดการการเงินประจำวันของคุณ',
    },
    'settings_security_title': {
      'id': 'Keamanan & Pengingat',
      'en': 'Security & Alerts',
      'ms': 'Keselamatan & Peringatan',
      'es': 'Seguridad y alertas',
      'fr': 'Securite et alertes',
      'de': 'Sicherheit und Hinweise',
      'ar': 'الأمان والتنبيهات',
      'hi': 'सुरक्षा और अलर्ट',
      'ja': 'セキュリティと通知',
      'ko': '보안 및 알림',
      'zh': '安全与提醒',
      'th': 'ความปลอดภัยและการแจ้งเตือน',
    },
    'settings_biometric_title': {
      'id': 'Kunci biometrik',
      'en': 'Biometric lock',
      'ms': 'Kunci biometrik',
      'es': 'Bloqueo biometrico',
      'fr': 'Verrou biometrique',
      'de': 'Biometrische Sperre',
      'ar': 'القفل البيومتري',
      'hi': 'बायोमेट्रिक लॉक',
      'ja': '生体認証ロック',
      'ko': '생체 잠금',
      'zh': '生物识别锁',
      'th': 'ล็อกด้วยชีวมิติ',
    },
    'settings_biometric_subtitle': {
      'id': 'Aktifkan sidik jari atau face unlock',
      'en': 'Enable fingerprint or face unlock',
      'ms': 'Aktifkan cap jari atau buka dengan wajah',
      'es': 'Activa huella o desbloqueo facial',
      'fr': 'Activez l empreinte ou le deverrouillage facial',
      'de': 'Fingerabdruck oder Face Unlock aktivieren',
      'ar': 'فعّل بصمة الإصبع أو فتح القفل بالوجه',
      'hi': 'फिंगरप्रिंट या फेस अनलॉक सक्षम करें',
      'ja': '指紋または顔認証を有効にします',
      'ko': '지문 또는 얼굴 잠금을 활성화하세요',
      'zh': '启用指纹或人脸解锁',
      'th': 'เปิดใช้งานลายนิ้วมือหรือปลดล็อกด้วยใบหน้า',
    },
    'settings_reminder_title': {
      'id': 'Pengingat transaksi',
      'en': 'Transaction reminders',
      'ms': 'Peringatan transaksi',
      'es': 'Recordatorios de transacciones',
      'fr': 'Rappels de transactions',
      'de': 'Transaktionserinnerungen',
      'ar': 'تذكيرات المعاملات',
      'hi': 'लेनदेन रिमाइंडर',
      'ja': '取引リマインダー',
      'ko': '거래 알림',
      'zh': '交易提醒',
      'th': 'การแจ้งเตือนธุรกรรม',
    },
    'settings_reminder_subtitle': {
      'id': 'Bantu menjaga kebiasaan catatan harian',
      'en': 'Keep your daily recording habit active',
      'ms': 'Bantu kekalkan tabiat catatan harian',
      'es': 'Mantiene activa tu rutina de registro diario',
      'fr': 'Gardez votre habitude d enregistrement quotidienne active',
      'de': 'Halte deine taegliche Erfassungsroutine aktiv',
      'ar': 'حافظ على عادة التسجيل اليومية نشطة',
      'hi': 'दैनिक रिकॉर्ड रखने की आदत सक्रिय रखें',
      'ja': '毎日の記録習慣を保ちます',
      'ko': '일일 기록 습관을 유지하세요',
      'zh': '保持你的每日记账习惯',
      'th': 'ช่วยให้คุณบันทึกทุกวันอย่างต่อเนื่อง',
    },
    'settings_budget_alert_title': {
      'id': 'Peringatan anggaran',
      'en': 'Budget alerts',
      'ms': 'Amaran bajet',
      'es': 'Alertas de presupuesto',
      'fr': 'Alertes budgetaires',
      'de': 'Budgetwarnungen',
      'ar': 'تنبيهات الميزانية',
      'hi': 'बजट अलर्ट',
      'ja': '予算アラート',
      'ko': '예산 알림',
      'zh': '预算提醒',
      'th': 'การเตือนงบประมาณ',
    },
    'settings_budget_alert_subtitle': {
      'id': 'Tampilkan peringatan awal saat pengeluaran meningkat',
      'en': 'Show early warnings when spending starts rising',
      'ms': 'Tunjukkan amaran awal apabila perbelanjaan meningkat',
      'es': 'Muestra alertas tempranas cuando el gasto aumenta',
      'fr': 'Affichez des alertes precoces quand les depenses augmentent',
      'de': 'Zeige fruehe Warnungen, wenn Ausgaben steigen',
      'ar': 'اعرض تحذيرات مبكرة عند ارتفاع المصروفات',
      'hi': 'खर्च बढ़ने पर शुरुआती चेतावनी दिखाएं',
      'ja': '支出が増え始めたときに早めに知らせます',
      'ko': '지출이 늘면 조기 경고를 표시합니다',
      'zh': '当支出增加时显示提前预警',
      'th': 'แสดงการเตือนล่วงหน้าเมื่อรายจ่ายเริ่มสูงขึ้น',
    },
    'settings_suggestion_title': {
      'id': 'Saran pengeluaran pintar',
      'en': 'Smart spending suggestions',
      'ms': 'Cadangan perbelanjaan pintar',
      'es': 'Sugerencias inteligentes de gasto',
      'fr': 'Suggestions intelligentes de depense',
      'de': 'Intelligente Ausgabenvorschlaege',
      'ar': 'اقتراحات ذكية للإنفاق',
      'hi': 'स्मार्ट खर्च सुझाव',
      'ja': 'スマート支出提案',
      'ko': '스마트 지출 제안',
      'zh': '智能支出建议',
      'th': 'คำแนะนำการใช้จ่ายอัจฉริยะ',
    },
    'settings_suggestion_subtitle': {
      'id': 'Tampilkan insight pengeluaran otomatis',
      'en': 'Show automated spending insights',
      'ms': 'Tunjukkan insight perbelanjaan automatik',
      'es': 'Muestra analisis automaticos de gasto',
      'fr': 'Affichez des insights automatiques sur les depenses',
      'de': 'Zeige automatische Ausgaben-Insights',
      'ar': 'اعرض رؤى تلقائية عن الإنفاق',
      'hi': 'स्वचालित खर्च इनसाइट दिखाएं',
      'ja': '自動の支出インサイトを表示します',
      'ko': '자동 지출 인사이트를 보여줍니다',
      'zh': '显示自动支出洞察',
      'th': 'แสดงข้อมูลเชิงลึกรายจ่ายอัตโนมัติ',
    },
    'settings_dark_mode_title': {
      'id': 'Mode gelap',
      'en': 'Dark mode',
      'ms': 'Mod gelap',
      'es': 'Modo oscuro',
      'fr': 'Mode sombre',
      'de': 'Dunkelmodus',
      'ar': 'الوضع الداكن',
      'hi': 'डार्क मोड',
      'ja': 'ダークモード',
      'ko': '다크 모드',
      'zh': '深色模式',
      'th': 'โหมดมืด',
    },
    'settings_dark_mode_subtitle': {
      'id': 'Aktifkan tampilan gelap di seluruh aplikasi',
      'en': 'Enable dark appearance across the app',
      'ms': 'Aktifkan paparan gelap di seluruh aplikasi',
      'es': 'Activa la apariencia oscura en toda la app',
      'fr': 'Activez l apparence sombre dans toute l application',
      'de': 'Aktiviere das dunkle Erscheinungsbild in der ganzen App',
      'ar': 'فعّل المظهر الداكن في جميع أنحاء التطبيق',
      'hi': 'पूरे ऐप में डार्क रूप सक्षम करें',
      'ja': 'アプリ全体でダーク表示を有効にします',
      'ko': '앱 전체에 다크 테마를 적용합니다',
      'zh': '在整个应用中启用深色外观',
      'th': 'เปิดใช้ธีมมืดทั่วทั้งแอป',
    },
    'settings_preferences_title': {
      'id': 'Preferensi & Laporan',
      'en': 'Preferences & Reports',
      'ms': 'Pilihan & Laporan',
      'es': 'Preferencias e informes',
      'fr': 'Preferences et rapports',
      'de': 'Einstellungen und Berichte',
      'ar': 'التفضيلات والتقارير',
      'hi': 'प्राथमिकताएं और रिपोर्ट',
      'ja': '設定とレポート',
      'ko': '환경설정 및 보고서',
      'zh': '偏好与报告',
      'th': 'การตั้งค่าและรายงาน',
    },
    'settings_primary_currency_label': {
      'id': 'Mata uang utama',
      'en': 'Primary currency',
      'ms': 'Mata wang utama',
      'es': 'Moneda principal',
      'fr': 'Devise principale',
      'de': 'Hauptwaehrung',
      'ar': 'العملة الأساسية',
      'hi': 'मुख्य मुद्रा',
      'ja': '基本通貨',
      'ko': '기본 통화',
      'zh': '主要货币',
      'th': 'สกุลเงินหลัก',
    },
    'settings_app_language_label': {
      'id': 'Bahasa aplikasi',
      'en': 'App language',
      'ms': 'Bahasa aplikasi',
      'es': 'Idioma de la aplicacion',
      'fr': 'Langue de l application',
      'de': 'App-Sprache',
      'ar': 'لغة التطبيق',
      'hi': 'ऐप भाषा',
      'ja': 'アプリの言語',
      'ko': '앱 언어',
      'zh': '应用语言',
      'th': 'ภาษาแอป',
    },
    'settings_report_frequency_label': {
      'id': 'Frekuensi laporan',
      'en': 'Report frequency',
      'ms': 'Kekerapan laporan',
      'es': 'Frecuencia del informe',
      'fr': 'Frequence des rapports',
      'de': 'Berichtshauefigkeit',
      'ar': 'تكرار التقارير',
      'hi': 'रिपोर्ट की आवृत्ति',
      'ja': 'レポート頻度',
      'ko': '보고 주기',
      'zh': '报告频率',
      'th': 'ความถี่ของรายงาน',
    },
    'settings_support_title': {
      'id': 'Bantuan',
      'en': 'Support',
      'ms': 'Bantuan',
      'es': 'Ayuda',
      'fr': 'Assistance',
      'de': 'Hilfe',
      'ar': 'المساعدة',
      'hi': 'सहायता',
      'ja': 'サポート',
      'ko': '도움말',
      'zh': '帮助',
      'th': 'ช่วยเหลือ',
    },
    'support_help_center_title': {
      'id': 'Pusat bantuan',
      'en': 'Help center',
      'ms': 'Pusat bantuan',
      'es': 'Centro de ayuda',
      'fr': 'Centre d aide',
      'de': 'Hilfecenter',
      'ar': 'مركز المساعدة',
      'hi': 'सहायता केंद्र',
      'ja': 'ヘルプセンター',
      'ko': '도움말 센터',
      'zh': '帮助中心',
      'th': 'ศูนย์ช่วยเหลือ',
    },
    'support_help_center_subtitle': {
      'id': 'Tips pencatatan, laporan, dan pengaturan akun',
      'en': 'Tips for recording, reports, and account settings',
      'ms': 'Petua untuk catatan, laporan, dan tetapan akaun',
      'es': 'Consejos para registros, informes y configuracion de cuenta',
      'fr': 'Conseils pour les enregistrements, rapports et reglages du compte',
      'de': 'Tipps zu Erfassung, Berichten und Kontoeinstellungen',
      'ar': 'نصائح للتسجيل والتقارير وإعدادات الحساب',
      'hi': 'रिकॉर्ड, रिपोर्ट और खाता सेटिंग्स के सुझाव',
      'ja': '記録、レポート、アカウント設定のヒント',
      'ko': '기록, 보고서, 계정 설정 팁',
      'zh': '记账、报告和账户设置建议',
      'th': 'เคล็ดลับเรื่องการบันทึก รายงาน และการตั้งค่าบัญชี',
    },
    'support_help_center_body': {
      'id':
          'Mulai dari halaman Transaksi untuk mencatat pemasukan atau pengeluaran.\n\nGunakan Jurnal untuk meninjau riwayat harian dan hapus catatan yang sudah tidak diperlukan.\n\nBuka Statistik saat ingin melihat ringkasan nominal, laporan keuangan, dan insight periode berjalan.',
      'en':
          'Start from the Transactions page to record income or expenses.\n\nUse Journal to review daily history and remove entries you no longer need.\n\nOpen Statistics when you want to see amount summaries, financial reports, and current period insights.',
      'ms':
          'Mulakan di halaman Transaksi untuk merekod pendapatan atau perbelanjaan.\n\nGunakan Jurnal untuk menyemak sejarah harian dan padam catatan yang tidak lagi diperlukan.\n\nBuka Statistik apabila anda mahu melihat ringkasan jumlah, laporan kewangan, dan insight tempoh semasa.',
      'es':
          'Empieza en la pagina de Transacciones para registrar ingresos o gastos.\n\nUsa el Diario para revisar el historial diario y eliminar registros que ya no necesites.\n\nAbre Estadisticas para ver resumenes, informes financieros e insights del periodo actual.',
      'fr':
          'Commencez par la page Transactions pour enregistrer revenus ou depenses.\n\nUtilisez le Journal pour revoir l historique quotidien et supprimer les entrees inutiles.\n\nOuvrez les Statistiques pour voir les resumes, rapports financiers et insights de la periode en cours.',
      'de':
          'Beginne auf der Transaktionsseite, um Einnahmen oder Ausgaben zu erfassen.\n\nNutze das Journal, um den Tagesverlauf zu pruefen und nicht mehr benoetigte Eintraege zu loeschen.\n\nOeffne die Statistik fuer Uebersichten, Finanzberichte und Erkenntnisse zum aktuellen Zeitraum.',
      'ar':
          'ابدأ من صفحة المعاملات لتسجيل الدخل أو المصروفات.\n\nاستخدم السجل لمراجعة التاريخ اليومي وحذف السجلات غير الضرورية.\n\nافتح الإحصاءات لعرض الملخصات والتقارير المالية ورؤى الفترة الحالية.',
      'hi':
          'आय या खर्च दर्ज करने के लिए ट्रांजैक्शन पेज से शुरुआत करें।\n\nदैनिक इतिहास देखने और अनावश्यक एंट्री हटाने के लिए जर्नल का उपयोग करें।\n\nराशि सारांश, वित्तीय रिपोर्ट और वर्तमान अवधि के इनसाइट देखने के लिए सांख्यिकी खोलें।',
      'ja':
          '収入や支出を記録するには、取引ページから始めてください。\n\n日々の履歴確認や不要な記録の削除にはジャーナルを使います。\n\n金額の要約、財務レポート、現在期間のインサイトは統計ページで確認できます。',
      'ko':
          '수입이나 지출을 기록하려면 거래 페이지에서 시작하세요.\n\n저널에서 일일 내역을 검토하고 필요 없는 항목을 삭제할 수 있습니다.\n\n금액 요약, 재무 보고서, 현재 기간 인사이트는 통계 화면에서 확인하세요.',
      'zh':
          '先在交易页面记录收入或支出。\n\n使用日志查看每日历史，并删除不再需要的记录。\n\n打开统计页面可查看金额摘要、财务报告和当前周期洞察。',
      'th':
          'เริ่มจากหน้าธุรกรรมเพื่อบันทึกรายรับหรือรายจ่าย\n\nใช้สมุดบันทึกเพื่อตรวจสอบประวัติรายวันและลบรายการที่ไม่ต้องการแล้ว\n\nเปิดหน้าสถิติเมื่อต้องการดูสรุปยอด รายงานการเงิน และข้อมูลเชิงลึกของช่วงเวลาปัจจุบัน',
    },
    'support_contact_title': {
      'id': 'Hubungi bantuan',
      'en': 'Contact support',
      'ms': 'Hubungi bantuan',
      'es': 'Contactar soporte',
      'fr': 'Contacter l assistance',
      'de': 'Support kontaktieren',
      'ar': 'تواصل مع الدعم',
      'hi': 'सहायता से संपर्क करें',
      'ja': 'サポートに連絡',
      'ko': '지원팀에 문의',
      'zh': '联系支持',
      'th': 'ติดต่อฝ่ายช่วยเหลือ',
    },
    'support_contact_subtitle': {
      'id': 'Hubungi bantuan untuk akun dan laporan',
      'en': 'Reach support for account and report questions',
      'ms': 'Hubungi bantuan untuk soalan akaun dan laporan',
      'es': 'Contacta soporte para dudas de cuenta e informes',
      'fr': 'Contactez l assistance pour les questions de compte et rapports',
      'de': 'Kontaktiere den Support bei Fragen zu Konto und Berichten',
      'ar': 'تواصل مع الدعم لأسئلة الحساب والتقارير',
      'hi': 'खाते और रिपोर्ट से जुड़े सवालों के लिए सहायता से संपर्क करें',
      'ja': 'アカウントやレポートに関する質問はこちら',
      'ko': '계정 및 보고서 문의를 지원팀에 전달하세요',
      'zh': '账户和报告问题请联系支持',
      'th': 'ติดต่อฝ่ายช่วยเหลือสำหรับคำถามเรื่องบัญชีและรายงาน',
    },
    'support_contact_body': {
      'id':
          'Gunakan kanal bantuan saat kamu perlu konfirmasi data akun, kendala login, atau pertanyaan seputar laporan.\n\nSiapkan nama akun, versi aplikasi, dan ringkasan kendala supaya proses bantuan lebih cepat.\n\nUntuk saat ini, tombol ini memberi tanda bahwa titik kontak bantuan sudah aktif di aplikasi.',
      'en':
          'Use the support channel when you need account confirmation, login troubleshooting, or questions about reports.\n\nPrepare your account name, app version, and a short summary of the issue so support can respond faster.\n\nFor now, this button confirms that the support touchpoint is active in the app.',
      'ms':
          'Gunakan saluran bantuan apabila anda perlukan pengesahan akaun, masalah log masuk, atau soalan tentang laporan.\n\nSediakan nama akaun, versi aplikasi, dan ringkasan masalah supaya bantuan dapat bertindak lebih cepat.\n\nBuat masa ini, butang ini mengesahkan titik hubungan bantuan sudah aktif dalam aplikasi.',
      'es':
          'Usa el canal de soporte cuando necesites confirmar tu cuenta, resolver problemas de acceso o consultar informes.\n\nPrepara el nombre de la cuenta, la version de la app y un resumen corto del problema para acelerar la ayuda.\n\nPor ahora, este boton confirma que el punto de contacto de soporte esta activo en la app.',
      'fr':
          'Utilisez le canal d assistance pour confirmer un compte, resoudre un probleme de connexion ou poser une question sur les rapports.\n\nPreparez le nom du compte, la version de l application et un bref resume du probleme pour accelerer la reponse.\n\nPour le moment, ce bouton confirme que le point de contact assistance est actif dans l application.',
      'de':
          'Nutze den Support-Kanal fuer Kontobestaetigungen, Login-Probleme oder Fragen zu Berichten.\n\nHalte Kontonamen, App-Version und eine kurze Fehlerbeschreibung bereit, damit schneller geholfen werden kann.\n\nIm Moment bestaetigt diese Schaltflaeche nur, dass der Support-Kontaktpunkt in der App aktiv ist.',
      'ar':
          'استخدم قناة الدعم عند الحاجة إلى تأكيد بيانات الحساب أو حل مشكلة تسجيل الدخول أو الاستفسار عن التقارير.\n\nجهّز اسم الحساب وإصدار التطبيق وملخصا قصيرا للمشكلة لتسريع المساعدة.\n\nفي الوقت الحالي يؤكد هذا الزر أن نقطة التواصل مع الدعم مفعلة داخل التطبيق.',
      'hi':
          'खाता पुष्टि, लॉगिन समस्या या रिपोर्ट से जुड़े सवालों के लिए सहायता चैनल का उपयोग करें।\n\nतेज़ मदद के लिए खाता नाम, ऐप संस्करण और समस्या का छोटा सार तैयार रखें।\n\nअभी के लिए यह बटन बस इतना दिखाता है कि सहायता संपर्क बिंदु ऐप में सक्रिय है।',
      'ja':
          'アカウント確認、ログインの不具合、レポートに関する質問がある場合はサポート窓口を利用してください。\n\n対応を早めるため、アカウント名、アプリのバージョン、問題の概要を準備してください。\n\n現時点では、このボタンはサポート導線がアプリ内で有効であることを示します。',
      'ko':
          '계정 확인, 로그인 문제, 보고서 관련 문의가 필요할 때 지원 채널을 이용하세요.\n\n빠른 지원을 위해 계정 이름, 앱 버전, 문제 요약을 준비해 두세요.\n\n현재 이 버튼은 앱 내 지원 접점이 활성화되어 있음을 알려줍니다.',
      'zh':
          '当你需要确认账户信息、处理登录问题或咨询报告时，请使用支持渠道。\n\n请准备账户名称、应用版本和问题简述，以便更快获得帮助。\n\n目前，这个按钮用于提示应用内的支持入口已经启用。',
      'th':
          'ใช้ช่องทางช่วยเหลือเมื่อคุณต้องการยืนยันข้อมูลบัญชี แก้ปัญหาการเข้าสู่ระบบ หรือสอบถามเรื่องรายงาน\n\nเตรียมชื่อบัญชี เวอร์ชันแอป และสรุปปัญหาแบบสั้นไว้เพื่อให้ช่วยได้เร็วขึ้น\n\nขณะนี้ปุ่มนี้ใช้ยืนยันว่าจุดติดต่อฝ่ายช่วยเหลือเปิดใช้งานอยู่ในแอปแล้ว',
    },
    'support_guide_title': {
      'id': 'Panduan aplikasi',
      'en': 'App guide',
      'ms': 'Panduan aplikasi',
      'es': 'Guia de la app',
      'fr': 'Guide de l application',
      'de': 'App-Anleitung',
      'ar': 'دليل التطبيق',
      'hi': 'ऐप गाइड',
      'ja': 'アプリガイド',
      'ko': '앱 가이드',
      'zh': '应用指南',
      'th': 'คู่มือแอป',
    },
    'support_guide_subtitle': {
      'id': 'Lihat alur utama transaksi dan laporan',
      'en': 'See the main flow for transactions and reports',
      'ms': 'Lihat aliran utama transaksi dan laporan',
      'es': 'Mira el flujo principal de transacciones e informes',
      'fr': 'Voir le parcours principal des transactions et rapports',
      'de': 'Sieh den Hauptablauf fuer Transaktionen und Berichte',
      'ar': 'اطلع على المسار الرئيسي للمعاملات والتقارير',
      'hi': 'लेनदेन और रिपोर्ट का मुख्य प्रवाह देखें',
      'ja': '取引とレポートの基本フローを確認',
      'ko': '거래와 보고서의 기본 흐름 보기',
      'zh': '查看交易与报告的主要流程',
      'th': 'ดูขั้นตอนหลักของธุรกรรมและรายงาน',
    },
    'support_guide_body': {
      'id':
          '1. Mulai dari Tambah Transaksi untuk mencatat pemasukan atau pengeluaran.\n2. Cek Jurnal untuk meninjau riwayat dan menghapus catatan bila perlu.\n3. Lihat Statistik untuk memantau grafik, ringkasan nominal, serta laporan keuangan.\n4. Buka Profil saat ingin mengubah bahasa, keamanan, dan preferensi laporan.',
      'en':
          '1. Start from Add Transaction to record income or expenses.\n2. Check Journal to review history and remove entries if needed.\n3. View Statistics to monitor charts, amount summaries, and financial reports.\n4. Open Profile when you want to change language, security, and report preferences.',
      'ms':
          '1. Mulakan dari Tambah Transaksi untuk merekod pendapatan atau perbelanjaan.\n2. Semak Jurnal untuk melihat sejarah dan padam catatan jika perlu.\n3. Lihat Statistik untuk memantau carta, ringkasan jumlah, dan laporan kewangan.\n4. Buka Profil apabila anda mahu menukar bahasa, keselamatan, dan pilihan laporan.',
      'es':
          '1. Empieza en Agregar transaccion para registrar ingresos o gastos.\n2. Revisa el Diario para ver el historial y eliminar registros si hace falta.\n3. Mira Estadisticas para seguir graficos, resumenes e informes financieros.\n4. Abre Perfil para cambiar idioma, seguridad y preferencias de informes.',
      'fr':
          '1. Commencez par Ajouter une transaction pour enregistrer revenus ou depenses.\n2. Consultez le Journal pour revoir l historique et supprimer des entrees si besoin.\n3. Ouvrez les Statistiques pour suivre graphiques, resumes et rapports financiers.\n4. Ouvrez le Profil pour changer la langue, la securite et les preferences de rapport.',
      'de':
          '1. Starte bei Transaktion hinzufuegen, um Einnahmen oder Ausgaben zu erfassen.\n2. Pruefe das Journal, um den Verlauf zu sehen und Eintraege bei Bedarf zu loeschen.\n3. Oeffne Statistik fuer Diagramme, Uebersichten und Finanzberichte.\n4. Oeffne Profil, um Sprache, Sicherheit und Berichtseinstellungen zu aendern.',
      'ar':
          '1. ابدأ من إضافة معاملة لتسجيل الدخل أو المصروفات.\n2. راجع السجل لمتابعة التاريخ وحذف السجلات عند الحاجة.\n3. افتح الإحصاءات لمتابعة الرسوم والملخصات والتقارير المالية.\n4. افتح الملف الشخصي لتغيير اللغة والأمان وتفضيلات التقارير.',
      'hi':
          '1. आय या खर्च दर्ज करने के लिए Add Transaction से शुरू करें।\n2. इतिहास देखने और जरूरत पड़ने पर एंट्री हटाने के लिए Journal देखें।\n3. चार्ट, राशि सारांश और वित्तीय रिपोर्ट देखने के लिए Statistics खोलें।\n4. भाषा, सुरक्षा और रिपोर्ट सेटिंग बदलने के लिए Profile खोलें।',
      'ja':
          '1. 収入や支出を記録するには取引追加から始めます。\n2. 履歴確認や不要な記録削除にはジャーナルを使います。\n3. グラフ、金額要約、財務レポートは統計で確認します。\n4. 言語、セキュリティ、レポート設定はプロフィールから変更します。',
      'ko':
          '1. 수입이나 지출을 기록하려면 거래 추가에서 시작합니다.\n2. 저널에서 내역을 확인하고 필요하면 항목을 삭제합니다.\n3. 통계에서 차트, 금액 요약, 재무 보고서를 확인합니다.\n4. 언어, 보안, 보고서 설정은 프로필에서 변경합니다.',
      'zh':
          '1. 从“添加交易”开始记录收入或支出。\n2. 在日志中查看历史，并在需要时删除记录。\n3. 在统计页面查看图表、金额摘要和财务报告。\n4. 在个人资料中修改语言、安全和报告偏好。',
      'th':
          '1. เริ่มจากหน้าเพิ่มธุรกรรมเพื่อบันทึกรายรับหรือรายจ่าย\n2. ตรวจสอบสมุดบันทึกเพื่อดูประวัติและลบรายการเมื่อจำเป็น\n3. ดูหน้าสถิติเพื่อติดตามกราฟ สรุปยอด และรายงานการเงิน\n4. เปิดหน้าโปรไฟล์เมื่อต้องการเปลี่ยนภาษา ความปลอดภัย และการตั้งค่ารายงาน',
    },
    'support_action_label': {
      'id': 'Mengerti',
      'en': 'Got it',
      'ms': 'Faham',
      'es': 'Entendido',
      'fr': 'Compris',
      'de': 'Verstanden',
      'ar': 'حسنا',
      'hi': 'समझ गया',
      'ja': '了解しました',
      'ko': '확인',
      'zh': '知道了',
      'th': 'เข้าใจแล้ว',
    },
    'support_action_feedback': {
      'id': 'Titik bantuan aktif dan siap digunakan.',
      'en': 'Support touchpoint is active and ready to use.',
      'ms': 'Titik bantuan aktif dan sedia digunakan.',
      'es': 'El punto de soporte esta activo y listo para usar.',
      'fr': 'Le point de support est actif et pret a etre utilise.',
      'de': 'Der Support-Kontaktpunkt ist aktiv und einsatzbereit.',
      'ar': 'نقطة الدعم نشطة وجاهزة للاستخدام.',
      'hi': 'सहायता संपर्क सक्रिय है और उपयोग के लिए तैयार है।',
      'ja': 'サポート導線は有効で、すぐに利用できます。',
      'ko': '지원 접점이 활성화되어 바로 사용할 수 있습니다.',
      'zh': '支持入口已启用，可以使用。',
      'th': 'จุดช่วยเหลือเปิดใช้งานแล้วและพร้อมใช้งาน',
    },
    'app_version_label': {
      'id': 'Versi aplikasi',
      'en': 'App version',
      'ms': 'Versi aplikasi',
      'es': 'Version de la app',
      'fr': 'Version de l application',
      'de': 'App-Version',
      'ar': 'إصدار التطبيق',
      'hi': 'ऐप संस्करण',
      'ja': 'アプリのバージョン',
      'ko': '앱 버전',
      'zh': '应用版本',
      'th': 'เวอร์ชันแอป',
    },
    'latest_build_label': {
      'id': 'Rilis aktif',
      'en': 'Current release',
      'ms': 'Keluaran aktif',
      'es': 'Version activa',
      'fr': 'Version active',
      'de': 'Aktuelle Version',
      'ar': 'الإصدار الحالي',
      'hi': 'वर्तमान संस्करण',
      'ja': '現在のリリース',
      'ko': '현재 릴리스',
      'zh': '当前版本',
      'th': 'รุ่นที่ใช้งานอยู่',
    },
    'language_name_id': {
      'id': 'Bahasa Indonesia',
      'en': 'Indonesian',
      'ms': 'Bahasa Indonesia',
      'es': 'Indonesio',
      'fr': 'Indonesien',
      'de': 'Indonesisch',
      'ar': 'الإندونيسية',
      'hi': 'इंडोनेशियाई',
      'ja': 'インドネシア語',
      'ko': '인도네시아어',
      'zh': '印度尼西亚语',
      'th': 'ภาษาอินโดนีเซีย',
    },
    'language_name_en': {
      'id': 'Inggris',
      'en': 'English',
      'ms': 'Bahasa Inggeris',
      'es': 'Ingles',
      'fr': 'Anglais',
      'de': 'Englisch',
      'ar': 'الإنجليزية',
      'hi': 'अंग्रेज़ी',
      'ja': '英語',
      'ko': '영어',
      'zh': '英语',
      'th': 'ภาษาอังกฤษ',
    },
    'language_name_ms': {
      'id': 'Melayu',
      'en': 'Malay',
      'ms': 'Bahasa Melayu',
      'es': 'Malayo',
      'fr': 'Malais',
      'de': 'Malaiisch',
      'ar': 'الملايوية',
      'hi': 'मलय',
      'ja': 'マレー語',
      'ko': '말레이어',
      'zh': '马来语',
      'th': 'ภาษามลายู',
    },
    'language_name_es': {
      'id': 'Spanyol',
      'en': 'Spanish',
      'ms': 'Sepanyol',
      'es': 'Espanol',
      'fr': 'Espagnol',
      'de': 'Spanisch',
      'ar': 'الإسبانية',
      'hi': 'स्पेनिश',
      'ja': 'スペイン語',
      'ko': '스페인어',
      'zh': '西班牙语',
      'th': 'ภาษาสเปน',
    },
    'language_name_fr': {
      'id': 'Prancis',
      'en': 'French',
      'ms': 'Perancis',
      'es': 'Frances',
      'fr': 'Francais',
      'de': 'Franzoesisch',
      'ar': 'الفرنسية',
      'hi': 'फ्रेंच',
      'ja': 'フランス語',
      'ko': '프랑스어',
      'zh': '法语',
      'th': 'ภาษาฝรั่งเศส',
    },
    'language_name_de': {
      'id': 'Jerman',
      'en': 'German',
      'ms': 'Jerman',
      'es': 'Aleman',
      'fr': 'Allemand',
      'de': 'Deutsch',
      'ar': 'الألمانية',
      'hi': 'जर्मन',
      'ja': 'ドイツ語',
      'ko': '독일어',
      'zh': '德语',
      'th': 'ภาษาเยอรมัน',
    },
    'language_name_ar': {
      'id': 'Arab',
      'en': 'Arabic',
      'ms': 'Arab',
      'es': 'Arabe',
      'fr': 'Arabe',
      'de': 'Arabisch',
      'ar': 'العربية',
      'hi': 'अरबी',
      'ja': 'アラビア語',
      'ko': '아랍어',
      'zh': '阿拉伯语',
      'th': 'ภาษาอาหรับ',
    },
    'language_name_hi': {
      'id': 'Hindi',
      'en': 'Hindi',
      'ms': 'Hindi',
      'es': 'Hindi',
      'fr': 'Hindi',
      'de': 'Hindi',
      'ar': 'الهندية',
      'hi': 'हिन्दी',
      'ja': 'ヒンディー語',
      'ko': '힌디어',
      'zh': '印地语',
      'th': 'ภาษาฮินดี',
    },
    'language_name_ja': {
      'id': 'Jepang',
      'en': 'Japanese',
      'ms': 'Jepun',
      'es': 'Japones',
      'fr': 'Japonais',
      'de': 'Japanisch',
      'ar': 'اليابانية',
      'hi': 'जापानी',
      'ja': '日本語',
      'ko': '일본어',
      'zh': '日语',
      'th': 'ภาษาญี่ปุ่น',
    },
    'language_name_ko': {
      'id': 'Korea',
      'en': 'Korean',
      'ms': 'Korea',
      'es': 'Coreano',
      'fr': 'Coreen',
      'de': 'Koreanisch',
      'ar': 'الكورية',
      'hi': 'कोरियाई',
      'ja': '韓国語',
      'ko': '한국어',
      'zh': '韩语',
      'th': 'ภาษาเกาหลี',
    },
    'language_name_zh': {
      'id': 'Mandarin',
      'en': 'Chinese',
      'ms': 'Cina',
      'es': 'Chino',
      'fr': 'Chinois',
      'de': 'Chinesisch',
      'ar': 'الصينية',
      'hi': 'चीनी',
      'ja': '中国語',
      'ko': '중국어',
      'zh': '中文',
      'th': 'ภาษาจีน',
    },
    'language_name_th': {
      'id': 'Thailand',
      'en': 'Thai',
      'ms': 'Thai',
      'es': 'Tailandes',
      'fr': 'Thai',
      'de': 'Thai',
      'ar': 'التايلاندية',
      'hi': 'थाई',
      'ja': 'タイ語',
      'ko': '태국어',
      'zh': '泰语',
      'th': 'ภาษาไทย',
    },
  };

  static const Map<String, Map<String, String>> _translations = {
    'app_description': {
      'id':
          'Catat arus uang harian, pantau pengeluaran, dan jaga keuangan tetap rapi.',
      'en':
          'Track daily money flow, monitor spending, and keep your finances in order.',
      'ms':
          'Catat aliran wang harian, pantau perbelanjaan, dan kekalkan kewangan yang teratur.',
      'es':
          'Registra el flujo diario de dinero, controla tus gastos y mantén tus finanzas en orden.',
      'fr':
          'Suivez vos flux d argent quotidiens, surveillez vos depenses et gardez vos finances en ordre.',
      'de':
          'Verfolge deinen taeglichen Geldfluss, kontrolliere Ausgaben und halte deine Finanzen geordnet.',
      'ar':
          'تتبع تدفق المال اليومي وراقب المصروفات وحافظ على تنظيم امورك المالية.',
      'hi':
          'दैनिक धन प्रवाह दर्ज करें, खर्च देखें और अपनी वित्तीय स्थिति व्यवस्थित रखें।',
      'ja': '毎日の資金の流れを記録し、支出を確認して家計を整えましょう。',
      'ko': '하루 자금 흐름을 기록하고 지출을 확인하며 재정을 정리하세요.',
      'zh': '记录每日资金流动，查看支出，让财务更有条理。',
      'th':
          'บันทึกการไหลของเงินรายวัน ตรวจสอบรายจ่าย และจัดการการเงินให้เป็นระเบียบ',
    },
    'splash_loading': {
      'id': 'Menyiapkan semuanya untuk kamu',
      'en': 'Getting everything ready for you',
      'ms': 'Sedang menyediakan semuanya untuk anda',
      'es': 'Preparando todo para ti',
      'fr': 'Preparation de tout pour vous',
      'de': 'Alles wird fuer dich vorbereitet',
      'ar': 'جار تجهيز كل شيء لك',
      'hi': 'आपके लिए सब कुछ तैयार किया जा रहा है',
      'ja': '準備を進めています',
      'ko': '모든 것을 준비하고 있습니다',
      'zh': '正在为你准备一切',
      'th': 'กําลังเตรียมทุกอย่างให้คุณ',
    },
    'onboarding_daily_badge': {
      'id': 'TRANSAKSI HARIAN',
      'en': 'DAILY TRANSACTIONS',
      'ms': 'TRANSAKSI HARIAN',
      'es': 'TRANSACCIONES DIARIAS',
      'fr': 'TRANSACTIONS QUOTIDIENNES',
      'de': 'TAEGLICHE TRANSAKTIONEN',
      'ar': 'المعاملات اليومية',
      'hi': 'दैनिक लेनदेन',
      'ja': '毎日の取引',
      'ko': '일일 거래',
      'zh': '每日交易',
      'th': 'ธุรกรรมรายวัน',
    },
    'onboarding_stats_badge': {
      'id': 'STATISTIK & LAPORAN',
      'en': 'STATISTICS & REPORTS',
      'ms': 'STATISTIK & LAPORAN',
      'es': 'ESTADISTICAS Y REPORTES',
      'fr': 'STATISTIQUES ET RAPPORTS',
      'de': 'STATISTIK UND BERICHTE',
      'ar': 'الإحصاءات والتقارير',
      'hi': 'सांख्यिकी और रिपोर्ट',
      'ja': '統計とレポート',
      'ko': '통계 및 보고서',
      'zh': '统计与报告',
      'th': 'สถิติและรายงาน',
    },
    'onboarding_setup_badge': {
      'id': 'SETUP PERTAMA',
      'en': 'FIRST SETUP',
      'ms': 'PENYEDIAAN PERTAMA',
      'es': 'PRIMERA CONFIGURACION',
      'fr': 'PREMIERE CONFIGURATION',
      'de': 'ERSTE EINRICHTUNG',
      'ar': 'الإعداد الأول',
      'hi': 'पहली सेटअप',
      'ja': '初回設定',
      'ko': '첫 설정',
      'zh': '首次设置',
      'th': 'ตั้งค่าเริ่มต้น',
    },
    'onboarding_swipe_hint': {
      'id': 'Geser untuk melihat fitur utama sebelum lanjut masuk.',
      'en': 'Swipe to preview the main features before you continue.',
      'ms': 'Leret untuk melihat ciri utama sebelum anda teruskan.',
      'es': 'Desliza para ver las funciones principales antes de continuar.',
      'fr':
          'Faites glisser pour voir les fonctions principales avant de continuer.',
      'de': 'Wische, um die Hauptfunktionen vor dem Fortfahren anzusehen.',
      'ar': 'اسحب لمعاينة الميزات الرئيسية قبل المتابعة.',
      'hi': 'आगे बढ़ने से पहले मुख्य सुविधाएं देखने के लिए स्वाइप करें।',
      'ja': '続行する前に主な機能をスワイプして確認してください。',
      'ko': '계속하기 전에 주요 기능을 스와이프하여 확인하세요.',
      'zh': '继续之前滑动查看主要功能。',
      'th': 'ปัดเพื่อดูฟีเจอร์หลักก่อนดำเนินการต่อ',
    },
    'onboarding_title_one': {
      'id': 'Catat uang masuk dan keluar tanpa ribet.',
      'en': 'Track money in and out without the hassle.',
      'ms': 'Catat wang masuk dan keluar tanpa rumit.',
      'es': 'Registra el dinero que entra y sale sin complicaciones.',
      'fr': 'Suivez l argent entrant et sortant sans complication.',
      'de': 'Behalte Einnahmen und Ausgaben ohne Aufwand im Blick.',
      'ar': 'سجل المال الداخل والخارج بسهولة.',
      'hi': 'आने और जाने वाले पैसों को बिना झंझट दर्ज करें।',
      'ja': 'お金の出入りを簡単に記録できます。',
      'ko': '들어오고 나가는 돈을 간편하게 기록하세요.',
      'zh': '轻松记录资金收入与支出。',
      'th': 'บันทึกรายรับและรายจ่ายได้อย่างง่ายดาย',
    },
    'onboarding_body_one': {
      'id':
          'Mulai dari kebutuhan harian, gaji, bonus, sampai pemasukan freelance. Semua transaksi tersusun rapi di satu aplikasi.',
      'en':
          'From daily needs, salary, bonuses, to freelance income. Every transaction stays organized in one app.',
      'ms':
          'Daripada keperluan harian, gaji, bonus hingga pendapatan bebas. Semua transaksi tersusun dalam satu aplikasi.',
      'es':
          'Desde gastos diarios, salario y bonos hasta ingresos freelance. Todo queda ordenado en una sola app.',
      'fr':
          'Des besoins quotidiens au salaire, aux bonus et aux revenus freelance. Tout reste organise dans une seule application.',
      'de':
          'Von taeglichen Ausgaben ueber Gehalt und Bonus bis zu Freelance-Einnahmen. Alles bleibt in einer App organisiert.',
      'ar':
          'من الاحتياجات اليومية والراتب والمكافآت إلى دخل العمل الحر، تبقى كل المعاملات منظمة في تطبيق واحد.',
      'hi':
          'दैनिक जरूरतों, वेतन, बोनस और फ्रीलांस आय तक, हर लेनदेन एक ही ऐप में व्यवस्थित रहता है।',
      'ja': '日々の支出、給与、ボーナス、フリーランス収入まで、すべての取引を1つのアプリで整理できます。',
      'ko': '일상 지출, 급여, 보너스, 프리랜스 수입까지 모든 거래를 하나의 앱에서 정리할 수 있습니다.',
      'zh': '从日常开销、工资、奖金到自由职业收入，所有交易都能在一个应用中整齐管理。',
      'th':
          'ตั้งแต่ค่าใช้จ่ายประจำวัน เงินเดือน โบนัส ไปจนถึงรายได้อิสระ ทุกธุรกรรมจะถูกจัดระเบียบในแอปเดียว',
    },
    'onboarding_title_two': {
      'id': 'Lihat statistik yang benar-benar membantu.',
      'en': 'See financial stats that actually help.',
      'ms': 'Lihat statistik kewangan yang benar-benar membantu.',
      'es': 'Ve estadisticas financieras que realmente ayudan.',
      'fr': 'Consultez des statistiques financieres vraiment utiles.',
      'de': 'Sieh Finanzstatistiken, die wirklich helfen.',
      'ar': 'اطلع على إحصاءات مالية مفيدة فعلا.',
      'hi': 'ऐसे वित्तीय आंकड़े देखें जो सच में मदद करें।',
      'ja': '本当に役立つ財務統計を確認できます。',
      'ko': '실제로 도움이 되는 재무 통계를 확인하세요.',
      'zh': '查看真正有帮助的财务统计。',
      'th': 'ดูสถิติการเงินที่ช่วยได้จริง',
    },
    'onboarding_body_two': {
      'id':
          'Pantau arus kas, kebiasaan belanja, dan laporan keuangan pribadi dengan tampilan yang ringan dan mudah dibaca.',
      'en':
          'Monitor cash flow, spending habits, and personal financial reports in a light and readable layout.',
      'ms':
          'Pantau aliran tunai, tabiat perbelanjaan, dan laporan kewangan peribadi dalam paparan yang mudah dibaca.',
      'es':
          'Controla el flujo de caja, los habitos de gasto y los reportes financieros personales en una vista ligera.',
      'fr':
          'Surveillez le flux de tresorerie, les habitudes de depense et les rapports financiers personnels dans une vue lisible.',
      'de':
          'Beobachte Cashflow, Ausgabengewohnheiten und persoenliche Finanzberichte in einem leicht lesbaren Layout.',
      'ar':
          'راقب التدفق النقدي وعادات الإنفاق والتقارير المالية الشخصية في واجهة خفيفة وسهلة القراءة.',
      'hi':
          'कैश फ्लो, खर्च की आदतें और व्यक्तिगत वित्तीय रिपोर्ट आसान लेआउट में देखें।',
      'ja': 'キャッシュフローや支出傾向、個人レポートを見やすいレイアウトで確認できます。',
      'ko': '현금 흐름, 소비 습관, 개인 재무 보고서를 가벼운 화면에서 확인하세요.',
      'zh': '在清晰易读的界面中查看现金流、消费习惯和个人财务报告。',
      'th':
          'ติดตามกระแสเงินสด พฤติกรรมการใช้จ่าย และรายงานการเงินส่วนตัวในเลย์เอาต์ที่อ่านง่าย',
    },
    'onboarding_title_three': {
      'id': 'Mulai dari saldo awal yang sesuai kondisi kamu.',
      'en': 'Start from an opening balance that matches your reality.',
      'ms': 'Mulakan dengan baki permulaan yang sesuai dengan keadaan anda.',
      'es': 'Empieza con un saldo inicial acorde a tu situacion.',
      'fr': 'Commencez avec un solde initial adapte a votre situation.',
      'de': 'Starte mit einem Anfangssaldo, der zu deiner Situation passt.',
      'ar': 'ابدأ برصيد افتتاحي يناسب وضعك الحقيقي.',
      'hi':
          'ऐसे शुरुआती बैलेंस से शुरू करें जो आपकी वास्तविक स्थिति से मेल खाए।',
      'ja': '実際の状況に合った初期残高から始めましょう。',
      'ko': '현재 상황에 맞는 시작 잔액으로 시작하세요.',
      'zh': '从符合你实际情况的初始余额开始。',
      'th': 'เริ่มจากยอดเงินตั้งต้นที่ตรงกับสถานการณ์จริงของคุณ',
    },
    'onboarding_body_three': {
      'id':
          'Setelah masuk atau daftar, kamu bisa atur saldo awal supaya dashboard dan laporan langsung menghitung dari angka nyata.',
      'en':
          'After signing in or registering, set your opening balance so the dashboard and reports start from real numbers.',
      'ms':
          'Selepas log masuk atau mendaftar, tetapkan baki permulaan supaya papan pemuka dan laporan bermula daripada angka sebenar.',
      'es':
          'Despues de iniciar sesion o registrarte, define tu saldo inicial para que el panel y los reportes partan de cifras reales.',
      'fr':
          'Apres connexion ou inscription, definissez votre solde initial pour que le tableau de bord et les rapports partent de chiffres reels.',
      'de':
          'Lege nach dem Anmelden oder Registrieren deinen Anfangssaldo fest, damit Dashboard und Berichte mit echten Zahlen starten.',
      'ar':
          'بعد تسجيل الدخول أو إنشاء الحساب، حدد رصيدك الافتتاحي حتى تبدأ اللوحة والتقارير بأرقام حقيقية.',
      'hi':
          'साइन इन या रजिस्टर करने के बाद शुरुआती बैलेंस सेट करें ताकि डैशबोर्ड और रिपोर्ट वास्तविक आंकड़ों से शुरू हों।',
      'ja': 'サインインまたは登録後に初期残高を設定すると、ダッシュボードとレポートが実際の金額から始まります。',
      'ko': '로그인 또는 회원가입 후 시작 잔액을 설정하면 대시보드와 보고서가 실제 금액으로 시작됩니다.',
      'zh': '登录或注册后设置初始余额，让仪表板和报告从真实数字开始计算。',
      'th':
          'หลังจากเข้าสู่ระบบหรือสมัครสมาชิก ให้ตั้งค่ายอดเงินตั้งต้นเพื่อให้แดชบอร์ดและรายงานเริ่มจากตัวเลขจริง',
    },
    'next_slide': {
      'id': 'Lanjut slide berikutnya',
      'en': 'Continue to next slide',
      'ms': 'Teruskan ke slaid seterusnya',
      'es': 'Continuar a la siguiente diapositiva',
      'fr': 'Continuer vers la diapositive suivante',
      'de': 'Zur naechsten Folie',
      'ar': 'المتابعة إلى الشريحة التالية',
      'hi': 'अगली स्लाइड पर जाएं',
      'ja': '次のスライドへ',
      'ko': '다음 슬라이드로',
      'zh': '继续到下一页',
      'th': 'ไปสไลด์ถัดไป',
    },
    'continue_to_signin': {
      'id': 'Lanjut ke metode masuk',
      'en': 'Continue to sign-in methods',
      'ms': 'Teruskan ke kaedah log masuk',
      'es': 'Continuar a los metodos de acceso',
      'fr': 'Continuer vers les methodes de connexion',
      'de': 'Weiter zu den Anmeldemethoden',
      'ar': 'المتابعة إلى طرق تسجيل الدخول',
      'hi': 'साइन-इन विकल्पों पर जाएं',
      'ja': 'サインイン方法へ進む',
      'ko': '로그인 방법으로 이동',
      'zh': '继续到登录方式',
      'th': 'ไปยังวิธีเข้าสู่ระบบ',
    },
    'onboarding_card_title': {
      'id': 'Yang bisa kamu lakukan',
      'en': 'What you can do here',
      'ms': 'Apa yang anda boleh lakukan di sini',
      'es': 'Lo que puedes hacer aqui',
      'fr': 'Ce que vous pouvez faire ici',
      'de': 'Was du hier tun kannst',
      'ar': 'ما الذي يمكنك فعله هنا',
      'hi': 'आप यहां क्या कर सकते हैं',
      'ja': 'ここでできること',
      'ko': '여기서 할 수 있는 일',
      'zh': '你可以在这里做什么',
      'th': 'สิ่งที่คุณทำได้ที่นี่',
    },
    'onboarding_card_highlight': {
      'id':
          'Catatan harian, laporan bulanan, dan saldo yang terbarui otomatis.',
      'en':
          'Daily records, monthly reports, and balances that update automatically.',
      'ms':
          'Catatan harian, laporan bulanan, dan baki yang dikemas kini secara automatik.',
      'es':
          'Registros diarios, informes mensuales y saldos que se actualizan automaticamente.',
      'fr':
          'Enregistrements quotidiens, rapports mensuels et soldes mis a jour automatiquement.',
      'de':
          'Taegliche Eintraege, Monatsberichte und automatisch aktualisierte Salden.',
      'ar': 'سجلات يومية وتقارير شهرية وأرصدة تتحدث تلقائيا.',
      'hi': 'दैनिक रिकॉर्ड, मासिक रिपोर्ट और अपने आप अपडेट होने वाला बैलेंस।',
      'ja': '日々の記録、月次レポート、自動更新される残高。',
      'ko': '일일 기록, 월간 보고서, 자동으로 업데이트되는 잔액.',
      'zh': '每日记录、每月报告和自动更新的余额。',
      'th': 'บันทึกรายวัน รายงานรายเดือน และยอดคงเหลือที่อัปเดตอัตโนมัติ',
    },
    'onboarding_card_hint': {
      'id': 'Semuanya disiapkan supaya kamu bisa langsung mulai mencatat.',
      'en': 'Everything is prepared so you can start tracking right away.',
      'ms': 'Semuanya disediakan supaya anda boleh mula merekod dengan segera.',
      'es': 'Todo esta preparado para que empieces a registrar de inmediato.',
      'fr': 'Tout est pret pour que vous commenciez a suivre immediatement.',
      'de': 'Alles ist vorbereitet, damit du sofort loslegen kannst.',
      'ar': 'تم تجهيز كل شيء لتبدأ بالتتبع مباشرة.',
      'hi': 'सब कुछ तैयार है ताकि आप तुरंत रिकॉर्ड करना शुरू कर सकें।',
      'ja': 'すぐに記録を始められるよう、すべて準備されています。',
      'ko': '바로 기록을 시작할 수 있도록 모든 것이 준비되어 있습니다.',
      'zh': '一切都已准备好，你可以立即开始记录。',
      'th': 'ทุกอย่างพร้อมแล้วเพื่อให้คุณเริ่มบันทึกได้ทันที',
    },
    'nav_home': {
      'id': 'Beranda',
      'en': 'Home',
      'ms': 'Laman',
      'es': 'Inicio',
      'fr': 'Accueil',
      'de': 'Start',
      'ar': 'الرئيسية',
      'hi': 'होम',
      'ja': 'ホーム',
      'ko': '홈',
      'zh': '首页',
      'th': 'หน้าแรก',
    },
    'nav_transactions': {
      'id': 'Transaksi',
      'en': 'Transactions',
      'ms': 'Transaksi',
      'es': 'Transacciones',
      'fr': 'Transactions',
      'de': 'Transaktionen',
      'ar': 'المعاملات',
      'hi': 'लेनदेन',
      'ja': '取引',
      'ko': '거래',
      'zh': '交易',
      'th': 'ธุรกรรม',
    },
    'nav_journal': {
      'id': 'Jurnal',
      'en': 'Journal',
      'ms': 'Jurnal',
      'es': 'Diario',
      'fr': 'Journal',
      'de': 'Journal',
      'ar': 'السجل',
      'hi': 'जर्नल',
      'ja': '記録',
      'ko': '저널',
      'zh': '日志',
      'th': 'สมุดบันทึก',
    },
    'nav_statistics': {
      'id': 'Statistik',
      'en': 'Statistics',
      'ms': 'Statistik',
      'es': 'Estadisticas',
      'fr': 'Statistiques',
      'de': 'Statistik',
      'ar': 'الإحصاءات',
      'hi': 'आंकड़े',
      'ja': '統計',
      'ko': '통계',
      'zh': '统计',
      'th': 'สถิติ',
    },
    'nav_profile': {
      'id': 'Profil',
      'en': 'Profile',
      'ms': 'Profil',
      'es': 'Perfil',
      'fr': 'Profil',
      'de': 'Profil',
      'ar': 'الملف',
      'hi': 'प्रोफ़ाइल',
      'ja': 'プロフィール',
      'ko': '프로필',
      'zh': '个人资料',
      'th': 'โปรไฟล์',
    },
    'dashboard_title': {
      'id': 'Ringkasan Keuangan',
      'en': 'Financial Overview',
      'ms': 'Ringkasan Kewangan',
      'es': 'Resumen financiero',
      'fr': 'Apercu financier',
      'de': 'Finanzueberblick',
      'ar': 'نظرة مالية عامة',
      'hi': 'वित्तीय सारांश',
      'ja': '財務概要',
      'ko': '재무 개요',
      'zh': '财务概览',
      'th': 'ภาพรวมการเงิน',
    },
    'dashboard_recent': {
      'id': 'Transaksi terbaru',
      'en': 'Recent transactions',
      'ms': 'Transaksi terkini',
      'es': 'Transacciones recientes',
      'fr': 'Transactions recentes',
      'de': 'Letzte Transaktionen',
      'ar': 'احدث المعاملات',
      'hi': 'हाल की लेनदेन',
      'ja': '最近の取引',
      'ko': '최근 거래',
      'zh': '最近交易',
      'th': 'ธุรกรรมล่าสุด',
    },
    'dashboard_open_journal': {
      'id': 'Buka jurnal',
      'en': 'Open journal',
      'ms': 'Buka jurnal',
      'es': 'Abrir diario',
      'fr': 'Ouvrir le journal',
      'de': 'Journal oeffnen',
      'ar': 'فتح السجل',
      'hi': 'जर्नल खोलें',
      'ja': '記録を開く',
      'ko': '저널 열기',
      'zh': '打开日志',
      'th': 'เปิดสมุดบันทึก',
    },
    'entry_title': {
      'id': 'Tambah Transaksi',
      'en': 'Add Transaction',
      'ms': 'Tambah Transaksi',
      'es': 'Agregar transaccion',
      'fr': 'Ajouter une transaction',
      'de': 'Transaktion hinzufuegen',
      'ar': 'إضافة معاملة',
      'hi': 'लेनदेन जोड़ें',
      'ja': '取引を追加',
      'ko': '거래 추가',
      'zh': '添加交易',
      'th': 'เพิ่มธุรกรรม',
    },
    'entry_subtitle': {
      'id': 'Form transaksi harian',
      'en': 'Daily transaction form',
      'ms': 'Borang transaksi harian',
      'es': 'Formulario diario',
      'fr': 'Formulaire quotidien',
      'de': 'Taegliches Formular',
      'ar': 'نموذج المعاملة اليومية',
      'hi': 'दैनिक लेनदेन फॉर्म',
      'ja': '日次取引フォーム',
      'ko': '일일 거래 양식',
      'zh': '每日交易表单',
      'th': 'แบบฟอร์มธุรกรรมรายวัน',
    },
    'journal_title': {
      'id': 'Jurnal Transaksi',
      'en': 'Transaction Journal',
      'ms': 'Jurnal Transaksi',
      'es': 'Diario de transacciones',
      'fr': 'Journal des transactions',
      'de': 'Transaktionsjournal',
      'ar': 'سجل المعاملات',
      'hi': 'लेनदेन जर्नल',
      'ja': '取引ジャーナル',
      'ko': '거래 저널',
      'zh': '交易日志',
      'th': 'บันทึกธุรกรรม',
    },
    'journal_subtitle': {
      'id': 'Riwayat keuangan harian',
      'en': 'Daily finance history',
      'ms': 'Sejarah kewangan harian',
      'es': 'Historial financiero diario',
      'fr': 'Historique financier quotidien',
      'de': 'Taegliche Finanzhistorie',
      'ar': 'السجل المالي اليومي',
      'hi': 'दैनिक वित्तीय इतिहास',
      'ja': '日々の家計履歴',
      'ko': '일일 재무 기록',
      'zh': '每日财务记录',
      'th': 'ประวัติการเงินรายวัน',
    },
    'statistics_title': {
      'id': 'Statistik Keuangan',
      'en': 'Financial Statistics',
      'ms': 'Statistik Kewangan',
      'es': 'Estadisticas financieras',
      'fr': 'Statistiques financieres',
      'de': 'Finanzstatistik',
      'ar': 'إحصاءات مالية',
      'hi': 'वित्तीय आंकड़े',
      'ja': '財務統計',
      'ko': '재무 통계',
      'zh': '财务统计',
      'th': 'สถิติการเงิน',
    },
    'statistics_subtitle': {
      'id': 'Ringkasan keuangan pribadi',
      'en': 'Personal finance summary',
      'ms': 'Ringkasan kewangan peribadi',
      'es': 'Resumen financiero personal',
      'fr': 'Resume financier personnel',
      'de': 'Persoenliche Finanzuebersicht',
      'ar': 'ملخص مالي شخصي',
      'hi': 'व्यक्तिगत वित्तीय सारांश',
      'ja': '個人財務サマリー',
      'ko': '개인 재무 요약',
      'zh': '个人财务摘要',
      'th': 'สรุปการเงินส่วนบุคคล',
    },
    'profile_title': {
      'id': 'Profil & Akun',
      'en': 'Profile & Account',
      'ms': 'Profil & Akaun',
      'es': 'Perfil y cuenta',
      'fr': 'Profil et compte',
      'de': 'Profil und Konto',
      'ar': 'الملف والحساب',
      'hi': 'प्रोफ़ाइल और खाता',
      'ja': 'プロフィールとアカウント',
      'ko': '프로필 및 계정',
      'zh': '资料与账户',
      'th': 'โปรไฟล์และบัญชี',
    },
    'profile_subtitle': {
      'id': 'Data akun dan preferensi',
      'en': 'Account data and preferences',
      'ms': 'Data akaun dan pilihan',
      'es': 'Datos y preferencias',
      'fr': 'Donnees et preferences',
      'de': 'Kontodaten und Einstellungen',
      'ar': 'بيانات الحساب والتفضيلات',
      'hi': 'खाता जानकारी और प्राथमिकताएं',
      'ja': 'アカウント情報と設定',
      'ko': '계정 정보와 설정',
      'zh': '账户信息与偏好',
      'th': 'ข้อมูลบัญชีและการตั้งค่า',
    },
    'settings_title': {
      'id': 'Pengaturan aplikasi',
      'en': 'App settings',
      'ms': 'Tetapan aplikasi',
      'es': 'Configuracion de la app',
      'fr': 'Parametres de l application',
      'de': 'App-Einstellungen',
      'ar': 'إعدادات التطبيق',
      'hi': 'ऐप सेटिंग्स',
      'ja': 'アプリ設定',
      'ko': '앱 설정',
      'zh': '应用设置',
      'th': 'การตั้งค่าแอป',
    },
    'cat_food': {
      'id': 'Makan & Minum',
      'en': 'Food & Drink',
      'ms': 'Makan & Minum',
      'es': 'Comida y bebida',
      'fr': 'Nourriture et boisson',
      'de': 'Essen und Trinken',
      'ar': 'طعام وشراب',
      'hi': 'खाना और पेय',
      'ja': '食事と飲み物',
      'ko': '식음료',
      'zh': '餐饮',
      'th': 'อาหารและเครื่องดื่ม',
    },
    'cat_transport': {
      'id': 'Transportasi',
      'en': 'Transportation',
      'ms': 'Pengangkutan',
      'es': 'Transporte',
      'fr': 'Transport',
      'de': 'Transport',
      'ar': 'النقل',
      'hi': 'परिवहन',
      'ja': '交通',
      'ko': '교통',
      'zh': '交通',
      'th': 'การเดินทาง',
    },
    'cat_groceries': {
      'id': 'Belanja Rumah',
      'en': 'Home Groceries',
      'ms': 'Barangan Rumah',
      'es': 'Compras del hogar',
      'fr': 'Courses maison',
      'de': 'Haushaltseinkauf',
      'ar': 'مشتريات المنزل',
      'hi': 'घर का सामान',
      'ja': '日用品',
      'ko': '생활용품',
      'zh': '家庭杂货',
      'th': 'ของใช้ในบ้าน',
    },
    'cat_lifestyle': {
      'id': 'Gaya Hidup',
      'en': 'Lifestyle',
      'ms': 'Gaya Hidup',
      'es': 'Estilo de vida',
      'fr': 'Style de vie',
      'de': 'Lifestyle',
      'ar': 'نمط الحياة',
      'hi': 'लाइफस्टाइल',
      'ja': 'ライフスタイル',
      'ko': '라이프스타일',
      'zh': '生活方式',
      'th': 'ไลฟ์สไตล์',
    },
    'cat_bills': {
      'id': 'Tagihan',
      'en': 'Bills',
      'ms': 'Bil',
      'es': 'Facturas',
      'fr': 'Factures',
      'de': 'Rechnungen',
      'ar': 'فواتير',
      'hi': 'बिल',
      'ja': '請求書',
      'ko': '청구서',
      'zh': '账单',
      'th': 'บิล',
    },
    'cat_shopping': {
      'id': 'Belanja',
      'en': 'Shopping',
      'ms': 'Membeli-belah',
      'es': 'Compras',
      'fr': 'Achats',
      'de': 'Einkaufen',
      'ar': 'تسوق',
      'hi': 'खरीदारी',
      'ja': '買い物',
      'ko': '쇼핑',
      'zh': '购物',
      'th': 'ช้อปปิ้ง',
    },
    'cat_health': {
      'id': 'Kesehatan',
      'en': 'Health',
      'ms': 'Kesihatan',
      'es': 'Salud',
      'fr': 'Sante',
      'de': 'Gesundheit',
      'ar': 'الصحة',
      'hi': 'स्वास्थ्य',
      'ja': '健康',
      'ko': '건강',
      'zh': '健康',
      'th': 'สุขภาพ',
    },
    'cat_education': {
      'id': 'Pendidikan',
      'en': 'Education',
      'ms': 'Pendidikan',
      'es': 'Educacion',
      'fr': 'Education',
      'de': 'Bildung',
      'ar': 'التعليم',
      'hi': 'शिक्षा',
      'ja': '教育',
      'ko': '교육',
      'zh': '教育',
      'th': 'การศึกษา',
    },
    'cat_entertainment': {
      'id': 'Hiburan',
      'en': 'Entertainment',
      'ms': 'Hiburan',
      'es': 'Entretenimiento',
      'fr': 'Divertissement',
      'de': 'Unterhaltung',
      'ar': 'ترفيه',
      'hi': 'मनोरंजन',
      'ja': '娯楽',
      'ko': '엔터테인먼트',
      'zh': '娱乐',
      'th': 'ความบันเทิง',
    },
    'cat_salary': {
      'id': 'Gaji',
      'en': 'Salary',
      'ms': 'Gaji',
      'es': 'Salario',
      'fr': 'Salaire',
      'de': 'Gehalt',
      'ar': 'راتب',
      'hi': 'वेतन',
      'ja': '給与',
      'ko': '급여',
      'zh': '工资',
      'th': 'เงินเดือน',
    },
    'cat_freelance': {
      'id': 'Freelance',
      'en': 'Freelance',
      'ms': 'Kerja Bebas',
      'es': 'Trabajo independiente',
      'fr': 'Freelance',
      'de': 'Freelance',
      'ar': 'عمل حر',
      'hi': 'फ्रीलांस',
      'ja': 'フリーランス',
      'ko': '프리랜스',
      'zh': '自由职业',
      'th': 'ฟรีแลนซ์',
    },
    'cat_bonus': {
      'id': 'Bonus',
      'en': 'Bonus',
      'ms': 'Bonus',
      'es': 'Bono',
      'fr': 'Bonus',
      'de': 'Bonus',
      'ar': 'مكافأة',
      'hi': 'बोनस',
      'ja': 'ボーナス',
      'ko': '보너스',
      'zh': '奖金',
      'th': 'โบนัส',
    },
    'cat_investment': {
      'id': 'Investasi',
      'en': 'Investment',
      'ms': 'Pelaburan',
      'es': 'Inversion',
      'fr': 'Investissement',
      'de': 'Investition',
      'ar': 'استثمار',
      'hi': 'निवेश',
      'ja': '投資',
      'ko': '투자',
      'zh': '投资',
      'th': 'การลงทุน',
    },
    'cat_gift': {
      'id': 'Hadiah',
      'en': 'Gift',
      'ms': 'Hadiah',
      'es': 'Regalo',
      'fr': 'Cadeau',
      'de': 'Geschenk',
      'ar': 'هدية',
      'hi': 'उपहार',
      'ja': '贈り物',
      'ko': '선물',
      'zh': '礼物',
      'th': 'ของขวัญ',
    },
    'cat_opening_balance': {
      'id': 'Saldo Awal',
      'en': 'Opening Balance',
      'ms': 'Baki Permulaan',
      'es': 'Saldo inicial',
      'fr': 'Solde initial',
      'de': 'Anfangssaldo',
      'ar': 'الرصيد الافتتاحي',
      'hi': 'प्रारंभिक शेष',
      'ja': '初期残高',
      'ko': '시작 잔액',
      'zh': '初始余额',
      'th': 'ยอดเงินเริ่มต้น',
    },
    'account_main': {
      'id': 'Akun Utama',
      'en': 'Main Account',
      'ms': 'Akaun Utama',
      'es': 'Cuenta principal',
      'fr': 'Compte principal',
      'de': 'Hauptkonto',
      'ar': 'الحساب الرئيسي',
      'hi': 'मुख्य खाता',
      'ja': 'メイン口座',
      'ko': '메인 계정',
      'zh': '主账户',
      'th': 'บัญชีหลัก',
    },
    'account_income_wallet': {
      'id': 'Dompet Pemasukan',
      'en': 'Income Wallet',
      'ms': 'Dompet Pendapatan',
      'es': 'Billetera de ingresos',
      'fr': 'Portefeuille de revenus',
      'de': 'Einnahmen-Wallet',
      'ar': 'محفظة الدخل',
      'hi': 'आय वॉलेट',
      'ja': '収入ウォレット',
      'ko': '수입 지갑',
      'zh': '收入钱包',
      'th': 'กระเป๋ารายรับ',
    },
    'account_payroll': {
      'id': 'Akun Payroll',
      'en': 'Payroll Account',
      'ms': 'Akaun Gaji',
      'es': 'Cuenta de nomina',
      'fr': 'Compte salaire',
      'de': 'Gehaltskonto',
      'ar': 'حساب الرواتب',
      'hi': 'वेतन खाता',
      'ja': '給与口座',
      'ko': '급여 계정',
      'zh': '工资账户',
      'th': 'บัญชีเงินเดือน',
    },
    'filter_all': {
      'id': 'Semua',
      'en': 'All',
      'ms': 'Semua',
      'es': 'Todo',
      'fr': 'Tout',
      'de': 'Alle',
      'ar': 'الكل',
      'hi': 'सभी',
      'ja': 'すべて',
      'ko': '전체',
      'zh': '全部',
      'th': 'ทั้งหมด',
    },
    'filter_income': {
      'id': 'Pemasukan',
      'en': 'Income',
      'ms': 'Pendapatan',
      'es': 'Ingresos',
      'fr': 'Revenus',
      'de': 'Einnahmen',
      'ar': 'الدخل',
      'hi': 'आय',
      'ja': '収入',
      'ko': '수입',
      'zh': '收入',
      'th': 'รายรับ',
    },
    'filter_expense': {
      'id': 'Pengeluaran',
      'en': 'Expense',
      'ms': 'Perbelanjaan',
      'es': 'Gastos',
      'fr': 'Depenses',
      'de': 'Ausgaben',
      'ar': 'المصروف',
      'hi': 'खर्च',
      'ja': '支出',
      'ko': '지출',
      'zh': '支出',
      'th': 'รายจ่าย',
    },
    'period_weekly': {
      'id': 'Mingguan',
      'en': 'Weekly',
      'ms': 'Mingguan',
      'es': 'Semanal',
      'fr': 'Hebdomadaire',
      'de': 'Woechentlich',
      'ar': 'اسبوعي',
      'hi': 'साप्ताहिक',
      'ja': '週間',
      'ko': '주간',
      'zh': '每周',
      'th': 'รายสัปดาห์',
    },
    'period_monthly': {
      'id': 'Bulanan',
      'en': 'Monthly',
      'ms': 'Bulanan',
      'es': 'Mensual',
      'fr': 'Mensuel',
      'de': 'Monatlich',
      'ar': 'شهري',
      'hi': 'मासिक',
      'ja': '月間',
      'ko': '월간',
      'zh': '每月',
      'th': 'รายเดือน',
    },
    'period_yearly': {
      'id': 'Tahunan',
      'en': 'Yearly',
      'ms': 'Tahunan',
      'es': 'Anual',
      'fr': 'Annuel',
      'de': 'Jaehrlich',
      'ar': 'سنوي',
      'hi': 'वार्षिक',
      'ja': '年間',
      'ko': '연간',
      'zh': '每年',
      'th': 'รายปี',
    },
    'role_private_employee': {
      'id': 'Karyawan Swasta',
      'en': 'Private Employee',
      'ms': 'Pekerja Swasta',
      'es': 'Empleado privado',
      'fr': 'Employe prive',
      'de': 'Privatangestellter',
      'ar': 'موظف قطاع خاص',
      'hi': 'निजी कर्मचारी',
      'ja': '民間社員',
      'ko': '민간 직원',
      'zh': '私营员工',
      'th': 'พนักงานเอกชน',
    },
    'joined_since': {
      'id': 'Bergabung sejak Januari 2026',
      'en': 'Joined since January 2026',
      'ms': 'Menyertai sejak Januari 2026',
      'es': 'Se unio en enero de 2026',
      'fr': 'Inscrit depuis janvier 2026',
      'de': 'Seit Januar 2026 dabei',
      'ar': 'منضم منذ يناير 2026',
      'hi': 'जनवरी 2026 से जुड़े',
      'ja': '2026年1月から利用中',
      'ko': '2026년 1월부터 이용',
      'zh': '自2026年1月加入',
      'th': 'เข้าร่วมตั้งแต่มกราคม 2026',
    },
  };
}
