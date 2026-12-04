import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/repositories/data_layer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initLocale();
  runApp(
    ProviderScope(overrides: dataLayerOverrides(), child: const PaySwingApp()),
  );
}

/// Formats numbers and dates in the phone's language and region.
Future<void> _initLocale() async {
  final tag = WidgetsBinding.instance.platformDispatcher.locale.toLanguageTag();
  Intl.defaultLocale = Intl.verifiedLocale(
    tag.replaceAll('-', '_'),
    NumberFormat.localeExists,
    onFailure: (_) => 'en_US',
  );
  await initializeDateFormatting();
}
