import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Thin wrapper over flutter_local_notifications (v21, named-parameter API).
/// All methods are no-ops off Android (v1 only schedules on Android; desktop
/// is deferred).
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static const _channelId = 'anniversary_reminders';
  static const _channelName = 'Nhắc nhở sự kiện';

  // Web-safe platform check (dart:io is unavailable on web).
  bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void> init() async {
    if (_ready || !isSupported) return;
    tz_data.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Ho_Chi_Minh'));
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin.initialize(
      settings: const InitializationSettings(android: android),
    );
    _ready = true;
  }

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  /// Requests notification + exact-alarm permissions. Returns whether posting
  /// notifications is permitted.
  Future<bool> requestPermissions() async {
    if (!isSupported) return false;
    await init();
    final granted = await _android?.requestNotificationsPermission() ?? false;
    await _android?.requestExactAlarmsPermission();
    return granted;
  }

  /// Schedules a one-shot reminder at [when]. Past times are ignored.
  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime when,
  }) async {
    if (!isSupported) return;
    await init();
    final fireAt = tz.TZDateTime.from(when, tz.local);
    if (!fireAt.isAfter(tz.TZDateTime.now(tz.local))) return;
    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: fireAt,
      notificationDetails: _details(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      title: title,
      body: body,
    );
  }

  Future<void> cancel(int id) async {
    if (isSupported) await _plugin.cancel(id: id);
  }

  Future<void> cancelAll() async {
    if (isSupported) await _plugin.cancelAll();
  }

  /// Shows an immediate notification so users can confirm reminders work.
  Future<void> showTest() async {
    if (!isSupported) return;
    await init();
    await _plugin.show(
      id: 2147483646,
      title: 'Thử thông báo',
      body: 'Nhắc nhở đang hoạt động ✅',
      notificationDetails: _details(),
    );
  }

  NotificationDetails _details() => const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: 'Nhắc nhở ngày giỗ, sinh nhật âm lịch',
          importance: Importance.max,
          priority: Priority.high,
        ),
      );
}
