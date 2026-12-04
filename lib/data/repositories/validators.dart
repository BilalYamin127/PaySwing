import '../../core/errors/app_failure.dart';
import '../../domain/entities/enums.dart';

/// Input checks shared by repositories. They throw [ValidationFailure] with
/// a message that can be shown to the user directly.
abstract final class Validators {
  static String name(String value, {String field = 'Name', int max = 40}) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) throw ValidationFailure('$field cannot be empty.');
    if (trimmed.length > max) {
      throw ValidationFailure('$field must be $max characters or fewer.');
    }
    return trimmed;
  }

  static void positiveAmount(int amountMinor) {
    if (amountMinor <= 0) {
      throw const ValidationFailure('Amount must be more than zero.');
    }
  }

  static void nonNegativeAmount(int amountMinor) {
    if (amountMinor < 0) {
      throw const ValidationFailure('Amount cannot be negative.');
    }
  }

  static void dueDay(BillFrequency frequency, int dueDay, int? dueMonth) {
    final ok = switch (frequency) {
      BillFrequency.weekly => dueDay >= 1 && dueDay <= 7,
      BillFrequency.monthly => dueDay >= 1 && dueDay <= 31,
      BillFrequency.yearly =>
        dueDay >= 1 &&
            dueDay <= 31 &&
            dueMonth != null &&
            dueMonth >= 1 &&
            dueMonth <= 12,
    };
    if (!ok) throw const ValidationFailure('Choose a valid due date.');
  }

  static String? note(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    if (trimmed.length > 200) {
      throw const ValidationFailure('Note must be 200 characters or fewer.');
    }
    return trimmed;
  }

  static void requireId(int? id) {
    if (id == null) {
      throw const ValidationFailure('Item has not been saved yet.');
    }
  }
}
