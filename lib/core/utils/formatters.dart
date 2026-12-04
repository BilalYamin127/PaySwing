import 'package:intl/intl.dart';

import 'date_utils.dart';

/// Date text used across screens.
abstract final class Fmt {
  /// "Fri, May 15"
  static String day(DateTime d) => DateFormat('EEE, MMM d').format(d);

  /// "May 15"
  static String shortDay(DateTime d) => DateFormat.MMMd().format(d);

  /// "May 2026"
  static String month(DateTime d) => DateFormat.yMMMM().format(d);

  /// "May"
  static String monthShort(DateTime d) => DateFormat.MMM().format(d);

  /// "today", "tomorrow", "in 3 days", "yesterday", "4 days ago".
  static String relativeDays(int days) => switch (days) {
    0 => 'today',
    1 => 'tomorrow',
    -1 => 'yesterday',
    > 1 => 'in $days days',
    _ => '${-days} days ago',
  };

  static String relativeTo(DateTime date, DateTime now) =>
      relativeDays(DateUtilsX.daysBetween(now, date));

  /// "Today", "Yesterday" or "Fri, May 15" for transaction lists.
  static String listDay(DateTime date, DateTime now) {
    final diff = DateUtilsX.daysBetween(date, now);
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return day(date);
  }
}
