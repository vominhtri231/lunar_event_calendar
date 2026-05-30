import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/utils/date-format.dart';
import '../anniversaries/anniversary-providers.dart';
import 'models/day-cell.dart';

/// Shows a bottom sheet with the full solar + lunar details for a tapped day,
/// plus any anniversaries that fall on that lunar day.
Future<void> showDayDetailSheet(BuildContext context, DayCell cell) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => _DayDetail(cell: cell),
  );
}

class _DayDetail extends ConsumerWidget {
  const _DayDetail({required this.cell});
  final DayCell cell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final all = ref.watch(anniversaryListProvider).asData?.value ?? const [];
    final onThisDay = all
        .where((v) =>
            v.anniversary.lunarDay == cell.lunar.day &&
            v.anniversary.lunarMonth == cell.lunar.month &&
            v.anniversary.isLeapMonth == cell.lunar.isLeapMonth)
        .toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(formatSolarLong(cell.date), style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.brightness_2_outlined,
                  size: 18, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Text(formatLunarLong(cell.lunar),
                  style: theme.textTheme.bodyLarge),
            ],
          ),
          if (cell.isLunarMonthStart || cell.isFullMoon) ...[
            const SizedBox(height: 12),
            Chip(
              label: Text(cell.isLunarMonthStart ? 'Mùng 1' : 'Ngày rằm'),
              avatar: const Icon(Icons.nightlight_round, size: 18),
            ),
          ],
          if (onThisDay.isNotEmpty) ...[
            const Divider(height: 24),
            Text('Sự kiện', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            for (final v in onThisDay)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.celebration),
                title: Text(v.anniversary.title),
                subtitle:
                    v.anniversary.note != null ? Text(v.anniversary.note!) : null,
              ),
          ],
        ],
      ),
    );
  }
}
