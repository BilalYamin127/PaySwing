import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/state_views.dart';
import '../../../domain/providers/app_data_providers.dart';

/// Shown while the database opens; the router moves on once settings load.
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsStreamProvider);
    return Scaffold(
      body: settings.hasError
          ? ErrorView(
              error: settings.error!,
              onRetry: () => ref.invalidate(settingsStreamProvider),
            )
          : const LoadingView(label: 'Opening PaySwing'),
    );
  }
}
