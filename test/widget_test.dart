import 'package:apk_money_tracker_insan/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows onboarding then opens dashboard shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    expect(find.text('Start tracking'), findsOneWidget);
    expect(find.text('Atelier Balance'), findsNothing);

    await tester.ensureVisible(find.text('Start tracking'));
    await tester.tap(find.text('Start tracking'));
    await tester.pumpAndSettle();

    expect(find.text('Atelier Balance'), findsOneWidget);
    expect(find.text('Monthly pulse'), findsOneWidget);
  });
}
