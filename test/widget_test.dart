import 'package:apk_money_tracker_insan/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('supports onboarding login and logout flow', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    expect(find.text('Continue to login'), findsOneWidget);
    expect(find.text('Atelier Balance'), findsNothing);

    await tester.ensureVisible(find.text('Continue to login'));
    await tester.tap(find.text('Continue to login'));
    await tester.pumpAndSettle();

    expect(find.text('Login to dashboard'), findsOneWidget);

    await tester.ensureVisible(find.text('Login to dashboard'));
    await tester.tap(find.text('Login to dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Atelier Balance'), findsOneWidget);
    expect(find.text('Monthly pulse'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Logout'));
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Logout').last);
    await tester.pumpAndSettle();

    expect(find.text('Login to dashboard'), findsOneWidget);
  });
}
