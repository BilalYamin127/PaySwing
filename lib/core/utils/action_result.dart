import '../errors/app_failure.dart';

/// Runs a user action and returns a message to show if it failed, or null
/// on success. Keeps try/catch out of ViewModel methods and views.
Future<String?> runAction(Future<void> Function() action) async {
  try {
    await action();
    return null;
  } catch (e) {
    return userMessageFor(e);
  }
}
