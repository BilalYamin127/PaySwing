import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';

void main() {
  testWidgets('add spending in three steps: +, amount, category', (
    tester,
  ) async {
    final h = await AppHarness.start(tester);
    await h.tap(find.byTooltip('Quick add'));
    expect(find.text('Tap a category to save'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '12.50');
    await h.tap(find.text('Groceries'));

    expect(find.text('Tap a category to save'), findsNothing);
    expect(find.text('Spending added'), findsOneWidget);
    // Nothing else was set up, so the whole amount is over today's number.
    expect(find.text('Over by \$12.50 today'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('-\$12.50'), 200);
    expect(find.text('Groceries'), findsWidgets);
  });

  testWidgets('tapping a category without amount shows a hint', (tester) async {
    final h = await AppHarness.start(tester);
    await h.tap(find.byTooltip('Quick add'));
    await h.tap(find.text('Groceries'));
    expect(find.text('Enter an amount first.'), findsOneWidget);
  });

  testWidgets('income tab offers other income', (tester) async {
    final h = await AppHarness.start(tester);
    await h.tap(find.byTooltip('Quick add'));
    await h.tap(find.text('Income'));
    await tester.enterText(find.byType(TextField).first, '40');
    await h.tap(find.text('Other income'));
    expect(find.text('Income added'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('+\$40.00'), 200);
  });
}
