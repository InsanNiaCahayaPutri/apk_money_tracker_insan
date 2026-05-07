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
                AuthSectionLabel(
                  strings.isEnglish ? 'Account Information' : 'Informasi Akun',
                ),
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
                        label: strings.isEnglish
                            ? 'Current balance'
                            : 'Saldo saat ini',
                        value: formatCurrency(summary.balance),
                        background: const Color(0xFFBEEBE7),
                        foreground: const Color(0xFF1B1C1A),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SummaryChip(
                        label: strings.isEnglish
                            ? 'Total transactions'
                            : 'Total transaksi',
                        value: strings.isEnglish
                            ? '${appState.transactions.length} entries'
                            : '${appState.transactions.length} catatan',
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
            title: strings.isEnglish ? 'Update profile' : 'Perbarui profil',
            subtitle: strings.isEnglish
                ? 'Name, role, phone number, and city'
                : 'Nama, pekerjaan, nomor HP, dan domisili',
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
            title: strings.isEnglish ? 'App settings' : 'Pengaturan aplikasi',
            subtitle: strings.isEnglish
                ? 'Currency, security, language, and scheduled reports'
                : 'Mata uang, keamanan, bahasa, dan laporan berkala',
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
                    title: Text(
                      strings.isEnglish
                          ? 'Sign out of your account?'
                          : 'Keluar dari akun?',
                    ),
                    content: Text(
                      strings.isEnglish
                          ? 'You will be returned to the sign-in page and can log back in at any time.'
                          : 'Kamu akan kembali ke halaman login dan bisa masuk lagi kapan saja.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(strings.isEnglish ? 'Cancel' : 'Batal'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: Text(strings.isEnglish ? 'Sign out' : 'Keluar'),
                      ),
                    ],
                  ),
                );

                if (confirmed == true && context.mounted) {
                  ref.read(appStateProvider.notifier).logout();
                }
              },
              icon: const Icon(Icons.logout_rounded),
              label: Text(strings.isEnglish ? 'Logout' : 'Logout'),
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
            label: context.strings.isEnglish ? 'Full name' : 'Nama lengkap',
            controller: _nameController,
            icon: Icons.person_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: context.strings.isEnglish ? 'Role' : 'Pekerjaan',
            controller: _roleController,
            icon: Icons.badge_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: context.strings.isEnglish ? 'Phone number' : 'Nomor HP',
            controller: _phoneController,
            icon: Icons.phone_iphone_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: context.strings.isEnglish ? 'City' : 'Domisili',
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
            child: Text(
              context.strings.isEnglish
                  ? 'Save profile changes'
                  : 'Simpan perubahan profil',
            ),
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
      appBar: AppBar(
        title: Text(strings.settingsTitle),
      ),
      body: PageBackdrop(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            SectionPanel(
              padding: const EdgeInsets.all(18),
              child: Text(
                strings.isEnglish
                    ? 'Adjust the app to match how you manage your daily finances.'
                    : 'Sesuaikan aplikasi dengan cara kamu mengelola keuangan harian.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  height: 1.5,
                ),
              ),
            ),
          const SizedBox(height: 16),
          AuthSectionLabel(
            strings.isEnglish ? 'Security & Alerts' : 'Keamanan & Pengingat',
          ),
          const SizedBox(height: 10),
          SwitchListTile(
            value: settings.biometricEnabled,
            title: Text(
              strings.isEnglish ? 'Biometric lock' : 'Kunci biometrik',
            ),
            subtitle: Text(
              strings.isEnglish
                  ? 'Enable fingerprint or face unlock'
                  : 'Aktifkan sidik jari atau face unlock',
            ),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(biometricEnabled: value),
          ),
          SwitchListTile(
            value: settings.transactionReminderEnabled,
            title: Text(
              strings.isEnglish
                  ? 'Transaction reminders'
                  : 'Pengingat transaksi',
            ),
            subtitle: Text(
              strings.isEnglish
                  ? 'Keep daily recording habits active'
                  : 'Bantu menjaga kebiasaan catatan harian',
            ),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(transactionReminderEnabled: value),
          ),
          SwitchListTile(
            value: settings.budgetAlertEnabled,
            title: Text(
              strings.isEnglish ? 'Budget alerts' : 'Peringatan anggaran',
            ),
            subtitle: Text(
              strings.isEnglish
                  ? 'Show early warnings for spending pressure'
                  : 'Tampilkan peringatan awal saat pengeluaran meningkat',
            ),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(budgetAlertEnabled: value),
          ),
          SwitchListTile(
            value: settings.smartSuggestionsEnabled,
            title: Text(
              strings.isEnglish
                  ? 'Smart spending suggestions'
                  : 'Saran pengeluaran pintar',
            ),
            subtitle: Text(
              strings.isEnglish
                  ? 'Show automated spending insights'
                  : 'Tampilkan insight pengeluaran otomatis',
            ),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(smartSuggestionsEnabled: value),
          ),
          SwitchListTile(
            value: settings.darkModeEnabled,
            title: Text(strings.isEnglish ? 'Dark mode' : 'Mode gelap'),
            subtitle: Text(
              strings.isEnglish
                  ? 'Enable dark appearance across the app'
                  : 'Aktifkan tampilan gelap di seluruh aplikasi',
            ),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(darkModeEnabled: value),
          ),
          const SizedBox(height: 14),
          SectionPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthSectionLabel(
                  strings.isEnglish
                      ? 'Preferences & Reports'
                      : 'Preferensi & Laporan',
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: settings.currency,
                  decoration: InputDecoration(
                    labelText: strings.isEnglish
                        ? 'Primary currency'
                        : 'Mata uang utama',
                  ),
                  items: const [
                    DropdownMenuItem(value: 'IDR', child: Text('IDR - Rupiah')),
                    DropdownMenuItem(value: 'USD', child: Text('USD - Dollar')),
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
                    labelText: strings.isEnglish
                        ? 'App language'
                        : 'Bahasa aplikasi',
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'id',
                      child: Text(
                        strings.isEnglish ? 'Indonesian' : 'Bahasa Indonesia',
                      ),
                    ),
                    const DropdownMenuItem(value: 'en', child: Text('English')),
                    const DropdownMenuItem(value: 'ms', child: Text('Bahasa Melayu')),
                    const DropdownMenuItem(value: 'es', child: Text('Espanol')),
                    const DropdownMenuItem(value: 'fr', child: Text('Francais')),
                    const DropdownMenuItem(value: 'de', child: Text('Deutsch')),
                    const DropdownMenuItem(value: 'ar', child: Text('Arabic')),
                    const DropdownMenuItem(value: 'hi', child: Text('Hindi')),
                    const DropdownMenuItem(value: 'ja', child: Text('Japanese')),
                    const DropdownMenuItem(value: 'ko', child: Text('Korean')),
                    const DropdownMenuItem(value: 'zh', child: Text('Chinese')),
                    const DropdownMenuItem(value: 'th', child: Text('Thai')),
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
                    labelText: strings.isEnglish
                        ? 'Report frequency'
                        : 'Frekuensi laporan',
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
          AuthSectionLabel(
            strings.isEnglish ? 'Support' : 'Bantuan',
          ),
          const SizedBox(height: 10),
          SettingsTile(
            icon: Icons.help_center_rounded,
            title: strings.isEnglish ? 'Help center' : 'Pusat bantuan',
            subtitle: strings.isEnglish
                ? 'Tips for recording, reports, and account settings'
                : 'Tips pencatatan, laporan, dan pengaturan akun',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SupportDetailPage(
                    title: 'Help center',
                    body:
                        'This page can contain help articles for transactions, reports, and account settings.',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          SettingsTile(
            icon: Icons.chat_bubble_outline_rounded,
            title: strings.isEnglish ? 'Contact support' : 'Hubungi bantuan',
            subtitle: strings.isEnglish
                ? 'Reach support for account and report questions'
                : 'Hubungi bantuan untuk akun dan laporan',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SupportDetailPage(
                    title: 'Contact support',
                    body:
                        'Support contact actions can be connected here for email, WhatsApp, or in-app support.',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          SettingsTile(
            icon: Icons.description_outlined,
            title: strings.isEnglish ? 'App guide' : 'Panduan aplikasi',
            subtitle: strings.isEnglish
                ? 'See the main flow for transactions and reports'
                : 'Lihat alur utama transaksi dan laporan',
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SupportDetailPage(
                    title: 'App guide',
                    body:
                        'Use this page for a short walkthrough about transaction input, journal review, and financial reports.',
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
                        strings.isEnglish
                            ? 'App version'
                            : 'Versi aplikasi',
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
                    strings.isEnglish ? 'Latest build' : 'Build terbaru',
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
  const SupportDetailPage({
    required this.title,
    required this.body,
    super.key,
  });

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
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
                  Text(title, style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 12),
                  Text(body, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Feature touchpoint is active.'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: const Text('OK'),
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
