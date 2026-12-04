import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'state_views.dart';

/// Renders loading, error, empty and data states for an [AsyncValue] so
/// every screen handles all four the same way.
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    super.key,
    required this.value,
    required this.data,
    this.isEmpty,
    this.empty,
    this.onRetry,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final bool Function(T data)? isEmpty;
  final Widget? empty;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => value.when(
    skipLoadingOnReload: true,
    data: (d) =>
        (empty != null && (isEmpty?.call(d) ?? false)) ? empty! : data(d),
    error: (e, _) => ErrorView(error: e, onRetry: onRetry),
    loading: () => const LoadingView(),
  );
}
