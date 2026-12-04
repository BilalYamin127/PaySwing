/// Errors shown to the user. Repositories translate low-level exceptions
/// into these so ViewModels never deal with database or IO exceptions.
sealed class AppFailure implements Exception {
  const AppFailure(this.message, [this.cause]);

  /// Short, user-facing explanation.
  final String message;
  final Object? cause;

  @override
  String toString() =>
      '$runtimeType: $message${cause == null ? '' : ' ($cause)'}';
}

class StorageFailure extends AppFailure {
  const StorageFailure([Object? cause])
    : super('Could not read or save your data.', cause);
}

class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message);
}

class ImportFailure extends AppFailure {
  const ImportFailure(super.message, [super.cause]);
}

class ExportFailure extends AppFailure {
  const ExportFailure([Object? cause])
    : super('Could not create the backup file.', cause);
}

/// Turns any error into a message suitable for an error state.
String userMessageFor(Object error) => error is AppFailure
    ? error.message
    : 'Something went wrong. Please try again.';
