import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/core/utils/app_colors.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Rani Putri');
    _emailController = TextEditingController(text: 'rani.putri@gmail.com');
    _phoneController = TextEditingController(text: '+62 811-8899-0011');
    _passwordController = TextEditingController(text: 'Rani2026!');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Scaffold(
      body: Container(
        decoration: pageDecoration(context),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              ),
              const HeroPanel(compact: true),
              const SizedBox(height: 20),
              AuthSectionLabel(
                strings.isEnglish ? 'Account Registration' : 'Pendaftaran Akun',
              ),
              const SizedBox(height: 10),
              Text(
                strings.isEnglish ? 'Create a new account' : 'Buat akun baru',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 10),
              Text(
                strings.isEnglish
                    ? 'Register your main account so transactions, statistics, and financial reports are ready from day one.'
                    : 'Daftarkan akun utama supaya transaksi, statistik, dan laporan keuangan langsung siap dipakai dari hari pertama.',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 20),
              AuthSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthSectionLabel(
                      strings.isEnglish
                          ? 'Primary Identity'
                          : 'Identitas Utama',
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: strings.isEnglish ? 'Full name' : 'Nama lengkap',
                      controller: _nameController,
                      icon: Icons.person_rounded,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: strings.isEnglish ? 'Active email' : 'Email aktif',
                      controller: _emailController,
                      icon: Icons.alternate_email_rounded,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: strings.isEnglish ? 'Phone number' : 'Nomor HP',
                      controller: _phoneController,
                      icon: Icons.phone_iphone_rounded,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Password',
                      controller: _passwordController,
                      icon: Icons.lock_rounded,
                      obscureText: true,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: panelAltColor(context),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.mint,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.verified_user_rounded,
                              color: AppColors.deepTeal,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              strings.isEnglish
                                  ? 'After registering, you will continue directly to the opening balance setup so your reports start from correct data.'
                                  : 'Setelah daftar, kamu langsung lanjut ke pengaturan saldo awal supaya laporan keuangan mulai dari data yang benar.',
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(height: 1.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: () {
                        ref
                            .read(appStateProvider.notifier)
                            .register(
                              fullName: _nameController.text.trim(),
                              email: _emailController.text.trim(),
                            );
                        Navigator.of(context).pop();
                      },
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(58),
                      ),
                      child: Text(
                        strings.isEnglish
                            ? 'Register and set opening balance'
                            : 'Daftar dan atur saldo awal',
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(54),
                      ),
                      child: Text(
                        strings.isEnglish
                            ? 'Back to sign in'
                            : 'Kembali ke login',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
