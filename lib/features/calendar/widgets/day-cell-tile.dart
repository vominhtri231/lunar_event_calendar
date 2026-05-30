import 'package:flutter/material.dart';

import '../models/day-cell.dart';

/// Renders a single calendar day: solar number (large) + lunar number (small).
/// Highlights today, dims adjacent-month days, and marks mùng 1 / ngày rằm.
class DayCellTile extends StatelessWidget {
  const DayCellTile({
    super.key,
    required this.cell,
    this.hasAnniversary = false,
    this.onTap,
  });

  final DayCell cell;
  final bool hasAnniversary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final baseColor = cell.inCurrentMonth
        ? scheme.onSurface
        : scheme.onSurface.withValues(alpha: 0.35);

    // Lunar label: show "day/month" on mùng 1 to mark the new lunar month.
    final lunarText = cell.isLunarMonthStart
        ? '${cell.lunar.day}/${cell.lunar.month}'
        : '${cell.lunar.day}';
    final lunarHighlighted = cell.isLunarMonthStart || cell.isFullMoon;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: cell.isToday ? scheme.primaryContainer : null,
          borderRadius: BorderRadius.circular(8),
          border: cell.isToday
              ? Border.all(color: scheme.primary, width: 1.5)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${cell.date.day}',
              style: theme.textTheme.titleMedium?.copyWith(
                color: cell.isToday ? scheme.onPrimaryContainer : baseColor,
                fontWeight: cell.isToday ? FontWeight.bold : FontWeight.w500,
              ),
            ),
            Text(
              lunarText,
              style: theme.textTheme.labelSmall?.copyWith(
                color: lunarHighlighted
                    ? scheme.primary
                    : baseColor.withValues(alpha: 0.7),
                fontWeight:
                    lunarHighlighted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            // Marker dot for days carrying an anniversary.
            SizedBox(
              height: 6,
              child: hasAnniversary
                  ? Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: scheme.tertiary,
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
