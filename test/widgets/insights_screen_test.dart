import 'package:flutter_test/flutter_test.dart';

import '../helpers/app_harness.dart';

void main() {
  testWidgets('empty state without data', (tester) async {
    final h = await AppHarness.start(tester);
    await h.openTab('Insights');
    expect(find.text('Nothing to compare yet'), findsOneWidget);
  });

  testWidgets('compares months and navigates back', (tester) async {
    final h = await AppHarness.start(tester, demo: true);
    await h.openTab('Insights');
    expect(find.text('May 2026'), findsOneWidget);
    expect(find.text('Spending by category'), findsOneWidget);
    expect(find.text('Rent & home'), findsOneWidget);
    await h.tap(find.byTooltip('Previous month'));
    expect(find.text('April 2026'), findsOneWidget);
  });
}
