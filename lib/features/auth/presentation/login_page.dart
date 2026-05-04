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
                      : 'Masuk untuk lanjut ke catatan transaksi, statistik, dan pengaturan keuangan harian kamu.',
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 20),
                AuthSurface(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AuthSectionLabel(
                        strings.isEnglish ? 'Login details' : 'Detail login',
                      ),
                      const SizedBox(height: 14),
                      AppTextField(
                        label: 'Email',
                        controller: _emailController,
                        icon: Icons.alternate_email_rounded,
                      ),
                      const SizedBox(height: 16),
                      AppTextField(
                        label: 'Password',
                        controller: _passwordController,
                        icon: Icons.lock_rounded,
                        obscureText: true,
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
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
                                        ? 'Remember me'
                                        : 'Ingat saya',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    strings.isEnglish
                                        ? 'Password reset feature will be available soon.'
                                        : 'Fitur lupa password akan segera tersedia.',
                                  ),
                                ),
                              );
                            },
                            child: Text(
                              strings.isEnglish
                                  ? 'Forgot password?'
                                  : 'Lupa password?',
                            ),
                          ),
                        ],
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
                          strings.isEnglish ? 'Sign in' : 'Masuk',
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.1),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              strings.isEnglish ? 'or' : 'atau',
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.1),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.g_mobiledata_rounded, size: 28),
                        label: Text(
                          strings.isEnglish
                              ? 'Continue with Google'
                              : 'Lanjutkan dengan Google',
                        ),
                        onPressed: () {
                          ref.read(appStateProvider.notifier).setAuthMode(
                            'Google',
                          );
                          _emailController.text = 'insan.rahman@gmail.com';
                          _passwordController.text = 'Insan123!';
                          ref.read(appStateProvider.notifier).login(
                            email: _emailController.text.trim(),
                            fullName: 'Insan Rahman',
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(54),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            strings.isEnglish
                                ? 'Do not have an account?'
                                : 'Belum punya akun?',
                            style: theme.textTheme.bodyMedium,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const RegisterPage(),
                                ),
                              );
                            },
                            child: Text(
                              strings.isEnglish ? 'Register' : 'Daftar',
                            ),
                          ),
                        ],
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
