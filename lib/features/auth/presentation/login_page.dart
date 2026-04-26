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
    final authMode = ref.watch(appStateProvider).selectedAuthMode;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFDFBF7), Color(0xFFF4EFE7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeroPanel(compact: true),
                const SizedBox(height: 24),
                Text('Masuk ke akun kamu', style: theme.textTheme.displaySmall),
                const SizedBox(height: 10),
                Text(
                  'Pilih cara masuk yang paling nyaman. Semua opsi dibuat seperti alur aplikasi nyata agar mudah dipresentasikan dan dipahami.',
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 20),
                AuthOptionButton(
                  label: 'Lanjutkan dengan Google',
                  icon: Icons.mail_outline_rounded,
                  highlight: authMode == 'Google',
                  onTap: () {
                    ref.read(appStateProvider.notifier).setAuthMode('Google');
                    _emailController.text = 'insan.rahman@gmail.com';
                    _passwordController.text = 'Insan123!';
                    ref
                        .read(appStateProvider.notifier)
                        .login(
                          email: _emailController.text,
                          fullName: 'Insan Rahman',
                        );
                  },
                ),
                const SizedBox(height: 12),
                AuthOptionButton(
                  label: 'Masuk dengan email',
                  icon: Icons.alternate_email_rounded,
                  highlight: authMode == 'Email',
                  onTap: () =>
                      ref.read(appStateProvider.notifier).setAuthMode('Email'),
                ),
                const SizedBox(height: 12),
                AuthOptionButton(
                  label: 'Masuk dengan nomor HP',
                  icon: Icons.phone_iphone_rounded,
                  highlight: authMode == 'Phone',
                  onTap: () {
                    ref.read(appStateProvider.notifier).setAuthMode('Phone');
                    _emailController.text = '081233445566@otp.insan';
                    _passwordController.text = 'OTP-2026';
                  },
                ),
                const SizedBox(height: 20),
                AppTextField(
                  label: authMode == 'Phone' ? 'Nomor HP atau ID OTP' : 'Email',
                  controller: _emailController,
                  icon: authMode == 'Phone'
                      ? Icons.phone_android_rounded
                      : Icons.alternate_email_rounded,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: authMode == 'Phone' ? 'Kode OTP / PIN' : 'Password',
                  controller: _passwordController,
                  icon: Icons.lock_rounded,
                  obscureText: authMode != 'Phone',
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      onChanged: (value) {
                        setState(() {
                          _rememberMe = value ?? true;
                        });
                      },
                    ),
                    const Expanded(child: Text('Simpan sesi di perangkat ini')),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    ref
                        .read(appStateProvider.notifier)
                        .login(email: _emailController.text.trim());
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(58),
                  ),
                  child: const Text('Masuk ke dashboard'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const RegisterPage()),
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
        ),
      ),
    );
  }
}
