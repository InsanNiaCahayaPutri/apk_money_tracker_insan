import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/utils/formatters.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateProvider);
    final summary = buildSummary(appState.transactions);

    return AppCanvas(
      title: 'Profil & Akun',
      subtitle: 'Data akun dan preferensi',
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
                          Text(appState.user.phoneNumber),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const AuthSectionLabel('Informasi Akun'),
                const SizedBox(height: 14),
                MetaLine(icon: Icons.badge_rounded, label: appState.user.role),
                const SizedBox(height: 10),
                MetaLine(
                  icon: Icons.location_on_rounded,
                  label: appState.user.city,
                ),
                const SizedBox(height: 10),
                MetaLine(
                  icon: Icons.calendar_month_rounded,
                  label: appState.user.joinedLabel,
                ),
                const SizedBox(height: 10),
                MetaLine(
                  icon: Icons.workspace_premium_rounded,
                  label: appState.user.membershipLabel,
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: SummaryChip(
                        label: 'Saldo saat ini',
                        value: formatCurrency(summary.balance),
                        background: const Color(0xFFBEEBE7),
                        foreground: const Color(0xFF1B1C1A),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SummaryChip(
                        label: 'Total transaksi',
                        value: '${appState.transactions.length} catatan',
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
            title: 'Perbarui profil',
            subtitle: 'Nama, pekerjaan, nomor HP, dan domisili',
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
            title: 'Pengaturan aplikasi',
            subtitle: 'Mata uang, keamanan, bahasa, dan laporan berkala',
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const SettingsPage()));
            },
          ),
          const SizedBox(height: 12),
          SettingsTile(
            icon: Icons.logout_rounded,
            title: 'Keluar dari akun',
            subtitle: 'Kembali ke halaman masuk seperti aplikasi nyata',
            onTap: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Keluar dari akun?'),
                  content: const Text(
                    'Kamu akan kembali ke halaman login, tetapi data demo tetap tersedia untuk simulasi berikutnya.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Batal'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text('Keluar'),
                    ),
                  ],
                ),
              );

              if (confirmed == true && context.mounted) {
                ref.read(appStateProvider.notifier).logout();
              }
            },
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
            label: 'Nama lengkap',
            controller: _nameController,
            icon: Icons.person_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Pekerjaan',
            controller: _roleController,
            icon: Icons.badge_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Nomor HP',
            controller: _phoneController,
            icon: Icons.phone_iphone_rounded,
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Domisili',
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
            child: const Text('Simpan perubahan profil'),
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

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan aplikasi')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          SwitchListTile(
            value: settings.biometricEnabled,
            title: const Text('Kunci biometrik'),
            subtitle: const Text('Aktifkan sidik jari atau face unlock'),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(biometricEnabled: value),
          ),
          SwitchListTile(
            value: settings.smartSuggestionsEnabled,
            title: const Text('Saran pengeluaran pintar'),
            subtitle: const Text('Tampilkan insight pengeluaran otomatis'),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(smartSuggestionsEnabled: value),
          ),
          SwitchListTile(
            value: settings.darkModeEnabled,
            title: const Text('Mode gelap'),
            subtitle: const Text('Aktifkan tampilan gelap di seluruh aplikasi'),
            onChanged: (value) => ref
                .read(appStateProvider.notifier)
                .updateSettings(darkModeEnabled: value),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: settings.currency,
            decoration: const InputDecoration(labelText: 'Mata uang utama'),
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
            initialValue: settings.reportFrequency,
            decoration: const InputDecoration(labelText: 'Frekuensi laporan'),
            items: const [
              DropdownMenuItem(value: 'Mingguan', child: Text('Mingguan')),
              DropdownMenuItem(value: 'Bulanan', child: Text('Bulanan')),
              DropdownMenuItem(value: 'Tahunan', child: Text('Tahunan')),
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
