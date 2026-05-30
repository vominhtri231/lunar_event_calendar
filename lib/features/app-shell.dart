import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/db/seed-provider.dart';
import '../l10n/app-strings.dart';
import 'anniversaries/anniversaries-screen.dart';
import 'calendar/calendar-screen.dart';
import 'settings/settings-providers.dart';
import 'settings/settings-screen.dart';

/// Bottom-navigation shell. Gates the UI on first-run lunar seeding.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _index = 0;

  static const _screens = [
    CalendarScreen(),
    AnniversariesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final seed = ref.watch(databaseSeedProvider);
    // Keep reminders in sync with settings + anniversaries (no-op off Android).
    ref.watch(reminderSyncProvider);

    return seed.when(
      loading: () => const _SeedingScaffold(),
      error: (error, _) => _SeedingScaffold(error: error),
      data: (_) => Scaffold(
        body: IndexedStack(index: _index, children: _screens),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.calendar_month_outlined),
              selectedIcon: const Icon(Icons.calendar_month),
              label: s.navCalendar,
            ),
            NavigationDestination(
              icon: const Icon(Icons.celebration_outlined),
              selectedIcon: const Icon(Icons.celebration),
              label: s.navEvents,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings),
              label: s.navSettings,
            ),
          ],
        ),
      ),
    );
  }
}

/// Splash shown while the lunar table is being seeded (first launch only).
class _SeedingScaffold extends StatelessWidget {
  const _SeedingScaffold({this.error});
  final Object? error;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Scaffold(
      body: Center(
        child: error == null
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(s.preparingCalendar),
                ],
              )
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Text(s.initError(error!)),
              ),
      ),
    );
  }
}
