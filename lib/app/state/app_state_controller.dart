import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state.dart';
import 'package:apk_money_tracker_insan/core/models/app_settings.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/models/user_profile.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';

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
      selectedHistoryFilter: 'Semua',
      periodFilter: 'Bulanan',
      selectedAuthMode: 'Google',
      user: const UserProfile(
        fullName: 'Insan Rahman',
        email: 'insan.rahman@gmail.com',
        role: 'Karyawan Swasta',
        phoneNumber: '+62 812-3344-5566',
        city: 'Jakarta Selatan',
        joinedLabel: 'Bergabung sejak Januari 2026',
        membershipLabel: 'Akun Premium Trial',
      ),
      settings: const AppSettings(),
      transactions: [
        TransactionEntry(
          id: 'tx-1',
          title: 'Gaji Bulanan',
          category: 'Gaji',
          amount: 7200000,
          isIncome: true,
          date: DateTime(2026, 4, 25),
          note: 'Gaji bulan April masuk ke rekening utama',
          icon: iconForCategory('Gaji'),
          accountLabel: 'BCA Payroll',
        ),
        TransactionEntry(
          id: 'tx-2',
          title: 'Kopi Pagi',
          category: 'Makan & Minum',
          amount: 38000,
          isIncome: false,
          date: DateTime(2026, 4, 25),
          note: 'Kopi dan roti sebelum berangkat kerja',
          icon: iconForCategory('Makan & Minum'),
          accountLabel: 'BCA Payroll',
        ),
        TransactionEntry(
          id: 'tx-3',
          title: 'Belanja Mingguan',
          category: 'Belanja Rumah',
          amount: 265000,
          isIncome: false,
          date: DateTime(2026, 4, 24),
          note: 'Belanja kebutuhan rumah dan stok dapur',
          icon: iconForCategory('Belanja Rumah'),
          accountLabel: 'BCA Payroll',
        ),
        TransactionEntry(
          id: 'tx-4',
          title: 'Project Landing Page',
          category: 'Freelance',
          amount: 1450000,
          isIncome: true,
          date: DateTime(2026, 4, 23),
          note: 'Pelunasan revisi landing page klien UMKM',
          icon: iconForCategory('Freelance'),
          accountLabel: 'Jago Pocket Freelance',
        ),
        TransactionEntry(
          id: 'tx-5',
          title: 'Top Up Kartu MRT',
          category: 'Transportasi',
          amount: 120000,
          isIncome: false,
          date: DateTime(2026, 4, 22),
          note: 'Top up kartu transport untuk kebutuhan seminggu',
          icon: iconForCategory('Transportasi'),
          accountLabel: 'BCA Payroll',
        ),
      ],
    );
  }

  void completeOnboarding() {
    state = state.copyWith(hasCompletedOnboarding: true);
  }

  void setAuthMode(String mode) {
    state = state.copyWith(selectedAuthMode: mode);
  }

  void login({required String email, String? fullName}) {
    state = state.copyWith(
      isLoggedIn: true,
      currentIndex: 0,
      user: state.user.copyWith(
        email: email,
        fullName: fullName ?? state.user.fullName,
      ),
    );
  }

  void register({required String fullName, required String email}) {
    state = state.copyWith(
      isLoggedIn: true,
      currentIndex: 0,
      user: state.user.copyWith(fullName: fullName, email: email),
    );
  }

  void logout() {
    state = state.copyWith(
      isLoggedIn: false,
      currentIndex: 0,
      selectedHistoryFilter: 'Semua',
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

  void updateUser({
    required String fullName,
    required String role,
    required String phoneNumber,
    required String city,
  }) {
    state = state.copyWith(
      user: state.user.copyWith(
        fullName: fullName,
        role: role,
        phoneNumber: phoneNumber,
        city: city,
      ),
    );
  }

  void updateSettings({
    bool? biometricEnabled,
    bool? smartSuggestionsEnabled,
    bool? darkModeEnabled,
    String? currency,
    String? language,
    String? reportFrequency,
  }) {
    state = state.copyWith(
      settings: state.settings.copyWith(
        biometricEnabled: biometricEnabled,
        smartSuggestionsEnabled: smartSuggestionsEnabled,
        darkModeEnabled: darkModeEnabled,
        currency: currency,
        language: language,
        reportFrequency: reportFrequency,
      ),
    );
  }

  void addTransaction(TransactionEntry entry) {
    state = state.copyWith(
      transactions: [entry, ...state.transactions],
      currentIndex: 2,
      selectedHistoryFilter: 'Semua',
    );
  }
}
