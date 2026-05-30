/// Immutable Vietnamese lunar date value type.
///
/// Represents a date in the lunar calendar: day-of-month, lunar month (1-12),
/// lunar year, and whether the month is a leap (nhuận) month.
class LunarDate {
  final int day;
  final int month;
  final int year;
  final bool isLeapMonth;

  const LunarDate({
    required this.day,
    required this.month,
    required this.year,
    this.isLeapMonth = false,
  });

  LunarDate copyWith({int? day, int? month, int? year, bool? isLeapMonth}) {
    return LunarDate(
      day: day ?? this.day,
      month: month ?? this.month,
      year: year ?? this.year,
      isLeapMonth: isLeapMonth ?? this.isLeapMonth,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is LunarDate &&
      other.day == day &&
      other.month == month &&
      other.year == year &&
      other.isLeapMonth == isLeapMonth;

  @override
  int get hashCode => Object.hash(day, month, year, isLeapMonth);

  @override
  String toString() =>
      'LunarDate($day/$month/$year${isLeapMonth ? ' (leap)' : ''})';
}
