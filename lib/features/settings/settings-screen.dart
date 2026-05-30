import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app-database.dart';
import '../../core/notifications/notification-providers.dart';
import '../../l10n/app-strings.dart';
import 'settings-providers.dart';

/// Settings tab: language, reminder toggle, default advance days, and time.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppStrings.of(context);
    final settingsAsync = ref.watch(settingsStreamProvider);
    final service = ref.read(notificationServiceProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.settingsTitle)),
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(s.genericError(e))),
        data: (st) => ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(s.language),
              subtitle: Text(_languageLabel(s, st.languageCode)),
              onTap: () => _editLanguage(context, ref, st.languageCode),
            ),
            const Divider(),
            if (!service.isSupported)
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(s.androidOnlyTitle),
                subtitle: Text(s.androidOnlySubtitle),
              ),
            SwitchListTile(
              secondary: const Icon(Icons.notifications_active_outlined),
              title: Text(s.enableReminders),
              value: st.notificationsEnabled,
              onChanged: (v) => _toggle(context, ref, v),
            ),
            ListTile(
              leading: const Icon(Icons.timelapse),
              title: Text(s.defaultLeadTime),
              subtitle: Text(s.daysValue(st.defaultAdvanceDays)),
              onTap: () => _editAdvanceDays(context, ref, st.defaultAdvanceDays),
            ),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: Text(s.reminderTime),
              subtitle:
                  Text(_formatTime(st.notificationHour, st.notificationMinute)),
              onTap: () => _editTime(context, ref, st),
            ),
          ],
        ),
      ),
    );
  }

  String _languageLabel(AppStrings s, String? code) => switch (code) {
        'vi' => 'Tiếng Việt',
        'en' => 'English',
        _ => s.languageSystem,
      };

  Future<void> _editLanguage(
    BuildContext context,
    WidgetRef ref,
    String? current,
  ) async {
    final s = AppStrings.of(context);
    final picked = await showDialog<_LangChoice>(
      context: context,
      builder: (context) {
        Widget option(String label, String? code) => SimpleDialogOption(
              onPressed: () => Navigator.pop(context, _LangChoice(code)),
              child: Row(
                children: [
                  SizedBox(
                    width: 32,
                    child: current == code
                        ? const Icon(Icons.check, size: 20)
                        : null,
                  ),
                  Text(label),
                ],
              ),
            );
        return SimpleDialog(
          title: Text(s.language),
          children: [
            option(s.languageSystem, null),
            option('Tiếng Việt', 'vi'),
            option('English', 'en'),
          ],
        );
      },
    );
    if (picked != null) {
      await ref.read(settingsRepositoryProvider).setLanguageCode(picked.code);
    }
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
            SnackBar(content: Text(AppStrings.of(context).permissionNeeded)),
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
        title: AppStrings.of(context).advanceDaysLabel,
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
    AppSettingsTableData st,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime:
          TimeOfDay(hour: st.notificationHour, minute: st.notificationMinute),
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

/// Wrapper so the language dialog can return an explicit "system" (null) choice
/// distinctly from being dismissed.
class _LangChoice {
  const _LangChoice(this.code);
  final String? code;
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
    final s = AppStrings.of(context);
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
          child: Text(s.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _value),
          child: Text(s.save),
        ),
      ],
    );
  }
}
