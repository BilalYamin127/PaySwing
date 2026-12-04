@Tags(['preview'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:payswing/app.dart';

import '../helpers/app_harness.dart';

// Renders the main screens with demo data for a visual check:
//   flutter test --tags preview --run-skipped --update-goldens
// Images are written to test/visual/goldens/.
void main() {
  setUpAll(loadRealFonts);
  // flutter_test draws shadows as solid outlines by default.
  setUp(() => debugDisableShadows = false);
  tearDown(() => debugDisableShadows = true);

  Future<void> snap(String name) => expectLater(
    find.byType(PaySwingApp),
    matchesGoldenFile('goldens/$name.png'),
  );

  testWidgets('main screens', (tester) async {
    final h = await AppHarness.start(tester, demo: true);
    await snap('1_home');
    await tester.drag(find.byType(ListView).first, const Offset(0, -700));
    await h.settle();
    await snap('2_home_scrolled');
    await h.openTab('Bills');
    await snap('3_bills');
    await h.openTab('Income');
    await snap('4_income');
    await h.openTab('Insights');
    await snap('5_insights');
    await h.openTab('Today');
    await h.tap(find.byTooltip('Quick add'));
    await snap('6_quick_add');
    await h.tap(find.byTooltip('Close'));
    await h.tap(find.byTooltip('Settings').first);
    await snap('7_settings');
  });

  testWidgets('onboarding', (tester) async {
    final h = await AppHarness.start(tester, onboarded: false);
    await snap('8_onboarding');
    expect(h.db, isNotNull);
  });

  testWidgets('dark theme', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await AppHarness.start(tester, demo: true);
    await snap('9_home_dark');
  });
}
