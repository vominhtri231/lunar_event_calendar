import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app-database.dart';
import '../../l10n/app-strings.dart';
import 'anniversary-form.dart';
import 'anniversary-providers.dart';
import 'models/anniversary-view.dart';

/// Anniversaries tab: upcoming-first list with add / edit / delete.
class AnniversariesScreen extends ConsumerWidget {
  const AnniversariesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppStrings.of(context);
    final listAsync = ref.watch(anniversaryListProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.anniversariesTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: Text(s.add),
      ),
      body: listAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(s.genericError(e))),
        data: (views) => views.isEmpty
            ? const _EmptyState()
            : ListView.builder(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: views.length,
                itemBuilder: (context, i) => _AnniversaryTile(view: views[i]),
              ),
      ),
    );
  }
}

void _openForm(BuildContext context, {Anniversary? existing}) {
  Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => AnniversaryFormScreen(existing: existing),
  ));
}

class _AnniversaryTile extends ConsumerWidget {
  const _AnniversaryTile({required this.view});
  final AnniversaryView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppStrings.of(context);
    final a = view.anniversary;
    final lunar = s.anniversarySubtitle(a.lunarDay, a.lunarMonth, a.isLeapMonth);
    final days = view.daysUntil(DateTime.now());
    final countdown = days == 0
        ? s.today
        : days == 1
            ? s.tomorrow
            : s.daysLeft(days);

    return Dismissible(
      key: ValueKey(a.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: Theme.of(context).colorScheme.errorContainer,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete_outline),
      ),
      confirmDismiss: (_) => _confirmDelete(context, a.title),
      onDismissed: (_) => ref.read(anniversaryRepositoryProvider).delete(a.id),
      child: ListTile(
        title: Text(a.title),
        subtitle: Text('$lunar • ${s.solarLong(view.nextOccurrence)}'),
        trailing: Text(
          countdown,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        onTap: () => _openForm(context, existing: a),
      ),
    );
  }
}

Future<bool> _confirmDelete(BuildContext context, String title) async {
  final s = AppStrings.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(s.deleteEventTitle),
      content: Text(s.deleteEventMessage(title)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(s.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(s.delete),
        ),
      ],
    ),
  );
  return ok ?? false;
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.celebration_outlined, size: 48),
            const SizedBox(height: 12),
            Text(s.emptyAnniversaries, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
