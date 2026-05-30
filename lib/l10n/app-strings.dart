import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../core/lunar/lunar-date.dart';

/// App-specific localized text. Two locales: Vietnamese (default/fallback) and
/// English. Built-in widgets (date/time pickers, etc.) are localized separately
/// by `flutter_localizations`.
///
/// Reached in widgets via `AppStrings.of(context)`, or without a `BuildContext`
/// (e.g. notifications) via [appStringsForLanguageCode].
abstract class AppStrings {
  const AppStrings();

  // Common
  String get appTitle;
  String get cancel;
  String get save;
  String get delete;

  // Navigation + shell
  String get navCalendar;
  String get navEvents;
  String get navSettings;
  String get preparingCalendar;
  String initError(Object error);

  // Calendar
  String monthLabel(int month, int year);
  List<String> get weekdayLabels;
  String calendarLoadError(Object error);
  String get prevMonthTooltip;
  String get todayTooltip;
  String get nextMonthTooltip;

  // Date formatting (locale-aware)
  String solarLong(DateTime date);
  String lunarLong(LunarDate lunar);
  String anniversarySubtitle(int day, int month, bool isLeap);
  String get mung1;
  String get fullMoon;

  // Anniversaries
  String get anniversariesTitle;
  String genericError(Object error);
  String get add;
  String get emptyAnniversaries;
  String get deleteEventTitle;
  String deleteEventMessage(String title);
  String get today;
  String get tomorrow;
  String daysLeft(int days);

  // Anniversary form
  String get editEvent;
  String get addEvent;
  String get eventName;
  String get eventNameHint;
  String get eventNameRequired;
  String get lunarDayLabel;
  String get lunarMonthLabel;
  String get leapMonth;
  String get noteOptional;
  String get advanceDaysLabel;
  String get advanceDaysHelper;
  String get advanceDaysError;

  // Settings
  String get settingsTitle;
  String get androidOnlyTitle;
  String get androidOnlySubtitle;
  String get enableReminders;
  String get defaultLeadTime;
  String daysValue(int days);
  String get reminderTime;
  String get permissionNeeded;
  String get language;
  String get languageSystem;

  // Notifications
  String notifToday(String date);
  String notifDaysLeft(int days, String date);

  /// Locales this app ships translations for. Vietnamese first = default.
  static const List<Locale> supportedLocales = [Locale('vi'), Locale('en')];

  static const LocalizationsDelegate<AppStrings> delegate =
      _AppStringsDelegate();

  static AppStrings of(BuildContext context) =>
      Localizations.of<AppStrings>(context, AppStrings)!;
}

/// [AppStrings] for [locale]'s language, defaulting to Vietnamese.
AppStrings appStringsForLocale(Locale locale) =>
    appStringsForLanguageCode(locale.languageCode);

/// [AppStrings] for a language code ('vi' | 'en' | null/other), defaulting to
/// Vietnamese. Safe to call without a [BuildContext].
AppStrings appStringsForLanguageCode(String? code) =>
    code == 'en' ? const _En() : const _Vi();

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'vi' || locale.languageCode == 'en';

  // Synchronous so strings are ready on the first frame (widget tests pump once).
  @override
  SynchronousFuture<AppStrings> load(Locale locale) =>
      SynchronousFuture(appStringsForLocale(locale));

  @override
  bool shouldReload(_AppStringsDelegate old) => false;
}

String _pad2(int n) => n.toString().padLeft(2, '0');

/// Vietnamese (default).
class _Vi extends AppStrings {
  const _Vi();

  static const _weekdays = [
    'Thứ Hai',
    'Thứ Ba',
    'Thứ Tư',
    'Thứ Năm',
    'Thứ Sáu',
    'Thứ Bảy',
    'Chủ Nhật',
  ];

  @override
  String get appTitle => 'Lịch Âm';
  @override
  String get cancel => 'Huỷ';
  @override
  String get save => 'Lưu';
  @override
  String get delete => 'Xoá';

  @override
  String get navCalendar => 'Lịch';
  @override
  String get navEvents => 'Sự kiện';
  @override
  String get navSettings => 'Cài đặt';
  @override
  String get preparingCalendar => 'Đang chuẩn bị lịch âm...';
  @override
  String initError(Object error) => 'Không thể khởi tạo lịch âm:\n$error';

  @override
  String monthLabel(int month, int year) => 'Tháng $month/$year';
  @override
  List<String> get weekdayLabels =>
      const ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];
  @override
  String calendarLoadError(Object error) => 'Lỗi tải lịch: $error';
  @override
  String get prevMonthTooltip => 'Tháng trước';
  @override
  String get todayTooltip => 'Hôm nay';
  @override
  String get nextMonthTooltip => 'Tháng sau';

  @override
  String solarLong(DateTime date) =>
      '${_weekdays[date.weekday - 1]}, ${_pad2(date.day)}/${_pad2(date.month)}/${date.year}';
  @override
  String lunarLong(LunarDate lunar) {
    final leap = lunar.isLeapMonth ? ' (nhuận)' : '';
    return 'Ngày ${lunar.day} tháng ${lunar.month}$leap năm ${lunar.year} ÂL';
  }

  @override
  String anniversarySubtitle(int day, int month, bool isLeap) =>
      '$day/$month${isLeap ? 'n' : ''} ÂL';
  @override
  String get mung1 => 'Mùng 1';
  @override
  String get fullMoon => 'Ngày rằm';

  @override
  String get anniversariesTitle => 'Sự kiện & Kỷ niệm';
  @override
  String genericError(Object error) => 'Lỗi: $error';
  @override
  String get add => 'Thêm';
  @override
  String get emptyAnniversaries =>
      'Chưa có sự kiện nào.\nNhấn "Thêm" để lưu ngày giỗ, sinh nhật âm lịch...';
  @override
  String get deleteEventTitle => 'Xoá sự kiện?';
  @override
  String deleteEventMessage(String title) => 'Xoá "$title" khỏi danh sách?';
  @override
  String get today => 'Hôm nay';
  @override
  String get tomorrow => 'Ngày mai';
  @override
  String daysLeft(int days) => 'còn $days ngày';

  @override
  String get editEvent => 'Sửa sự kiện';
  @override
  String get addEvent => 'Thêm sự kiện';
  @override
  String get eventName => 'Tên sự kiện';
  @override
  String get eventNameHint => 'VD: Giỗ ông nội';
  @override
  String get eventNameRequired => 'Nhập tên sự kiện';
  @override
  String get lunarDayLabel => 'Ngày ÂL';
  @override
  String get lunarMonthLabel => 'Tháng ÂL';
  @override
  String get leapMonth => 'Tháng nhuận';
  @override
  String get noteOptional => 'Ghi chú (tuỳ chọn)';
  @override
  String get advanceDaysLabel => 'Nhắc trước (ngày)';
  @override
  String get advanceDaysHelper => 'Để trống = dùng mặc định trong Cài đặt';
  @override
  String get advanceDaysError => '0–60 ngày';

  @override
  String get settingsTitle => 'Cài đặt';
  @override
  String get androidOnlyTitle => 'Thông báo chỉ khả dụng trên Android';
  @override
  String get androidOnlySubtitle => 'Phiên bản máy tính chưa hỗ trợ nhắc nhở.';
  @override
  String get enableReminders => 'Bật nhắc nhở';
  @override
  String get defaultLeadTime => 'Nhắc trước mặc định';
  @override
  String daysValue(int days) => '$days ngày';
  @override
  String get reminderTime => 'Giờ nhắc';
  @override
  String get permissionNeeded => 'Hãy cấp quyền thông báo để nhận nhắc nhở.';
  @override
  String get language => 'Ngôn ngữ';
  @override
  String get languageSystem => 'Theo hệ thống';

  @override
  String notifToday(String date) => 'Hôm nay ($date)';
  @override
  String notifDaysLeft(int days, String date) => 'Còn $days ngày nữa ($date)';
}

/// English.
class _En extends AppStrings {
  const _En();

  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  String get appTitle => 'Lunar Calendar';
  @override
  String get cancel => 'Cancel';
  @override
  String get save => 'Save';
  @override
  String get delete => 'Delete';

  @override
  String get navCalendar => 'Calendar';
  @override
  String get navEvents => 'Events';
  @override
  String get navSettings => 'Settings';
  @override
  String get preparingCalendar => 'Preparing the lunar calendar…';
  @override
  String initError(Object error) =>
      'Couldn\'t initialize the lunar calendar:\n$error';

  @override
  String monthLabel(int month, int year) => '$month/$year';
  @override
  List<String> get weekdayLabels =>
      const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  @override
  String calendarLoadError(Object error) => 'Failed to load calendar: $error';
  @override
  String get prevMonthTooltip => 'Previous month';
  @override
  String get todayTooltip => 'Today';
  @override
  String get nextMonthTooltip => 'Next month';

  @override
  String solarLong(DateTime date) =>
      '${_weekdays[date.weekday - 1]}, ${_pad2(date.day)}/${_pad2(date.month)}/${date.year}';
  @override
  String lunarLong(LunarDate lunar) {
    final leap = lunar.isLeapMonth ? ' (leap)' : '';
    return 'Lunar: day ${lunar.day}, month ${lunar.month}$leap, year ${lunar.year}';
  }

  @override
  String anniversarySubtitle(int day, int month, bool isLeap) =>
      'Lunar $day/$month${isLeap ? ' (leap)' : ''}';
  @override
  String get mung1 => 'New moon (1st)';
  @override
  String get fullMoon => 'Full moon';

  @override
  String get anniversariesTitle => 'Events & Anniversaries';
  @override
  String genericError(Object error) => 'Error: $error';
  @override
  String get add => 'Add';
  @override
  String get emptyAnniversaries =>
      'No events yet.\nTap "Add" to save a lunar death anniversary or birthday...';
  @override
  String get deleteEventTitle => 'Delete event?';
  @override
  String deleteEventMessage(String title) => 'Remove "$title" from the list?';
  @override
  String get today => 'Today';
  @override
  String get tomorrow => 'Tomorrow';
  @override
  String daysLeft(int days) => '$days days left';

  @override
  String get editEvent => 'Edit event';
  @override
  String get addEvent => 'Add event';
  @override
  String get eventName => 'Event name';
  @override
  String get eventNameHint => "e.g. Grandpa's death anniversary";
  @override
  String get eventNameRequired => 'Enter an event name';
  @override
  String get lunarDayLabel => 'Lunar day';
  @override
  String get lunarMonthLabel => 'Lunar month';
  @override
  String get leapMonth => 'Leap month';
  @override
  String get noteOptional => 'Note (optional)';
  @override
  String get advanceDaysLabel => 'Remind before (days)';
  @override
  String get advanceDaysHelper => 'Leave empty to use the Settings default';
  @override
  String get advanceDaysError => '0–60 days';

  @override
  String get settingsTitle => 'Settings';
  @override
  String get androidOnlyTitle => 'Notifications are Android-only';
  @override
  String get androidOnlySubtitle =>
      'Reminders aren\'t supported on desktop yet.';
  @override
  String get enableReminders => 'Enable reminders';
  @override
  String get defaultLeadTime => 'Default reminder lead time';
  @override
  String daysValue(int days) => days == 1 ? '1 day' : '$days days';
  @override
  String get reminderTime => 'Reminder time';
  @override
  String get permissionNeeded =>
      'Grant notification permission to receive reminders.';
  @override
  String get language => 'Language';
  @override
  String get languageSystem => 'System default';

  @override
  String notifToday(String date) => 'Today ($date)';
  @override
  String notifDaysLeft(int days, String date) =>
      days == 1 ? '1 day left ($date)' : '$days days left ($date)';
}
