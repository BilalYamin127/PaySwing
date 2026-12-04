import 'package:intl/intl.dart';

import '../../../domain/entities/enums.dart';
import '../../../domain/entities/recurring_item.dart';
import '../model/bill_view.dart';

String billFrequencyLabel(BillFrequency f) => switch (f) {
  BillFrequency.weekly => 'Weekly',
  BillFrequency.monthly => 'Monthly',
  BillFrequency.yearly => 'Yearly',
};

/// "Every Friday", "Monthly on the 1st", "Yearly on Apr 3".
String billScheduleLabel(RecurringItem b) => switch (b.frequency) {
  BillFrequency.weekly =>
    'Every ${DateFormat.EEEE().format(DateTime(2024, 1, b.dueDay))}',
  BillFrequency.monthly => 'Monthly on the ${ordinal(b.dueDay)}',
  BillFrequency.yearly =>
    'Yearly on ${DateFormat.MMMd().format(DateTime(2024, b.dueMonth ?? 1, b.dueDay))}',
};

String billStatusLabel(BillStatus s) => switch (s) {
  BillStatus.overdue => 'Overdue',
  BillStatus.dueSoon => 'Due soon',
  BillStatus.upcoming => 'Upcoming',
  BillStatus.trimmed => 'Trimmed in Bad month mode',
  BillStatus.paused => 'Paused',
};

String ordinal(int n) {
  if (n >= 11 && n <= 13) return '${n}th';
  return switch (n % 10) {
    1 => '${n}st',
    2 => '${n}nd',
    3 => '${n}rd',
    _ => '${n}th',
  };
}
