import 'package:apk_money_tracker_insan/app/app.dart';
import 'package:apk_money_tracker_insan/app/state/app_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('supports onboarding login transaction and logout flow', (
    tester,
  ) async {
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
    await tester.pumpAndSettle();

    expect(find.text('Lanjut slide berikutnya'), findsOneWidget);

    await tester.tap(find.text('Lanjut slide berikutnya'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lanjut slide berikutnya'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lanjut ke metode masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Masuk ke dashboard'), findsOneWidget);

    await tester.ensureVisible(find.text('Masuk ke dashboard'));
    await tester.tap(find.text('Masuk ke dashboard'));
    await tester.pumpAndSettle();

    expect(
      find.text('Simpan saldo awal dan lanjutkan', skipOffstage: false),
      findsOneWidget,
    );
    container.read(appStateProvider.notifier).setInitialBalance(3500000);
    await tester.pumpAndSettle();

    expect(find.text('Ringkasan Keuangan'), findsOneWidget);

    await tester.tap(find.text('Transaksi'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), '165000');
    await tester.enterText(find.byType(TextField).at(1), 'Makan siang tim');
    await tester.enterText(
      find.byType(TextField).at(2),
      'Makan siang bersama tim proyek',
    );
    await tester.ensureVisible(find.text('Simpan transaksi'));
    await tester.tap(find.text('Simpan transaksi'));
    await tester.pumpAndSettle();

    expect(find.text('Makan siang tim'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Keluar dari akun'));
    await tester.tap(find.text('Keluar dari akun'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Keluar').last);
    await tester.pumpAndSettle();

    expect(find.text('Masuk ke dashboard'), findsOneWidget);
  });
}
