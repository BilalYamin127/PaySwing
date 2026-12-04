import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

/// Host side of `flutter drive`: saves each screenshot the app takes to
/// `store_listing/screenshots/raw/NAME.png`.
Future<void> main() => integrationDriver(
  onScreenshot: (name, bytes, [args]) async {
    final file = File('store_listing/screenshots/raw/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes);
    stdout.writeln('saved ${file.path}');
    return true;
  },
);
