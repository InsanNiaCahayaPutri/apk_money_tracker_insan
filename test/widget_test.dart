import 'package:apk_money_tracker_insan/app/app.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('supports onboarding login transaction and logout flow', (
    tester,
  ) async {
    Future<void> settleStep() async {
      await tester.pump(const Duration(milliseconds: 450));
    }

    Future<void> waitForFilledButton(String label) async {
      final end = DateTime.now().add(const Duration(seconds: 3));
      while (DateTime.now().isBefore(end)) {
        final buttonFinder = find.widgetWithText(FilledButton, label);
        if (buttonFinder.evaluate().isNotEmpty) {
          return;
        }
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.widgetWithText(FilledButton, label), findsOneWidget);
    }

    Future<void> tapFilledButton(String label) async {
      await waitForFilledButton(label);
      final buttonFinder = find.widgetWithText(FilledButton, label);
      expect(buttonFinder, findsOneWidget);
      await tester.ensureVisible(buttonFinder);
      await tester.tap(buttonFinder);
      await settleStep();
    }

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MoneyTrackerApp(),
      ),
    );

    expect(find.text('Insan Money Tracker'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1700));
    await settleStep();

    expect(find.byType(PageView), findsOneWidget);
    container.read(appStateProvider.notifier).completeOnboarding();
    await settleStep();

    expect(find.text('Masuk ke dashboard'), findsOneWidget);

    await tapFilledButton('Masuk ke dashboard');

    expect(
      find.text('Simpan saldo awal dan lanjutkan', skipOffstage: false),
      findsOneWidget,
    );
    container.read(appStateProvider.notifier).setInitialBalance(3500000);
    await settleStep();

    expect(find.text('Ringkasan Keuangan'), findsOneWidget);

    await tester.tap(find.text('Transaksi'));
    await settleStep();

    await tester.enterText(find.byType(TextField).at(0), '165000');
    await tester.enterText(find.byType(TextField).at(1), 'Makan siang tim');
    await tester.enterText(
      find.byType(TextField).at(2),
      'Makan siang bersama tim proyek',
    );
    await tapFilledButton('Simpan transaksi');

    expect(find.text('Makan siang tim'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await settleStep();

    await tester.ensureVisible(find.text('Keluar dari akun'));
    await tester.tap(find.text('Keluar dari akun'));
    await settleStep();

    await tester.tap(find.text('Keluar').last);
    await settleStep();

    expect(find.text('Masuk ke dashboard'), findsOneWidget);
  });
}
