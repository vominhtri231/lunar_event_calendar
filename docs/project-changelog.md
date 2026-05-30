# Project Changelog

All notable changes to this project. Newest first.

## [Unreleased]

### Added
- Project bootstrapped: Flutter 3.44.0 (stable) app `lunar_calendar`, platforms windows + android.
- Dependencies: drift + drift_flutter, sqlite3_flutter_libs, path_provider, path,
  flutter_riverpod + riverpod_annotation, flutter_local_notifications, timezone, intl.
  Dev: drift_dev, build_runner, riverpod_generator, mocktail, flutter_lints.
- Analyzer configured to exclude generated code (`*.g.dart`, `*.drift.dart`).
- Seed docs: development-setup, system-architecture, code-standards, development-roadmap, changelog.
- `.gitignore` updated with standard Flutter ignores.

### Added — features
- **Lunar engine:** Ho Ngoc Duc solar↔lunar conversion (pure Dart, UTC+7), `LunarDate`,
  next-solar-occurrence with leap-month fallback + day-30 clamp. Verified vs Tết 2020-2025 and
  an exhaustive 1900-2100 daily round-trip (0 failures).
- **Storage:** Drift schema (`lunar_months`, `anniversaries`, `app_settings`) with DAOs;
  first-run seeder caches ~2,485 lunar months (1900-2100); repository pulls from cache with
  live-compute fallback.
- **Calendar UI:** Monday-first month grid (solar + lunar per day), navigation, today + mùng 1 /
  ngày rằm highlights, anniversary markers, day-detail sheet. Grid auto-fits desktop + mobile.
- **Anniversaries:** local CRUD (Drift), upcoming-first list, add/edit form, swipe-to-delete,
  next-occurrence countdown.
- **Notifications (Android):** flutter_local_notifications v21 scheduled reminders, advance-days
  config (global + per-anniversary), notification time, test action; auto-reschedule on changes;
  manifest permissions + boot receiver; core-library desugaring. Guarded off-Android.

### Testing
- 29 tests pass: lunar converter, seeder/repository (in-memory Drift), next-occurrence edge cases,
  reminder date-math, and widget smoke tests. `flutter analyze` clean.

### Platforms
- Android: `minSdk` pinned to **API 24** (Android 7.0, 2016) — ~10 years of devices.
- iOS: target added, `IPHONEOS_DEPLOYMENT_TARGET = 13.0` (iPhone 6s/2015+, ~11 years). Build needs macOS.
- Web: runnable via `flutter run -d chrome` (Drift wasm assets in `web/`).
- Notifications remain Android-only (no-op on iOS/web/desktop).

### Notes
- Android SDK installed at `%LOCALAPPDATA%\Android\Sdk`; Visual Studio (Desktop C++) and macOS
  not available here — Windows-desktop and iOS builds are deferred to the appropriate host.
  `flutter analyze` and `flutter test` work without them.
- Known v1 limitations: desktop notifications out of scope; leap-month anniversaries are marked on
  the calendar only in years that actually have that leap month (the scheduler still reminds via the
  regular month).
