# System Architecture

Offline-first Flutter app. Vietnamese lunar calendar + local anniversary reminders.
Targets: Android (min API 24), iOS (min 13.0), Web (Chrome), Windows desktop.
No network, no backend, no auth.

## Layered design

```
┌─────────────────────────────────────────────┐
│ UI (features/*/widgets, screens)            │
├─────────────────────────────────────────────┤
│ Riverpod providers (state + controllers)    │
├─────────────────────────────────────────────┤
│ Repositories (lunar, anniversary, settings) │
├──────────────┬──────────────────────────────┤
│ Drift DAOs   │ Lunar engine (pure Dart)      │
│ (SQLite)     │ Notification service (Android)│
└──────────────┴──────────────────────────────┘
```

## Modules (`lib/`)

| Path | Responsibility |
|------|----------------|
| `core/lunar/` | Ho Ngoc Duc solar↔lunar conversion (pure Dart, tz=7), `LunarDate`, next-occurrence, repository |
| `core/db/` | Drift database, tables (`lunar_months`, `anniversaries`, `app_settings`), DAOs, first-run seeder |
| `core/notifications/` | flutter_local_notifications service + reminder scheduler (Android-guarded) |
| `core/utils/` | shared helpers |
| `features/calendar/` | month grid, navigation, day detail |
| `features/anniversaries/` | CRUD list + add/edit form |
| `features/settings/` | notification config |

## Data flow: lunar calendar
`Ho Ngoc Duc algorithm` → seeds `lunar_months` table on first run → `LunarRepository` queries table
(falls back to live algorithm outside seeded range) → calendar UI pulls per month.

## Data flow: anniversary reminder
User stores lunar (day, month) → `nextSolarOccurrence()` computes upcoming solar date →
`ReminderScheduler` schedules notification `advanceDays` before, at configured time (Android) →
reschedules on app open / mutation.

## Key constraints
- Lunar conversions ALWAYS use `timeZone = 7` (Vietnam).
- Recurring lunar dates drift across solar years → schedule next occurrence, reschedule on open.
- Desktop notifications out of v1 scope; calls guarded by `Platform.isAndroid`.
