import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app-database.dart';
import '../../l10n/app-strings.dart';
import 'anniversary-providers.dart';

/// Full-screen add/edit form for an anniversary. Pass [existing] to edit.
class AnniversaryFormScreen extends ConsumerStatefulWidget {
  const AnniversaryFormScreen({super.key, this.existing});
  final Anniversary? existing;

  @override
  ConsumerState<AnniversaryFormScreen> createState() =>
      _AnniversaryFormScreenState();
}

class _AnniversaryFormScreenState extends ConsumerState<AnniversaryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _note;
  late final TextEditingController _advance;
  late int _day;
  late int _month;
  late bool _isLeap;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _title = TextEditingController(text: e?.title ?? '');
    _note = TextEditingController(text: e?.note ?? '');
    _advance = TextEditingController(text: e?.advanceDays?.toString() ?? '');
    _day = e?.lunarDay ?? 1;
    _month = e?.lunarMonth ?? 1;
    _isLeap = e?.isLeapMonth ?? false;
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    _advance.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(anniversaryRepositoryProvider);
    final advance =
        _advance.text.trim().isEmpty ? null : int.tryParse(_advance.text.trim());
    final note = _note.text.trim().isEmpty ? null : _note.text.trim();

    final existing = widget.existing;
    if (existing == null) {
      await repo.add(
        title: _title.text.trim(),
        lunarDay: _day,
        lunarMonth: _month,
        isLeapMonth: _isLeap,
        note: note,
        advanceDays: advance,
      );
    } else {
      await repo.save(existing.copyWith(
        title: _title.text.trim(),
        lunarDay: _day,
        lunarMonth: _month,
        isLeapMonth: _isLeap,
        note: Value(note),
        advanceDays: Value(advance),
      ));
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isEdit = widget.existing != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? s.editEvent : s.addEvent),
        actions: [
          IconButton(onPressed: _save, icon: const Icon(Icons.check)),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: InputDecoration(
                labelText: s.eventName,
                hintText: s.eventNameHint,
              ),
              textCapitalization: TextCapitalization.sentences,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? s.eventNameRequired : null,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _NumberDropdown(
                    label: s.lunarDayLabel,
                    value: _day,
                    max: 30,
                    onChanged: (v) => setState(() => _day = v),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _NumberDropdown(
                    label: s.lunarMonthLabel,
                    value: _month,
                    max: 12,
                    onChanged: (v) => setState(() => _month = v),
                  ),
                ),
              ],
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.leapMonth),
              value: _isLeap,
              onChanged: (v) => setState(() => _isLeap = v),
            ),
            TextFormField(
              controller: _note,
              decoration: InputDecoration(labelText: s.noteOptional),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _advance,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: s.advanceDaysLabel,
                helperText: s.advanceDaysHelper,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null;
                final n = int.tryParse(v.trim());
                if (n == null || n < 0 || n > 60) return s.advanceDaysError;
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// A 1..[max] integer dropdown form field.
class _NumberDropdown extends StatelessWidget {
  const _NumberDropdown({
    required this.label,
    required this.value,
    required this.max,
    required this.onChanged,
  });
  final String label;
  final int value;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: [
        for (var i = 1; i <= max; i++)
          DropdownMenuItem(value: i, child: Text('$i')),
      ],
      onChanged: (v) => onChanged(v ?? value),
    );
  }
}
