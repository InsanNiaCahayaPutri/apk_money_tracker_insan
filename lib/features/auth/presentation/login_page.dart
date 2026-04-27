import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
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
                const AuthSectionLabel('Akses Akun'),
                const SizedBox(height: 10),
                Text('Masuk ke akun kamu', style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(
                  'Lanjutkan ke dashboard, jurnal, dan statistik keuangan dengan metode masuk yang paling nyaman buat kamu.',
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 20),
                AuthSurface(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AuthSectionLabel('Metode Cepat'),
                      const SizedBox(height: 14),
                      AuthOptionButton(
                        label: 'Lanjutkan dengan Google',
                        subtitle:
                            'Masuk instan dengan akun utama yang paling sering dipakai.',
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
                        label: 'Masuk dengan email',
                        subtitle:
                            'Cocok untuk login manual dengan alamat email aktif.',
                        icon: Icons.alternate_email_rounded,
                        highlight: authMode == 'Email',
                        onTap: () => ref
                            .read(appStateProvider.notifier)
                            .setAuthMode('Email'),
                      ),
                      const SizedBox(height: 12),
                      AuthOptionButton(
                        label: 'Masuk dengan nomor HP',
                        subtitle:
                            'Gunakan OTP atau PIN untuk akses cepat dari perangkat pribadi.',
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
                      const AuthSectionLabel('Masuk Manual'),
                      const SizedBox(height: 14),
                      AppTextField(
                        label: authMode == 'Phone'
                            ? 'Nomor HP atau ID OTP'
                            : 'Email',
                        controller: _emailController,
                        icon: authMode == 'Phone'
                            ? Icons.phone_android_rounded
                            : Icons.alternate_email_rounded,
                      ),
                      const SizedBox(height: 16),
                      AppTextField(
                        label: authMode == 'Phone'
                            ? 'Kode OTP / PIN'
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
                            const Expanded(
                              child: Text('Simpan sesi di perangkat ini'),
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
                              ? 'Verifikasi dan masuk'
                              : 'Masuk ke dashboard',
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
                      const AuthSectionLabel('Akun Baru'),
                      const SizedBox(height: 12),
                      Text(
                        'Belum punya akun? Daftarkan akun baru lalu lanjutkan ke pengaturan saldo awal.',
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
                        child: const Text('Buat akun baru'),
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
