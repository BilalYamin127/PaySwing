/// Calendar helpers. All calculations work on local dates with the time
/// stripped, so "days until" is stable across the day.
abstract final class DateUtilsX {
  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Whole calendar days from [from] to [to] (negative if [to] is earlier).
  static int daysBetween(DateTime from, DateTime to) {
    final a = DateTime.utc(from.year, from.month, from.day);
    final b = DateTime.utc(to.year, to.month, to.day);
    return b.difference(a).inDays;
  }

  /// Adds calendar days (safe across daylight saving changes).
  static DateTime addDays(DateTime d, int days) =>
      DateTime(d.year, d.month, d.day + days);

  static int daysInMonth(int year, int month) =>
      DateTime(year, month + 1, 0).day;

  /// The date with [day] in the given month, clamped to the month length
  /// (day 31 in February becomes the 28th or 29th).
  static DateTime clampedDate(int year, int month, int day) {
    final normalized = DateTime(year, month);
    final last = daysInMonth(normalized.year, normalized.month);
    return DateTime(normalized.year, normalized.month, day.clamp(1, last));
  }

  /// Adds [months] keeping the day of month where possible.
  static DateTime addMonths(DateTime d, int months) =>
      clampedDate(d.year, d.month + months, d.day);

  static DateTime startOfMonth(DateTime d) => DateTime(d.year, d.month);

  /// First moment of the month after [d].
  static DateTime endOfMonthExclusive(DateTime d) =>
      DateTime(d.year, d.month + 1);

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
