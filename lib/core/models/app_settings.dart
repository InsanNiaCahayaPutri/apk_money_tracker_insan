class AppSettings {
  const AppSettings({
    this.biometricEnabled = true,
    this.smartSuggestionsEnabled = true,
    this.darkModeEnabled = false,
    this.transactionReminderEnabled = true,
    this.budgetAlertEnabled = true,
    this.currency = 'IDR',
    this.language = 'id',
    this.reportFrequency = 'monthly',
  });

  final bool biometricEnabled;
  final bool smartSuggestionsEnabled;
  final bool darkModeEnabled;
  final bool transactionReminderEnabled;
  final bool budgetAlertEnabled;
  final String currency;
  final String language;
  final String reportFrequency;

  AppSettings copyWith({
    bool? biometricEnabled,
    bool? smartSuggestionsEnabled,
    bool? darkModeEnabled,
    bool? transactionReminderEnabled,
    bool? budgetAlertEnabled,
    String? currency,
    String? language,
    String? reportFrequency,
  }) {
    return AppSettings(
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      smartSuggestionsEnabled:
          smartSuggestionsEnabled ?? this.smartSuggestionsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      transactionReminderEnabled:
          transactionReminderEnabled ?? this.transactionReminderEnabled,
      budgetAlertEnabled: budgetAlertEnabled ?? this.budgetAlertEnabled,
      currency: currency ?? this.currency,
      language: language ?? this.language,
      reportFrequency: reportFrequency ?? this.reportFrequency,
    );
  }
}
