import 'dart:async';

import '../../core/errors/app_failure.dart';

/// Runs a storage call and turns unexpected exceptions into
/// [StorageFailure]. [AppFailure]s (such as validation) pass through.
Future<T> guardStorage<T>(Future<T> Function() body) async {
  try {
    return await body();
  } on AppFailure {
    rethrow;
  } catch (e, st) {
    Error.throwWithStackTrace(StorageFailure(e), st);
  }
}

extension GuardedStream<T> on Stream<T> {
  Stream<T> guarded() => handleError(
    (Object e, StackTrace st) =>
        Error.throwWithStackTrace(e is AppFailure ? e : StorageFailure(e), st),
  );
}
