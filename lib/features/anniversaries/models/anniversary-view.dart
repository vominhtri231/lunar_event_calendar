import '../../../core/db/app-database.dart';

/// An [Anniversary] enriched with its computed next solar occurrence, for
/// display and sorting in the list.
class AnniversaryView {
  final Anniversary anniversary;
  final DateTime nextOccurrence;

  const AnniversaryView({
    required this.anniversary,
    required this.nextOccurrence,
  });

  /// Whole days from [now] until the next occurrence (0 = today).
  int daysUntil(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return nextOccurrence.difference(today).inDays;
  }
}
