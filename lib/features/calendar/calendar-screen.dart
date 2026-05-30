import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app-strings.dart';
import '../anniversaries/anniversary-providers.dart';
import 'day-detail-sheet.dart';
import 'month-grid-provider.dart';
import 'widgets/calendar-header.dart';
import 'widgets/day-cell-tile.dart';
import 'widgets/weekday-header.dart';

/// Calendar tab: month navigation + a 6×7 grid of solar/lunar days.
class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gridAsync = ref.watch(monthGridProvider);
    final anniversaryKeys = ref.watch(anniversaryLunarKeysProvider);

    return SafeArea(
      child: Column(
        children: [
          const CalendarHeader(),
          const WeekdayHeader(),
          const Divider(height: 1),
          Expanded(
            child: gridAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text(AppStrings.of(context).calendarLoadError(e))),
              data: (cells) => LayoutBuilder(
                builder: (context, constraints) {
                  const cols = 7, rows = 6;
                  // Size cells so the whole month fits without scrolling.
                  final cellWidth = (constraints.maxWidth - 8) / cols;
                  final cellHeight = (constraints.maxHeight - 8) / rows;
                  return GridView.builder(
                    padding: const EdgeInsets.all(4),
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      childAspectRatio: cellWidth / cellHeight,
                    ),
                    itemCount: cells.length,
                    itemBuilder: (context, i) => DayCellTile(
                      cell: cells[i],
                      hasAnniversary: anniversaryKeys.contains(lunarKey(
                        cells[i].lunar.day,
                        cells[i].lunar.month,
                        cells[i].lunar.isLeapMonth,
                      )),
                      onTap: () => showDayDetailSheet(context, cells[i]),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
