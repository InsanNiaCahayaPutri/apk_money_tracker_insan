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
    final table = _translations[key];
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

  static const Map<String, Map<String, String>> _translations = {
    'app_description': {
      'id': 'Catat arus uang harian, pantau pengeluaran, dan jaga keuangan tetap rapi.',
      'en': 'Track daily money flow, monitor spending, and keep your finances in order.',
      'ms': 'Catat aliran wang harian, pantau perbelanjaan, dan kekalkan kewangan yang teratur.',
      'es': 'Registra el flujo diario de dinero, controla tus gastos y mantén tus finanzas en orden.',
      'fr': 'Suivez vos flux d argent quotidiens, surveillez vos depenses et gardez vos finances en ordre.',
      'de': 'Verfolge deinen taeglichen Geldfluss, kontrolliere Ausgaben und halte deine Finanzen geordnet.',
      'ar': 'تتبع تدفق المال اليومي وراقب المصروفات وحافظ على تنظيم امورك المالية.',
      'hi': 'दैनिक धन प्रवाह दर्ज करें, खर्च देखें और अपनी वित्तीय स्थिति व्यवस्थित रखें।',
      'ja': '毎日の資金の流れを記録し、支出を確認して家計を整えましょう。',
      'ko': '하루 자금 흐름을 기록하고 지출을 확인하며 재정을 정리하세요.',
      'zh': '记录每日资金流动，查看支出，让财务更有条理。',
      'th': 'บันทึกการไหลของเงินรายวัน ตรวจสอบรายจ่าย และจัดการการเงินให้เป็นระเบียบ',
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
      'fr': 'Faites glisser pour voir les fonctions principales avant de continuer.',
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
      'id': 'Mulai dari kebutuhan harian, gaji, bonus, sampai pemasukan freelance. Semua transaksi tersusun rapi di satu aplikasi.',
      'en': 'From daily needs, salary, bonuses, to freelance income. Every transaction stays organized in one app.',
      'ms': 'Daripada keperluan harian, gaji, bonus hingga pendapatan bebas. Semua transaksi tersusun dalam satu aplikasi.',
      'es': 'Desde gastos diarios, salario y bonos hasta ingresos freelance. Todo queda ordenado en una sola app.',
      'fr': 'Des besoins quotidiens au salaire, aux bonus et aux revenus freelance. Tout reste organise dans une seule application.',
      'de': 'Von taeglichen Ausgaben ueber Gehalt und Bonus bis zu Freelance-Einnahmen. Alles bleibt in einer App organisiert.',
      'ar': 'من الاحتياجات اليومية والراتب والمكافآت إلى دخل العمل الحر، تبقى كل المعاملات منظمة في تطبيق واحد.',
      'hi': 'दैनिक जरूरतों, वेतन, बोनस और फ्रीलांस आय तक, हर लेनदेन एक ही ऐप में व्यवस्थित रहता है।',
      'ja': '日々の支出、給与、ボーナス、フリーランス収入まで、すべての取引を1つのアプリで整理できます。',
      'ko': '일상 지출, 급여, 보너스, 프리랜스 수입까지 모든 거래를 하나의 앱에서 정리할 수 있습니다.',
      'zh': '从日常开销、工资、奖金到自由职业收入，所有交易都能在一个应用中整齐管理。',
      'th': 'ตั้งแต่ค่าใช้จ่ายประจำวัน เงินเดือน โบนัส ไปจนถึงรายได้อิสระ ทุกธุรกรรมจะถูกจัดระเบียบในแอปเดียว',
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
      'id': 'Pantau arus kas, kebiasaan belanja, dan laporan keuangan pribadi dengan tampilan yang ringan dan mudah dibaca.',
      'en': 'Monitor cash flow, spending habits, and personal financial reports in a light and readable layout.',
      'ms': 'Pantau aliran tunai, tabiat perbelanjaan, dan laporan kewangan peribadi dalam paparan yang mudah dibaca.',
      'es': 'Controla el flujo de caja, los habitos de gasto y los reportes financieros personales en una vista ligera.',
      'fr': 'Surveillez le flux de tresorerie, les habitudes de depense et les rapports financiers personnels dans une vue lisible.',
      'de': 'Beobachte Cashflow, Ausgabengewohnheiten und persoenliche Finanzberichte in einem leicht lesbaren Layout.',
      'ar': 'راقب التدفق النقدي وعادات الإنفاق والتقارير المالية الشخصية في واجهة خفيفة وسهلة القراءة.',
      'hi': 'कैश फ्लो, खर्च की आदतें और व्यक्तिगत वित्तीय रिपोर्ट आसान लेआउट में देखें।',
      'ja': 'キャッシュフローや支出傾向、個人レポートを見やすいレイアウトで確認できます。',
      'ko': '현금 흐름, 소비 습관, 개인 재무 보고서를 가벼운 화면에서 확인하세요.',
      'zh': '在清晰易读的界面中查看现金流、消费习惯和个人财务报告。',
      'th': 'ติดตามกระแสเงินสด พฤติกรรมการใช้จ่าย และรายงานการเงินส่วนตัวในเลย์เอาต์ที่อ่านง่าย',
    },
    'onboarding_title_three': {
      'id': 'Mulai dari saldo awal yang sesuai kondisi kamu.',
      'en': 'Start from an opening balance that matches your reality.',
      'ms': 'Mulakan dengan baki permulaan yang sesuai dengan keadaan anda.',
      'es': 'Empieza con un saldo inicial acorde a tu situacion.',
      'fr': 'Commencez avec un solde initial adapte a votre situation.',
      'de': 'Starte mit einem Anfangssaldo, der zu deiner Situation passt.',
      'ar': 'ابدأ برصيد افتتاحي يناسب وضعك الحقيقي.',
      'hi': 'ऐसे शुरुआती बैलेंस से शुरू करें जो आपकी वास्तविक स्थिति से मेल खाए।',
      'ja': '実際の状況に合った初期残高から始めましょう。',
      'ko': '현재 상황에 맞는 시작 잔액으로 시작하세요.',
      'zh': '从符合你实际情况的初始余额开始。',
      'th': 'เริ่มจากยอดเงินตั้งต้นที่ตรงกับสถานการณ์จริงของคุณ',
    },
    'onboarding_body_three': {
      'id': 'Setelah masuk atau daftar, kamu bisa atur saldo awal supaya dashboard dan laporan langsung menghitung dari angka nyata.',
      'en': 'After signing in or registering, set your opening balance so the dashboard and reports start from real numbers.',
      'ms': 'Selepas log masuk atau mendaftar, tetapkan baki permulaan supaya papan pemuka dan laporan bermula daripada angka sebenar.',
      'es': 'Despues de iniciar sesion o registrarte, define tu saldo inicial para que el panel y los reportes partan de cifras reales.',
      'fr': 'Apres connexion ou inscription, definissez votre solde initial pour que le tableau de bord et les rapports partent de chiffres reels.',
      'de': 'Lege nach dem Anmelden oder Registrieren deinen Anfangssaldo fest, damit Dashboard und Berichte mit echten Zahlen starten.',
      'ar': 'بعد تسجيل الدخول أو إنشاء الحساب، حدد رصيدك الافتتاحي حتى تبدأ اللوحة والتقارير بأرقام حقيقية.',
      'hi': 'साइन इन या रजिस्टर करने के बाद शुरुआती बैलेंस सेट करें ताकि डैशबोर्ड और रिपोर्ट वास्तविक आंकड़ों से शुरू हों।',
      'ja': 'サインインまたは登録後に初期残高を設定すると、ダッシュボードとレポートが実際の金額から始まります。',
      'ko': '로그인 또는 회원가입 후 시작 잔액을 설정하면 대시보드와 보고서가 실제 금액으로 시작됩니다.',
      'zh': '登录或注册后设置初始余额，让仪表板和报告从真实数字开始计算。',
      'th': 'หลังจากเข้าสู่ระบบหรือสมัครสมาชิก ให้ตั้งค่ายอดเงินตั้งต้นเพื่อให้แดชบอร์ดและรายงานเริ่มจากตัวเลขจริง',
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
      'id': 'Catatan harian, laporan bulanan, dan saldo yang terbarui otomatis.',
      'en': 'Daily records, monthly reports, and balances that update automatically.',
      'ms': 'Catatan harian, laporan bulanan, dan baki yang dikemas kini secara automatik.',
      'es': 'Registros diarios, informes mensuales y saldos que se actualizan automaticamente.',
      'fr': 'Enregistrements quotidiens, rapports mensuels et soldes mis a jour automatiquement.',
      'de': 'Taegliche Eintraege, Monatsberichte und automatisch aktualisierte Salden.',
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
    'nav_home': {'id': 'Beranda', 'en': 'Home', 'ms': 'Laman', 'es': 'Inicio', 'fr': 'Accueil', 'de': 'Start', 'ar': 'الرئيسية', 'hi': 'होम', 'ja': 'ホーム', 'ko': '홈', 'zh': '首页', 'th': 'หน้าแรก'},
    'nav_transactions': {'id': 'Transaksi', 'en': 'Transactions', 'ms': 'Transaksi', 'es': 'Transacciones', 'fr': 'Transactions', 'de': 'Transaktionen', 'ar': 'المعاملات', 'hi': 'लेनदेन', 'ja': '取引', 'ko': '거래', 'zh': '交易', 'th': 'ธุรกรรม'},
    'nav_journal': {'id': 'Jurnal', 'en': 'Journal', 'ms': 'Jurnal', 'es': 'Diario', 'fr': 'Journal', 'de': 'Journal', 'ar': 'السجل', 'hi': 'जर्नल', 'ja': '記録', 'ko': '저널', 'zh': '日志', 'th': 'สมุดบันทึก'},
    'nav_statistics': {'id': 'Statistik', 'en': 'Statistics', 'ms': 'Statistik', 'es': 'Estadisticas', 'fr': 'Statistiques', 'de': 'Statistik', 'ar': 'الإحصاءات', 'hi': 'आंकड़े', 'ja': '統計', 'ko': '통계', 'zh': '统计', 'th': 'สถิติ'},
    'nav_profile': {'id': 'Profil', 'en': 'Profile', 'ms': 'Profil', 'es': 'Perfil', 'fr': 'Profil', 'de': 'Profil', 'ar': 'الملف', 'hi': 'प्रोफ़ाइल', 'ja': 'プロフィール', 'ko': '프로필', 'zh': '个人资料', 'th': 'โปรไฟล์'},
    'dashboard_title': {'id': 'Ringkasan Keuangan', 'en': 'Financial Overview', 'ms': 'Ringkasan Kewangan', 'es': 'Resumen financiero', 'fr': 'Apercu financier', 'de': 'Finanzueberblick', 'ar': 'نظرة مالية عامة', 'hi': 'वित्तीय सारांश', 'ja': '財務概要', 'ko': '재무 개요', 'zh': '财务概览', 'th': 'ภาพรวมการเงิน'},
    'dashboard_recent': {'id': 'Transaksi terbaru', 'en': 'Recent transactions', 'ms': 'Transaksi terkini', 'es': 'Transacciones recientes', 'fr': 'Transactions recentes', 'de': 'Letzte Transaktionen', 'ar': 'احدث المعاملات', 'hi': 'हाल की लेनदेन', 'ja': '最近の取引', 'ko': '최근 거래', 'zh': '最近交易', 'th': 'ธุรกรรมล่าสุด'},
    'dashboard_open_journal': {'id': 'Buka jurnal', 'en': 'Open journal', 'ms': 'Buka jurnal', 'es': 'Abrir diario', 'fr': 'Ouvrir le journal', 'de': 'Journal oeffnen', 'ar': 'فتح السجل', 'hi': 'जर्नल खोलें', 'ja': '記録を開く', 'ko': '저널 열기', 'zh': '打开日志', 'th': 'เปิดสมุดบันทึก'},
    'entry_title': {'id': 'Tambah Transaksi', 'en': 'Add Transaction', 'ms': 'Tambah Transaksi', 'es': 'Agregar transaccion', 'fr': 'Ajouter une transaction', 'de': 'Transaktion hinzufuegen', 'ar': 'إضافة معاملة', 'hi': 'लेनदेन जोड़ें', 'ja': '取引を追加', 'ko': '거래 추가', 'zh': '添加交易', 'th': 'เพิ่มธุรกรรม'},
    'entry_subtitle': {'id': 'Form transaksi harian', 'en': 'Daily transaction form', 'ms': 'Borang transaksi harian', 'es': 'Formulario diario', 'fr': 'Formulaire quotidien', 'de': 'Taegliches Formular', 'ar': 'نموذج المعاملة اليومية', 'hi': 'दैनिक लेनदेन फॉर्म', 'ja': '日次取引フォーム', 'ko': '일일 거래 양식', 'zh': '每日交易表单', 'th': 'แบบฟอร์มธุรกรรมรายวัน'},
    'journal_title': {'id': 'Jurnal Transaksi', 'en': 'Transaction Journal', 'ms': 'Jurnal Transaksi', 'es': 'Diario de transacciones', 'fr': 'Journal des transactions', 'de': 'Transaktionsjournal', 'ar': 'سجل المعاملات', 'hi': 'लेनदेन जर्नल', 'ja': '取引ジャーナル', 'ko': '거래 저널', 'zh': '交易日志', 'th': 'บันทึกธุรกรรม'},
    'journal_subtitle': {'id': 'Riwayat keuangan harian', 'en': 'Daily finance history', 'ms': 'Sejarah kewangan harian', 'es': 'Historial financiero diario', 'fr': 'Historique financier quotidien', 'de': 'Taegliche Finanzhistorie', 'ar': 'السجل المالي اليومي', 'hi': 'दैनिक वित्तीय इतिहास', 'ja': '日々の家計履歴', 'ko': '일일 재무 기록', 'zh': '每日财务记录', 'th': 'ประวัติการเงินรายวัน'},
    'statistics_title': {'id': 'Statistik Keuangan', 'en': 'Financial Statistics', 'ms': 'Statistik Kewangan', 'es': 'Estadisticas financieras', 'fr': 'Statistiques financieres', 'de': 'Finanzstatistik', 'ar': 'إحصاءات مالية', 'hi': 'वित्तीय आंकड़े', 'ja': '財務統計', 'ko': '재무 통계', 'zh': '财务统计', 'th': 'สถิติการเงิน'},
    'statistics_subtitle': {'id': 'Ringkasan keuangan pribadi', 'en': 'Personal finance summary', 'ms': 'Ringkasan kewangan peribadi', 'es': 'Resumen financiero personal', 'fr': 'Resume financier personnel', 'de': 'Persoenliche Finanzuebersicht', 'ar': 'ملخص مالي شخصي', 'hi': 'व्यक्तिगत वित्तीय सारांश', 'ja': '個人財務サマリー', 'ko': '개인 재무 요약', 'zh': '个人财务摘要', 'th': 'สรุปการเงินส่วนบุคคล'},
    'profile_title': {'id': 'Profil & Akun', 'en': 'Profile & Account', 'ms': 'Profil & Akaun', 'es': 'Perfil y cuenta', 'fr': 'Profil et compte', 'de': 'Profil und Konto', 'ar': 'الملف والحساب', 'hi': 'प्रोफ़ाइल और खाता', 'ja': 'プロフィールとアカウント', 'ko': '프로필 및 계정', 'zh': '资料与账户', 'th': 'โปรไฟล์และบัญชี'},
    'profile_subtitle': {'id': 'Data akun dan preferensi', 'en': 'Account data and preferences', 'ms': 'Data akaun dan pilihan', 'es': 'Datos y preferencias', 'fr': 'Donnees et preferences', 'de': 'Kontodaten und Einstellungen', 'ar': 'بيانات الحساب والتفضيلات', 'hi': 'खाता जानकारी और प्राथमिकताएं', 'ja': 'アカウント情報と設定', 'ko': '계정 정보와 설정', 'zh': '账户信息与偏好', 'th': 'ข้อมูลบัญชีและการตั้งค่า'},
    'settings_title': {'id': 'Pengaturan aplikasi', 'en': 'App settings', 'ms': 'Tetapan aplikasi', 'es': 'Configuracion de la app', 'fr': 'Parametres de l application', 'de': 'App-Einstellungen', 'ar': 'إعدادات التطبيق', 'hi': 'ऐप सेटिंग्स', 'ja': 'アプリ設定', 'ko': '앱 설정', 'zh': '应用设置', 'th': 'การตั้งค่าแอป'},
    'cat_food': {'id': 'Makan & Minum', 'en': 'Food & Drink', 'ms': 'Makan & Minum', 'es': 'Comida y bebida', 'fr': 'Nourriture et boisson', 'de': 'Essen und Trinken', 'ar': 'طعام وشراب', 'hi': 'खाना और पेय', 'ja': '食事と飲み物', 'ko': '식음료', 'zh': '餐饮', 'th': 'อาหารและเครื่องดื่ม'},
    'cat_transport': {'id': 'Transportasi', 'en': 'Transportation', 'ms': 'Pengangkutan', 'es': 'Transporte', 'fr': 'Transport', 'de': 'Transport', 'ar': 'النقل', 'hi': 'परिवहन', 'ja': '交通', 'ko': '교통', 'zh': '交通', 'th': 'การเดินทาง'},
    'cat_groceries': {'id': 'Belanja Rumah', 'en': 'Home Groceries', 'ms': 'Barangan Rumah', 'es': 'Compras del hogar', 'fr': 'Courses maison', 'de': 'Haushaltseinkauf', 'ar': 'مشتريات المنزل', 'hi': 'घर का सामान', 'ja': '日用品', 'ko': '생활용품', 'zh': '家庭杂货', 'th': 'ของใช้ในบ้าน'},
    'cat_lifestyle': {'id': 'Gaya Hidup', 'en': 'Lifestyle', 'ms': 'Gaya Hidup', 'es': 'Estilo de vida', 'fr': 'Style de vie', 'de': 'Lifestyle', 'ar': 'نمط الحياة', 'hi': 'लाइफस्टाइल', 'ja': 'ライフスタイル', 'ko': '라이프스타일', 'zh': '生活方式', 'th': 'ไลฟ์สไตล์'},
    'cat_bills': {'id': 'Tagihan', 'en': 'Bills', 'ms': 'Bil', 'es': 'Facturas', 'fr': 'Factures', 'de': 'Rechnungen', 'ar': 'فواتير', 'hi': 'बिल', 'ja': '請求書', 'ko': '청구서', 'zh': '账单', 'th': 'บิล'},
    'cat_shopping': {'id': 'Belanja', 'en': 'Shopping', 'ms': 'Membeli-belah', 'es': 'Compras', 'fr': 'Achats', 'de': 'Einkaufen', 'ar': 'تسوق', 'hi': 'खरीदारी', 'ja': '買い物', 'ko': '쇼핑', 'zh': '购物', 'th': 'ช้อปปิ้ง'},
    'cat_health': {'id': 'Kesehatan', 'en': 'Health', 'ms': 'Kesihatan', 'es': 'Salud', 'fr': 'Sante', 'de': 'Gesundheit', 'ar': 'الصحة', 'hi': 'स्वास्थ्य', 'ja': '健康', 'ko': '건강', 'zh': '健康', 'th': 'สุขภาพ'},
    'cat_education': {'id': 'Pendidikan', 'en': 'Education', 'ms': 'Pendidikan', 'es': 'Educacion', 'fr': 'Education', 'de': 'Bildung', 'ar': 'التعليم', 'hi': 'शिक्षा', 'ja': '教育', 'ko': '교육', 'zh': '教育', 'th': 'การศึกษา'},
    'cat_entertainment': {'id': 'Hiburan', 'en': 'Entertainment', 'ms': 'Hiburan', 'es': 'Entretenimiento', 'fr': 'Divertissement', 'de': 'Unterhaltung', 'ar': 'ترفيه', 'hi': 'मनोरंजन', 'ja': '娯楽', 'ko': '엔터테인먼트', 'zh': '娱乐', 'th': 'ความบันเทิง'},
    'cat_salary': {'id': 'Gaji', 'en': 'Salary', 'ms': 'Gaji', 'es': 'Salario', 'fr': 'Salaire', 'de': 'Gehalt', 'ar': 'راتب', 'hi': 'वेतन', 'ja': '給与', 'ko': '급여', 'zh': '工资', 'th': 'เงินเดือน'},
    'cat_freelance': {'id': 'Freelance', 'en': 'Freelance', 'ms': 'Kerja Bebas', 'es': 'Trabajo independiente', 'fr': 'Freelance', 'de': 'Freelance', 'ar': 'عمل حر', 'hi': 'फ्रीलांस', 'ja': 'フリーランス', 'ko': '프리랜스', 'zh': '自由职业', 'th': 'ฟรีแลนซ์'},
    'cat_bonus': {'id': 'Bonus', 'en': 'Bonus', 'ms': 'Bonus', 'es': 'Bono', 'fr': 'Bonus', 'de': 'Bonus', 'ar': 'مكافأة', 'hi': 'बोनस', 'ja': 'ボーナス', 'ko': '보너스', 'zh': '奖金', 'th': 'โบนัส'},
    'cat_investment': {'id': 'Investasi', 'en': 'Investment', 'ms': 'Pelaburan', 'es': 'Inversion', 'fr': 'Investissement', 'de': 'Investition', 'ar': 'استثمار', 'hi': 'निवेश', 'ja': '投資', 'ko': '투자', 'zh': '投资', 'th': 'การลงทุน'},
    'cat_gift': {'id': 'Hadiah', 'en': 'Gift', 'ms': 'Hadiah', 'es': 'Regalo', 'fr': 'Cadeau', 'de': 'Geschenk', 'ar': 'هدية', 'hi': 'उपहार', 'ja': '贈り物', 'ko': '선물', 'zh': '礼物', 'th': 'ของขวัญ'},
    'cat_opening_balance': {'id': 'Saldo Awal', 'en': 'Opening Balance', 'ms': 'Baki Permulaan', 'es': 'Saldo inicial', 'fr': 'Solde initial', 'de': 'Anfangssaldo', 'ar': 'الرصيد الافتتاحي', 'hi': 'प्रारंभिक शेष', 'ja': '初期残高', 'ko': '시작 잔액', 'zh': '初始余额', 'th': 'ยอดเงินเริ่มต้น'},
    'account_main': {'id': 'Akun Utama', 'en': 'Main Account', 'ms': 'Akaun Utama', 'es': 'Cuenta principal', 'fr': 'Compte principal', 'de': 'Hauptkonto', 'ar': 'الحساب الرئيسي', 'hi': 'मुख्य खाता', 'ja': 'メイン口座', 'ko': '메인 계정', 'zh': '主账户', 'th': 'บัญชีหลัก'},
    'account_income_wallet': {'id': 'Dompet Pemasukan', 'en': 'Income Wallet', 'ms': 'Dompet Pendapatan', 'es': 'Billetera de ingresos', 'fr': 'Portefeuille de revenus', 'de': 'Einnahmen-Wallet', 'ar': 'محفظة الدخل', 'hi': 'आय वॉलेट', 'ja': '収入ウォレット', 'ko': '수입 지갑', 'zh': '收入钱包', 'th': 'กระเป๋ารายรับ'},
    'account_payroll': {'id': 'Akun Payroll', 'en': 'Payroll Account', 'ms': 'Akaun Gaji', 'es': 'Cuenta de nomina', 'fr': 'Compte salaire', 'de': 'Gehaltskonto', 'ar': 'حساب الرواتب', 'hi': 'वेतन खाता', 'ja': '給与口座', 'ko': '급여 계정', 'zh': '工资账户', 'th': 'บัญชีเงินเดือน'},
    'filter_all': {'id': 'Semua', 'en': 'All', 'ms': 'Semua', 'es': 'Todo', 'fr': 'Tout', 'de': 'Alle', 'ar': 'الكل', 'hi': 'सभी', 'ja': 'すべて', 'ko': '전체', 'zh': '全部', 'th': 'ทั้งหมด'},
    'filter_income': {'id': 'Pemasukan', 'en': 'Income', 'ms': 'Pendapatan', 'es': 'Ingresos', 'fr': 'Revenus', 'de': 'Einnahmen', 'ar': 'الدخل', 'hi': 'आय', 'ja': '収入', 'ko': '수입', 'zh': '收入', 'th': 'รายรับ'},
    'filter_expense': {'id': 'Pengeluaran', 'en': 'Expense', 'ms': 'Perbelanjaan', 'es': 'Gastos', 'fr': 'Depenses', 'de': 'Ausgaben', 'ar': 'المصروف', 'hi': 'खर्च', 'ja': '支出', 'ko': '지출', 'zh': '支出', 'th': 'รายจ่าย'},
    'period_weekly': {'id': 'Mingguan', 'en': 'Weekly', 'ms': 'Mingguan', 'es': 'Semanal', 'fr': 'Hebdomadaire', 'de': 'Woechentlich', 'ar': 'اسبوعي', 'hi': 'साप्ताहिक', 'ja': '週間', 'ko': '주간', 'zh': '每周', 'th': 'รายสัปดาห์'},
    'period_monthly': {'id': 'Bulanan', 'en': 'Monthly', 'ms': 'Bulanan', 'es': 'Mensual', 'fr': 'Mensuel', 'de': 'Monatlich', 'ar': 'شهري', 'hi': 'मासिक', 'ja': '月間', 'ko': '월간', 'zh': '每月', 'th': 'รายเดือน'},
    'period_yearly': {'id': 'Tahunan', 'en': 'Yearly', 'ms': 'Tahunan', 'es': 'Anual', 'fr': 'Annuel', 'de': 'Jaehrlich', 'ar': 'سنوي', 'hi': 'वार्षिक', 'ja': '年間', 'ko': '연간', 'zh': '每年', 'th': 'รายปี'},
    'role_private_employee': {'id': 'Karyawan Swasta', 'en': 'Private Employee', 'ms': 'Pekerja Swasta', 'es': 'Empleado privado', 'fr': 'Employe prive', 'de': 'Privatangestellter', 'ar': 'موظف قطاع خاص', 'hi': 'निजी कर्मचारी', 'ja': '民間社員', 'ko': '민간 직원', 'zh': '私营员工', 'th': 'พนักงานเอกชน'},
    'joined_since': {'id': 'Bergabung sejak Januari 2026', 'en': 'Joined since January 2026', 'ms': 'Menyertai sejak Januari 2026', 'es': 'Se unio en enero de 2026', 'fr': 'Inscrit depuis janvier 2026', 'de': 'Seit Januar 2026 dabei', 'ar': 'منضم منذ يناير 2026', 'hi': 'जनवरी 2026 से जुड़े', 'ja': '2026年1月から利用中', 'ko': '2026년 1월부터 이용', 'zh': '自2026年1月加入', 'th': 'เข้าร่วมตั้งแต่มกราคม 2026'},
  };
}
