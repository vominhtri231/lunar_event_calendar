import '../lunar/lunar-date.dart';

/// Vietnamese date formatting helpers shared across features.

const _weekdays = [
  'Thứ Hai',
  'Thứ Ba',
  'Thứ Tư',
  'Thứ Năm',
  'Thứ Sáu',
  'Thứ Bảy',
  'Chủ Nhật',
];

/// e.g. "Thứ Bảy" for a [DateTime] (weekday 1..7 = Mon..Sun).
String vietnameseWeekday(DateTime date) => _weekdays[date.weekday - 1];

/// e.g. "Thứ Bảy, 30/05/2026".
String formatSolarLong(DateTime date) {
  final d = date.day.toString().padLeft(2, '0');
  final m = date.month.toString().padLeft(2, '0');
  return '${vietnameseWeekday(date)}, $d/$m/${date.year}';
}

/// e.g. "Ngày 14 tháng 4 (nhuận) năm 2026 ÂL".
String formatLunarLong(LunarDate lunar) {
  final leap = lunar.isLeapMonth ? ' (nhuận)' : '';
  return 'Ngày ${lunar.day} tháng ${lunar.month}$leap năm ${lunar.year} ÂL';
}

/// Compact lunar label, e.g. "14/4 ÂL" or "14/4n ÂL" (n = nhuận).
String formatLunarShort(LunarDate lunar) {
  final leap = lunar.isLeapMonth ? 'n' : '';
  return '${lunar.day}/${lunar.month}$leap ÂL';
}
