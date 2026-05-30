import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app-database.dart';
import '../../core/utils/date-format.dart';
import 'anniversary-form.dart';
import 'anniversary-providers.dart';
import 'models/anniversary-view.dart';

/// Anniversaries tab: upcoming-first list with add / edit / delete.
class AnniversariesScreen extends ConsumerWidget {
  const AnniversariesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = ref.watch(anniversaryListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sự kiện & Kỷ niệm')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Thêm'),
      ),
      body: listAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Lỗi: $e')),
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
    final a = view.anniversary;
    final leap = a.isLeapMonth ? 'n' : '';
    final lunar = '${a.lunarDay}/${a.lunarMonth}$leap ÂL';
    final days = view.daysUntil(DateTime.now());
    final countdown = days == 0
        ? 'Hôm nay'
        : days == 1
            ? 'Ngày mai'
            : 'còn $days ngày';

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
      onDismissed: (_) =>
          ref.read(anniversaryRepositoryProvider).delete(a.id),
      child: ListTile(
        title: Text(a.title),
        subtitle: Text('$lunar • ${formatSolarLong(view.nextOccurrence)}'),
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
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Xoá sự kiện?'),
      content: Text('Xoá "$title" khỏi danh sách?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Huỷ'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Xoá'),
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
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.celebration_outlined, size: 48),
            SizedBox(height: 12),
            Text(
              'Chưa có sự kiện nào.\nNhấn "Thêm" để lưu ngày giỗ, sinh nhật âm lịch...',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
