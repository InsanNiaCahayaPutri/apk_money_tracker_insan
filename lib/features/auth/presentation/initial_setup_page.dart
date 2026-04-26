import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:apk_money_tracker_insan/shared/widgets/app_primitives.dart';

class InitialSetupPage extends ConsumerStatefulWidget {
  const InitialSetupPage({super.key});

  @override
  ConsumerState<InitialSetupPage> createState() => _InitialSetupPageState();
}

class _InitialSetupPageState extends ConsumerState<InitialSetupPage> {
  late final TextEditingController _balanceController;

  @override
  void initState() {
    super.initState();
    _balanceController = TextEditingController();
  }

  @override
  void dispose() {
    _balanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: pageDecoration(context),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
            children: [
              const HeroPanel(compact: true),
              const SizedBox(height: 24),
              Text(
                'Atur saldo awal supaya catatan keuanganmu mulai dari angka yang benar.',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 12),
              Text(
                'Saldo awal ini akan disimpan sebagai transaksi pertama. Setelah itu dashboard, statistik, dan laporan keuangan akan menghitung semuanya secara otomatis.',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 24),
              AppTextField(
                label: 'Saldo awal rekening utama',
                controller: _balanceController,
                icon: Icons.account_balance_wallet_rounded,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  final amount = int.tryParse(_balanceController.text.trim());
                  if (amount == null || amount <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Masukkan saldo awal dengan angka yang valid.',
                        ),
                      ),
                    );
                    return;
                  }
                  ref.read(appStateProvider.notifier).setInitialBalance(amount);
                },
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(58),
                ),
                child: const Text('Simpan saldo awal dan lanjutkan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
