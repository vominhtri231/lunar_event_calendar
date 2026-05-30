import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app-database.dart';
import '../../core/notifications/notification-providers.dart';
import 'settings-providers.dart';

/// Settings tab: reminder toggle, default advance days, notification time,
/// and a test-notification action.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsStreamProvider);
    final service = ref.read(notificationServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Lỗi: $e')),
        data: (s) => ListView(
          children: [
            if (!service.isSupported)
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Thông báo chỉ khả dụng trên Android'),
                subtitle: Text('Phiên bản máy tính chưa hỗ trợ nhắc nhở.'),
              ),
            SwitchListTile(
              secondary: const Icon(Icons.notifications_active_outlined),
              title: const Text('Bật nhắc nhở'),
              value: s.notificationsEnabled,
              onChanged: (v) => _toggle(context, ref, v),
            ),
            ListTile(
              leading: const Icon(Icons.timelapse),
              title: const Text('Nhắc trước mặc định'),
              subtitle: Text('${s.defaultAdvanceDays} ngày'),
              onTap: () => _editAdvanceDays(context, ref, s.defaultAdvanceDays),
            ),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Giờ nhắc'),
              subtitle: Text(_formatTime(s.notificationHour, s.notificationMinute)),
              onTap: () => _editTime(context, ref, s),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.send_outlined),
              title: const Text('Gửi thử thông báo'),
              enabled: service.isSupported,
              onTap: () => service.showTest(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggle(BuildContext context, WidgetRef ref, bool value) async {
    final service = ref.read(notificationServiceProvider);
    // Turning on: require the OS permission first; if denied, do not enable
    // (otherwise reminders would be scheduled but never delivered).
    if (value && service.isSupported) {
      final granted = await service.requestPermissions();
      if (!granted) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Hãy cấp quyền thông báo để nhận nhắc nhở.'),
            ),
          );
        }
        return; // leave the setting disabled
      }
    }
    await ref.read(settingsRepositoryProvider).setNotificationsEnabled(value);
  }

  Future<void> _editAdvanceDays(
    BuildContext context,
    WidgetRef ref,
    int current,
  ) async {
    final picked = await showDialog<int>(
      context: context,
      builder: (context) => _NumberPickerDialog(
        title: 'Nhắc trước (ngày)',
        initial: current,
        max: 30,
      ),
    );
    if (picked != null) {
      await ref.read(settingsRepositoryProvider).setDefaultAdvanceDays(picked);
    }
  }

  Future<void> _editTime(
    BuildContext context,
    WidgetRef ref,
    AppSettingsTableData s,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: s.notificationHour, minute: s.notificationMinute),
    );
    if (picked != null) {
      await ref
          .read(settingsRepositoryProvider)
          .setNotificationTime(picked.hour, picked.minute);
    }
  }

  String _formatTime(int h, int m) =>
      '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
}

/// Simple +/- number picker dialog returning the chosen value.
class _NumberPickerDialog extends StatefulWidget {
  const _NumberPickerDialog({
    required this.title,
    required this.initial,
    required this.max,
  });
  final String title;
  final int initial;
  final int max;

  @override
  State<_NumberPickerDialog> createState() => _NumberPickerDialogState();
}

class _NumberPickerDialogState extends State<_NumberPickerDialog> {
  late int _value = widget.initial;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: _value > 0 ? () => setState(() => _value--) : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          Text('$_value', style: Theme.of(context).textTheme.headlineSmall),
          IconButton(
            onPressed:
                _value < widget.max ? () => setState(() => _value++) : null,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Huỷ'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _value),
          child: const Text('Lưu'),
        ),
      ],
    );
  }
}
