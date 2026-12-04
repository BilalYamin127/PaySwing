import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';

void main() {
  testWidgets('shows the daily number, buffer and bills', (tester) async {
    await AppHarness.start(tester, demo: true);
    expect(find.text('Safe to spend today'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp(r'Safe to spend today: \$')),
      findsOneWidget,
    );
    expect(find.text('Buffer'), findsOneWidget);
    expect(find.text('Bills before payday'), findsOneWidget);
  });

  testWidgets('explains the calculation', (tester) async {
    final h = await AppHarness.start(tester, demo: true);
    await h.tap(find.byTooltip('How this is worked out'));
    expect(find.text('How today is worked out'), findsOneWidget);
    expect(find.text('Safe to spend each day'), findsOneWidget);
  });

  testWidgets('Bad month mode can be switched on from Home', (tester) async {
    final h = await AppHarness.start(tester, demo: true);
    await h.tap(find.widgetWithText(SwitchListTile, 'Bad month mode'));
    expect(find.textContaining('On. Skipping'), findsOneWidget);
  });

  testWidgets('new user sees the get-started state', (tester) async {
    await AppHarness.start(tester);
    expect(find.text('Let us find your daily number'), findsOneWidget);
    expect(find.text('Add an income source'), findsOneWidget);
  });
}
