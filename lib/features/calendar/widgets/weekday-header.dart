import 'package:flutter/material.dart';

/// Monday-first weekday labels (Vietnamese: T2..CN).
class WeekdayHeader extends StatelessWidget {
  const WeekdayHeader({super.key});

  static const _labels = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          for (var i = 0; i < _labels.length; i++)
            Expanded(
              child: Center(
                child: Text(
                  _labels[i],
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
