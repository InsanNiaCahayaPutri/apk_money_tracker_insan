import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/core/localization/app_strings.dart';
import 'package:apk_money_tracker_insan/features/auth/presentation/register_page.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _rememberMe = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: 'insan.rahman@gmail.com');
    _passwordController = TextEditingController(text: 'Insan123!');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appState = ref.watch(appStateProvider);
    final authMode = appState.selectedAuthMode;
    final strings = context.strings;

    return Scaffold(
      body: Container(
        decoration: pageDecoration(context),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeroPanel(compact: true),
                const SizedBox(height: 24),
                AuthSectionLabel(
                  strings.isEnglish ? 'Account Access' : 'Akses Akun',
                ),
                const SizedBox(height: 10),
                Text(
                  strings.isEnglish
                      ? 'Sign in to your account'
                      : 'Masuk ke akun kamu',
                  style: theme.textTheme.displaySmall,
                ),
                const SizedBox(height: 10),
                Text(
                  strings.isEnglish
                      ? 'Continue to your dashboard, journal, and financial statistics with the sign-in method that feels most comfortable.'
                      : 'Lanjutkan ke dashboard, jurnal, dan statistik keuangan dengan metode masuk yang paling nyaman buat kamu.',
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 20),
                AuthSurface(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AuthSectionLabel(
                        strings.isEnglish
                            ? 'Choose a sign-in option'
                            : 'Pilih cara masuk',
                      ),
                      const SizedBox(height: 14),
                      AuthOptionButton(
                        label: strings.isEnglish
                            ? 'Continue with Google'
                            : 'Lanjutkan dengan Google',
                        subtitle: strings.isEnglish
                            ? 'Use the Google account you rely on every day.'
                            : 'Gunakan akun Google yang biasa kamu pakai setiap hari.',
                        icon: Icons.mail_outline_rounded,
                        highlight: authMode == 'Google',
                        onTap: () {
                          ref
                              .read(appStateProvider.notifier)
                              .setAuthMode('Google');
                          _emailController.text = 'insan.rahman@gmail.com';
                          _passwordController.text = 'Insan123!';
                          ref
                              .read(appStateProvider.notifier)
                              .login(
                                email: _emailController.text.trim(),
                                fullName: 'Insan Rahman',
                              );
                        },
                      ),
                      const SizedBox(height: 12),
                      AuthOptionButton(
                        label: strings.isEnglish
                            ? 'Sign in with email'
                            : 'Masuk dengan email',
                        subtitle: strings.isEnglish
                            ? 'Sign in with an active email address.'
                            : 'Masuk dengan alamat email aktif.',
                        icon: Icons.alternate_email_rounded,
                        highlight: authMode == 'Email',
                        onTap: () => ref
                            .read(appStateProvider.notifier)
                            .setAuthMode('Email'),
                      ),
                      const SizedBox(height: 12),
                      AuthOptionButton(
                        label: strings.isEnglish
                            ? 'Sign in with phone number'
                            : 'Masuk dengan nomor HP',
                        subtitle: strings.isEnglish
                            ? 'Access your account with OTP or PIN from your phone.'
                            : 'Akses akun dengan OTP atau PIN dari nomor HP kamu.',
                        icon: Icons.phone_iphone_rounded,
                        highlight: authMode == 'Phone',
                        onTap: () {
                          ref
                              .read(appStateProvider.notifier)
                              .setAuthMode('Phone');
                          _emailController.text = '081233445566@otp.insan';
                          _passwordController.text = 'OTP-2026';
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                AuthSurface(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AuthSectionLabel(
                        strings.isEnglish
                            ? 'Email or phone details'
                            : 'Email atau nomor HP',
                      ),
                      const SizedBox(height: 14),
                      AppTextField(
                        label: authMode == 'Phone'
                            ? (strings.isEnglish
                                  ? 'Phone number or OTP ID'
                                  : 'Nomor HP atau ID OTP')
                            : 'Email',
                        controller: _emailController,
                        icon: authMode == 'Phone'
                            ? Icons.phone_android_rounded
                            : Icons.alternate_email_rounded,
                      ),
                      const SizedBox(height: 16),
                      AppTextField(
                        label: authMode == 'Phone'
                            ? (strings.isEnglish
                                  ? 'OTP code / PIN'
                                  : 'Kode OTP / PIN')
                            : 'Password',
                        controller: _passwordController,
                        icon: Icons.lock_rounded,
                        obscureText: authMode != 'Phone',
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: panelAltColor(context),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Checkbox(
                              value: _rememberMe,
                              onChanged: (value) {
                                setState(() {
                                  _rememberMe = value ?? true;
                                });
                              },
                            ),
                            Expanded(
                              child: Text(
                                strings.isEnglish
                                    ? 'Keep this session on this device'
                                    : 'Simpan sesi di perangkat ini',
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
                              .login(
                                email: _emailController.text.trim(),
                                fullName: appState.user.fullName,
                              );
                        },
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(58),
                        ),
                        child: Text(
                          authMode == 'Phone'
                              ? (strings.isEnglish
                                    ? 'Verify and sign in'
                                    : 'Verifikasi dan masuk')
                              : (strings.isEnglish
                                    ? 'Sign in to dashboard'
                                    : 'Masuk ke dashboard'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                AuthSurface(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AuthSectionLabel(
                        strings.isEnglish
                            ? 'Need a new account?'
                            : 'Belum punya akun?',
                      ),
                      const SizedBox(height: 12),
                      Text(
                        strings.isEnglish
                            ? 'Do not have an account yet? Register a new account and continue to the opening balance setup.'
                            : 'Belum punya akun? Daftarkan akun baru lalu lanjutkan ke pengaturan saldo awal.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const RegisterPage(),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(54),
                        ),
                        child: Text(
                          strings.isEnglish
                              ? 'Create new account'
                              : 'Buat akun baru',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
