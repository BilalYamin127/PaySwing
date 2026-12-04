import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';

void main() {
  testWidgets('first launch shows onboarding; finishing saves and opens Home', (
    tester,
  ) async {
    final h = await AppHarness.start(tester, onboarded: false);
    expect(find.text('Know what is safe to spend today'), findsOneWidget);

    await h.tap(find.text('Next'));
    expect(find.text('Where are you today?'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'Money you have now'),
      '500',
    );
    await h.tap(find.text('Next'));
    expect(find.text('When do you next get paid?'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'Income name'),
      'Clients',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Usual amount'),
      '1000',
    );
    await h.tap(find.text('Start'));

    expect(find.text('Safe to spend today'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('Skip goes straight to the empty Home', (tester) async {
    final h = await AppHarness.start(tester, onboarded: false);
    await h.tap(find.text('Skip'));
    expect(find.text('Let us find your daily number'), findsOneWidget);
  });
}
