import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/database-providers.dart';
import '../../core/lunar/next-occurrence.dart';
import 'anniversary-repository.dart';
import 'models/anniversary-view.dart';

/// Stable key for a lunar (day, month, leap) — used to match anniversaries to
/// calendar days without resolving solar occurrences.
String lunarKey(int day, int month, bool isLeap) =>
    '$day-$month-${isLeap ? 'L' : 'N'}';

final anniversaryRepositoryProvider = Provider<AnniversaryRepository>((ref) {
  return AnniversaryRepository(ref.watch(appDatabaseProvider));
});

/// Anniversaries enriched with next occurrence, sorted soonest-first.
final anniversaryListProvider =
    StreamProvider.autoDispose<List<AnniversaryView>>((ref) {
  final repo = ref.watch(anniversaryRepositoryProvider);
  return repo.watchAll().map((rows) {
    final from = DateTime.now();
    final views = [
      for (final a in rows)
        AnniversaryView(
          anniversary: a,
          nextOccurrence: nextSolarOccurrence(
            lunarDay: a.lunarDay,
            lunarMonth: a.lunarMonth,
            isLeapMonth: a.isLeapMonth,
            from: from,
          ),
        ),
    ]..sort((x, y) => x.nextOccurrence.compareTo(y.nextOccurrence));
    return views;
  });
});

/// Set of lunar keys with at least one anniversary, for calendar day markers.
final anniversaryLunarKeysProvider = Provider.autoDispose<Set<String>>((ref) {
  final list = ref.watch(anniversaryListProvider).asData?.value ??
      const <AnniversaryView>[];
  return {
    for (final v in list)
      lunarKey(
        v.anniversary.lunarDay,
        v.anniversary.lunarMonth,
        v.anniversary.isLeapMonth,
      ),
  };
});
