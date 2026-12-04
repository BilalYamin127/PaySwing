import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';

void main() {
  testWidgets('empty state invites adding a source', (tester) async {
    final h = await AppHarness.start(tester);
    await h.openTab('Income');
    expect(find.text('Where does your money come from?'), findsOneWidget);
  });

  testWidgets('shows forecast, history and sources', (tester) async {
    final h = await AppHarness.start(tester, demo: true);
    await h.openTab('Income');
    expect(find.text('Expected in the next 30 days'), findsOneWidget);
    expect(find.text('Last 6 months'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Sources'), 200);
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await h.settle();
    expect(find.text('Delivery driving'), findsWidgets);

    await h.tap(find.text('Got paid').first);
    expect(find.text('How much arrived today?'), findsOneWidget);
    await h.tap(find.text('Save'));
    expect(find.text('Income added'), findsOneWidget);
  });
}
