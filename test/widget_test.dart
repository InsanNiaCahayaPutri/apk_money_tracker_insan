import 'package:apk_money_tracker_insan/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('supports onboarding login transaction and logout flow', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MoneyTrackerApp()));

    expect(find.text('Mulai dan pilih metode masuk'), findsOneWidget);

    await tester.ensureVisible(find.text('Mulai dan pilih metode masuk'));
    await tester.tap(find.text('Mulai dan pilih metode masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Masuk ke dashboard'), findsOneWidget);

    await tester.ensureVisible(find.text('Masuk ke dashboard'));
    await tester.tap(find.text('Masuk ke dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Ringkasan Keuangan'), findsOneWidget);

    await tester.tap(find.text('Transaksi'));
    await tester.pumpAndSettle();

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
