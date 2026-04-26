class AppSettings {
  const AppSettings({
    this.biometricEnabled = true,
    this.smartSuggestionsEnabled = true,
    this.darkModeEnabled = false,
    this.currency = 'IDR',
    this.language = 'Bahasa Indonesia',
    this.reportFrequency = 'Bulanan',
  });

  final bool biometricEnabled;
  final bool smartSuggestionsEnabled;
  final bool darkModeEnabled;
  final String currency;
  final String language;
  final String reportFrequency;

  AppSettings copyWith({
    bool? biometricEnabled,
    bool? smartSuggestionsEnabled,
    bool? darkModeEnabled,
    String? currency,
    String? language,
    String? reportFrequency,
  }) {
    return AppSettings(
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      smartSuggestionsEnabled:
          smartSuggestionsEnabled ?? this.smartSuggestionsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
      currency: currency ?? this.currency,
      language: language ?? this.language,
      reportFrequency: reportFrequency ?? this.reportFrequency,
    );
  }
}
