import 'package:apk_money_tracker_insan/core/models/app_settings.dart';
import 'package:apk_money_tracker_insan/core/models/transaction_entry.dart';
import 'package:apk_money_tracker_insan/core/models/user_profile.dart';

class AppState {
  const AppState({
    required this.hasCompletedOnboarding,
    required this.hasSelectedLanguage,
    required this.hasCompletedInitialSetup,
    required this.isLoggedIn,
    required this.currentIndex,
    required this.selectedHistoryFilter,
    required this.periodFilter,
    required this.user,
    required this.settings,
    required this.transactions,
    required this.selectedAuthMode,
  });

  final bool hasCompletedOnboarding;
  final bool hasSelectedLanguage;
  final bool hasCompletedInitialSetup;
  final bool isLoggedIn;
  final int currentIndex;
  final String selectedHistoryFilter;
  final String periodFilter;
  final UserProfile user;
  final AppSettings settings;
  final List<TransactionEntry> transactions;
  final String selectedAuthMode;

  AppState copyWith({
    bool? hasCompletedOnboarding,
    bool? hasSelectedLanguage,
    bool? hasCompletedInitialSetup,
    bool? isLoggedIn,
    int? currentIndex,
    String? selectedHistoryFilter,
    String? periodFilter,
    UserProfile? user,
    AppSettings? settings,
    List<TransactionEntry>? transactions,
    String? selectedAuthMode,
  }) {
    return AppState(
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      hasSelectedLanguage: hasSelectedLanguage ?? this.hasSelectedLanguage,
      hasCompletedInitialSetup:
          hasCompletedInitialSetup ?? this.hasCompletedInitialSetup,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedHistoryFilter:
          selectedHistoryFilter ?? this.selectedHistoryFilter,
      periodFilter: periodFilter ?? this.periodFilter,
      user: user ?? this.user,
      settings: settings ?? this.settings,
      transactions: transactions ?? this.transactions,
      selectedAuthMode: selectedAuthMode ?? this.selectedAuthMode,
    );
  }
}
