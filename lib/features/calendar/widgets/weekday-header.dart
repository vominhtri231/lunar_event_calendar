import 'package:flutter/material.dart';

import '../../../l10n/app-strings.dart';

/// Monday-first weekday labels, localized (Vietnamese: T2..CN; English: Mon..Sun).
class WeekdayHeader extends StatelessWidget {
  const WeekdayHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labels = AppStrings.of(context).weekdayLabels;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Center(
                child: Text(
                  labels[i],
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: i >= 5
                        ? theme.colorScheme.primary // weekend accent
                        : theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
