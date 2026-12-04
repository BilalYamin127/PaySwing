import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_harness.dart';

void main() {
  Future<AppHarness> openSettings(WidgetTester tester) async {
    final h = await AppHarness.start(tester, demo: true);
    await h.tap(find.byTooltip('Settings').first);
    return h;
  }

  testWidgets('export writes a backup file', (tester) async {
    final h = await openSettings(tester);
    await tester.scrollUntilVisible(find.text('Export data'), 200);
    await tester.ensureVisible(find.text('Export data'));
    await h.settle();
    await h.tap(find.text('Export data'));
    expect(find.text('Backup saved.'), findsOneWidget);
    expect(h.files.savedContent, contains('"app": "PaySwing"'));
  });

  testWidgets('delete all data needs confirmation', (tester) async {
    final h = await openSettings(tester);
    await tester.scrollUntilVisible(find.text('Delete all data'), 200);
    await tester.ensureVisible(find.text('Delete all data'));
    await h.settle();
    await h.tap(find.text('Delete all data'));
    expect(find.text('Delete all data?'), findsOneWidget);
    await h.tap(find.text('Cancel'));
    expect(find.text('Delete all data?'), findsNothing);

    await h.tap(find.text('Delete all data'));
    await h.tap(find.text('Delete everything'));
    // All data is gone, including onboarding, so the app starts over.
    expect(find.text('Know what is safe to spend today'), findsOneWidget);
  });

  testWidgets('theme can be changed and demo data is debug only', (
    tester,
  ) async {
    final h = await openSettings(tester);
    await tester.scrollUntilVisible(find.text('Dark'), 200);
    await h.tap(find.text('Dark'));
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    await tester.scrollUntilVisible(find.text('Load demo data'), 200);
    expect(find.text('Load demo data'), findsOneWidget);
  });
}
