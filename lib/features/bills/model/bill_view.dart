import '../../../domain/entities/recurring_item.dart';
import '../../../domain/services/bill_schedule.dart';

enum BillStatus { overdue, dueSoon, upcoming, trimmed, paused }

/// A bill with its next unpaid due date and status, ready to display.
class BillView {
  const BillView({
    required this.item,
    required this.next,
    required this.status,
    required this.daysUntilDue,
  });

  final RecurringItem item;
  final BillOccurrence next;
  final BillStatus status;

  /// Negative when overdue.
  final int daysUntilDue;
}
