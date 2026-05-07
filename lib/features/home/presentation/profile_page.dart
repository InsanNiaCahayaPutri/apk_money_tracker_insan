import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final strings = context.strings;
    final summary = buildSummary(appState.transactions);

    return AppCanvas(
      title: strings.profileTitle,
      subtitle: strings.profileSubtitle,
      profileName: appState.user.fullName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: const Color(0xFF004D40),
                      child: Text(
                        initialsFor(appState.user.fullName),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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
                          const SizedBox(height: 2),
                          Text(appState.user.phoneNumber),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                AuthSectionLabel(strings.profileAccountInformation),
                const SizedBox(height: 14),
                MetaLine(
                  icon: Icons.badge_rounded,
                  label: strings.translatedRole(appState.user.role),
                ),
                const SizedBox(height: 10),
                MetaLine(
                  icon: Icons.location_on_rounded,
                  label: appState.user.city,
                ),
                const SizedBox(height: 10),
                MetaLine(
                  icon: Icons.calendar_month_rounded,
                  label: strings.translatedJoinedLabel(
                    appState.user.joinedLabel,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: SummaryChip(
                        label: strings.profileCurrentBalance,
                        value: formatCurrency(summary.balance),
                        background: const Color(0xFFBEEBE7),
                        foreground: const Color(0xFF1B1C1A),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SummaryChip(
                        label: strings.profileTotalTransactions,
                        value: strings.transactionEntriesCount(
                          appState.transactions.length,
                        ),
                        background: const Color(0xFFFFDBD0),
                        foreground: const Color(0xFF1B1C1A),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SettingsTile(
            icon: Icons.edit_rounded,
            title: strings.profileUpdateTitle,
            subtitle: strings.profileUpdateSubtitle,
            onTap: () {
              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const EditProfileSheet(),
              );
            },
          ),
          const SizedBox(height: 12),
          SettingsTile(
            icon: Icons.settings_rounded,
            title: strings.profileSettingsTitle,
            subtitle: strings.profileSettingsSubtitle,
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const SettingsPage()));
            },
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.center,
            child: OutlinedButton.icon(
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(strings.profileSignOutTitle),
                    content: Text(strings.profileSignOutBody),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(strings.cancelLabel),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: Text(strings.signOutLabel),
                      ),
                    ],
                  ),
                );

                if (confirmed == true && context.mounted) {
                  ref.read(appStateProvider.notifier).logout();
                }
              },
              icon: const Icon(Icons.logout_rounded),
              label: Text(strings.signOutLabel),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
              ),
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
  late final TextEditingController _phoneController;
  late final TextEditingController _cityController;

  @override
  void initState() {
    super.initState();
    final user = ref.read(appStateProvider).user;
    _nameController = TextEditingController(text: user.fullName);
    _roleController = TextEditingController(text: user.role);
    _phoneController = TextEditingController(text: user.phoneNumber);
    _cityController = TextEditingController(text: user.city);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _roleController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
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
        children: [
          AppTextField(
            label: context.strings.fullNameLabel,
            controller: _nameController,
            icon: Icons.person_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: context.strings.roleLabel,
            controller: _roleController,
            icon: Icons.badge_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: context.strings.phoneLabel,
            controller: _phoneController,
            icon: Icons.phone_iphone_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: context.strings.cityLabel,
            controller: _cityController,
            icon: Icons.location_on_rounded,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              ref
                  .read(appStateProvider.notifier)
                  .updateUser(
                    fullName: _nameController.text.trim(),
                    role: _roleController.text.trim(),
                    phoneNumber: _phoneController.text.trim(),
                    city: _cityController.text.trim(),
                  );
              Navigator.of(context).pop();
            },
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
            ),
            child: Text(context.strings.saveProfileChangesLabel),
          ),
        ],
      ),
    );
  }
}

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appStateProvider).settings;
    final strings = context.strings;

    return Scaffold(
      appBar: AppBar(title: Text(strings.settingsTitle)),
      body: PageBackdrop(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            SectionPanel(
              padding: const EdgeInsets.all(18),
              child: Text(
                strings.settingsIntro,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
            ),
            const SizedBox(height: 16),
            AuthSectionLabel(strings.settingsSecurityTitle),
            const SizedBox(height: 10),
            SwitchListTile(
              value: settings.biometricEnabled,
              title: Text(strings.settingsBiometricTitle),
              subtitle: Text(strings.settingsBiometricSubtitle),
              onChanged: (value) => ref
                  .read(appStateProvider.notifier)
                  .updateSettings(biometricEnabled: value),
            ),
            SwitchListTile(
              value: settings.transactionReminderEnabled,
              title: Text(strings.settingsReminderTitle),
              subtitle: Text(strings.settingsReminderSubtitle),
              onChanged: (value) => ref
                  .read(appStateProvider.notifier)
                  .updateSettings(transactionReminderEnabled: value),
            ),
            SwitchListTile(
              value: settings.budgetAlertEnabled,
              title: Text(strings.settingsBudgetAlertTitle),
              subtitle: Text(strings.settingsBudgetAlertSubtitle),
              onChanged: (value) => ref
                  .read(appStateProvider.notifier)
                  .updateSettings(budgetAlertEnabled: value),
            ),
            SwitchListTile(
              value: settings.smartSuggestionsEnabled,
              title: Text(strings.settingsSuggestionTitle),
              subtitle: Text(strings.settingsSuggestionSubtitle),
              onChanged: (value) => ref
                  .read(appStateProvider.notifier)
                  .updateSettings(smartSuggestionsEnabled: value),
            ),
            SwitchListTile(
              value: settings.darkModeEnabled,
              title: Text(strings.settingsDarkModeTitle),
              subtitle: Text(strings.settingsDarkModeSubtitle),
              onChanged: (value) => ref
                  .read(appStateProvider.notifier)
                  .updateSettings(darkModeEnabled: value),
            ),
            const SizedBox(height: 14),
            SectionPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AuthSectionLabel(strings.settingsPreferencesTitle),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: settings.currency,
                    decoration: InputDecoration(
                      labelText: strings.settingsPrimaryCurrencyLabel,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'IDR',
                        child: Text('IDR - Rupiah'),
                      ),
                      DropdownMenuItem(
                        value: 'USD',
                        child: Text('USD - Dollar'),
                      ),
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
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: settings.language,
                    decoration: InputDecoration(
                      labelText: strings.settingsAppLanguageLabel,
                    ),
                    items: [
                      for (final code in const [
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
                      ])
                        DropdownMenuItem(
                          value: code,
                          child: Text(strings.languageName(code)),
                        ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(appStateProvider.notifier)
                            .updateSettings(language: value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: settings.reportFrequency,
                    decoration: InputDecoration(
                      labelText: strings.settingsReportFrequencyLabel,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: 'weekly',
                        child: Text(strings.periodLabel('weekly')),
                      ),
                      DropdownMenuItem(
                        value: 'monthly',
                        child: Text(strings.periodLabel('monthly')),
                      ),
                      DropdownMenuItem(
                        value: 'yearly',
                        child: Text(strings.periodLabel('yearly')),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(appStateProvider.notifier)
                            .updateSettings(reportFrequency: value);
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AuthSectionLabel(strings.settingsSupportTitle),
            const SizedBox(height: 10),
            SettingsTile(
              icon: Icons.help_center_rounded,
              title: strings.supportHelpCenterTitle,
              subtitle: strings.supportHelpCenterSubtitle,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SupportDetailPage(
                      title: strings.supportHelpCenterTitle,
                      body: strings.supportHelpCenterBody,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            SettingsTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: strings.supportContactTitle,
              subtitle: strings.supportContactSubtitle,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SupportDetailPage(
                      title: strings.supportContactTitle,
                      body: strings.supportContactBody,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            SettingsTile(
              icon: Icons.description_outlined,
              title: strings.supportGuideTitle,
              subtitle: strings.supportGuideSubtitle,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SupportDetailPage(
                      title: strings.supportGuideTitle,
                      body: strings.supportGuideBody,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            SectionPanel(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: panelAltColor(context),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.verified_rounded,
                      color: Color(0xFF004D40),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.appVersionLabel,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'SanMoney Tracker 1.0.1+2',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: panelAltColor(context),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      strings.latestBuildLabel,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: panelColor(context),
          borderRadius: BorderRadius.circular(26),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: panelAltColor(context),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: const Color(0xFF004D40)),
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

class SupportDetailPage extends StatelessWidget {
  const SupportDetailPage({required this.title, required this.body, super.key});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final bodySections = body
        .split('\n\n')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
    final supportCards = <({IconData icon, String title, String subtitle})>[
      (
        icon: Icons.help_center_rounded,
        title: context.strings.supportHelpCenterTitle,
        subtitle: context.strings.supportHelpCenterSubtitle,
      ),
      (
        icon: Icons.chat_bubble_outline_rounded,
        title: context.strings.supportContactTitle,
        subtitle: context.strings.supportContactSubtitle,
      ),
      (
        icon: Icons.description_outlined,
        title: context.strings.supportGuideTitle,
        subtitle: context.strings.supportGuideSubtitle,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: PageBackdrop(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
          children: [
            SectionPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: panelAltColor(context),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF004D40,
                            ).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.support_agent_rounded,
                            color: Color(0xFF004D40),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 4),
                              Text(context.strings.supportActionFeedback),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(body, style: Theme.of(context).textTheme.bodyLarge),
                  if (bodySections.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    ...List.generate(bodySections.length, (index) {
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == bodySections.length - 1 ? 0 : 12,
                        ),
                        child: _SupportInfoCard(
                          icon: Icons.check_circle_outline_rounded,
                          title: bodySections[index],
                        ),
                      );
                    }),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _SupportMiniStat(
                          icon: Icons.language_rounded,
                          label: context.strings.settingsAppLanguageLabel,
                          value: context.strings.languageName(
                            context.strings.languageCode,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: _SupportMiniStat(
                          icon: Icons.verified_rounded,
                          label: 'SanMoney Tracker',
                          value: '1.0.1+2',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(supportCards.length, (index) {
                    final item = supportCards[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == supportCards.length - 1 ? 0 : 12,
                      ),
                      child: _SupportActionTile(
                        icon: item.icon,
                        title: item.title,
                        subtitle: item.subtitle,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(item.subtitle)),
                          );
                        },
                      ),
                    );
                  }),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(context.strings.supportActionFeedback),
                        ),
                      );
                    },
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: Text(context.strings.supportActionLabel),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportInfoCard extends StatelessWidget {
  const _SupportInfoCard({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF004D40), size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(title)),
        ],
      ),
    );
  }
}

class _SupportMiniStat extends StatelessWidget {
  const _SupportMiniStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panelAltColor(context),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF004D40), size: 20),
          const SizedBox(height: 10),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.62),
            ),
          ),
          const SizedBox(height: 6),
          Text(value, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}

class _SupportActionTile extends StatelessWidget {
  const _SupportActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: panelAltColor(context),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFF004D40).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: const Color(0xFF004D40), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(subtitle),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}
