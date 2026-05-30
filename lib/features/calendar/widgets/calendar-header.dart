import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app-strings.dart';
import '../calendar-controller.dart';

/// Month navigation bar: ‹ prev · "Tháng M/YYYY" · next › and a "today" action.
class CalendarHeader extends ConsumerWidget {
  const CalendarHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppStrings.of(context);
    final focused = ref.watch(calendarControllerProvider);
    final controller = ref.read(calendarControllerProvider.notifier);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          IconButton(
            onPressed: controller.previousMonth,
            icon: const Icon(Icons.chevron_left),
            tooltip: s.prevMonthTooltip,
          ),
          Expanded(
            child: Center(
              child: Text(
                s.monthLabel(focused.month, focused.year),
                style: theme.textTheme.titleLarge,
              ),
            ),
          ),
          IconButton(
            onPressed: controller.isCurrentMonth ? null : controller.goToToday,
            icon: const Icon(Icons.today),
            tooltip: s.todayTooltip,
          ),
          IconButton(
            onPressed: controller.nextMonth,
            icon: const Icon(Icons.chevron_right),
            tooltip: s.nextMonthTooltip,
          ),
        ],
      ),
    );
  }
}
