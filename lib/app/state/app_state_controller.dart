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
      hasSelectedLanguage: false,
      hasCompletedInitialSetup: false,
      isLoggedIn: false,
      currentIndex: 0,
      selectedHistoryFilter: 'all',
      periodFilter: 'monthly',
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
      transactions: const [],
    );
  }

  void completeOnboarding() {
    state = state.copyWith(hasCompletedOnboarding: true);
  }

  void selectLanguage(String languageCode) {
    state = state.copyWith(
      hasSelectedLanguage: true,
      settings: state.settings.copyWith(language: languageCode),
    );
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
      selectedHistoryFilter: 'all',
    );
  }

  void setInitialBalance(int amount) {
    final openingEntry = TransactionEntry(
      id: 'tx-opening-${DateTime.now().microsecondsSinceEpoch}',
      title: 'Saldo awal akun',
      category: 'opening_balance',
      amount: amount,
      isIncome: true,
      date: DateTime.now(),
      note: 'Saldo awal yang ditetapkan saat pertama kali memakai aplikasi',
      icon: iconForCategory('opening_balance'),
      accountLabel: 'main_account',
    );

    state = state.copyWith(
      hasCompletedInitialSetup: true,
      currentIndex: 0,
      transactions: [openingEntry],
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
    bool? transactionReminderEnabled,
    bool? budgetAlertEnabled,
    String? currency,
    String? language,
    String? reportFrequency,
  }) {
    state = state.copyWith(
      settings: state.settings.copyWith(
        biometricEnabled: biometricEnabled,
        smartSuggestionsEnabled: smartSuggestionsEnabled,
        darkModeEnabled: darkModeEnabled,
        transactionReminderEnabled: transactionReminderEnabled,
        budgetAlertEnabled: budgetAlertEnabled,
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
      selectedHistoryFilter: 'all',
    );
  }

  void updateTransaction(TransactionEntry updatedEntry) {
    state = state.copyWith(
      transactions: state.transactions
          .map((entry) => entry.id == updatedEntry.id ? updatedEntry : entry)
          .toList(),
    );
  }

  void deleteTransaction(String transactionId) {
    state = state.copyWith(
      transactions: state.transactions
          .where((entry) => entry.id != transactionId)
          .toList(),
    );
  }
}
