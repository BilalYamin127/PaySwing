import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';

void main() {
  testWidgets('empty state, then add a bill', (tester) async {
    final h = await AppHarness.start(tester);
    await h.openTab('Bills');
    expect(find.text('No bills yet'), findsOneWidget);

    await h.tap(find.text('Add a bill'));
    await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Rent');
    await tester.enterText(find.widgetWithText(TextField, 'Amount'), '900');
    await h.tap(find.widgetWithText(FilledButton, 'Add bill'));

    expect(find.text('Rent'), findsOneWidget);
    expect(find.text('\$900.00'), findsOneWidget);
    expect(h.notifications.permissionRequests, 1);
  });

  testWidgets('demo bills are grouped and can be marked paid', (tester) async {
    final h = await AppHarness.start(tester, demo: true);
    await h.openTab('Bills');
    expect(find.text('Due soon'), findsOneWidget);
    expect(find.text('Upcoming'), findsOneWidget);
    await h.tap(find.byTooltip('Mark Gym paid'));
    expect(find.text('Pay Gym'), findsOneWidget);
    await h.tap(find.text('Mark paid'));
    expect(find.text('Gym marked paid'), findsOneWidget);
  });
}
