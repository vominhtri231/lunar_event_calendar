# Development Roadmap

App: Vietnamese Lunar Anniversary (Flutter, Windows + Android).
Plan: `plans/260530-1628-lunar-anniversary-app/`.

## v1 Phases

| # | Phase | Status |
|---|-------|--------|
| 01 | Project & environment setup | ✅ Complete |
| 02 | Lunar engine + Drift storage | ✅ Complete |
| 03 | Calendar UI | ✅ Complete |
| 04 | Anniversary management | ✅ Complete |
| 05 | Notifications + config (Android) | ✅ Complete (code; on-device pending Android SDK) |
| 06 | Testing & polish | ✅ Complete |

Legend: ⬜ not started · 🟡 in progress · ✅ complete

**v1 status:** Feature-complete. `flutter analyze` clean; `flutter test` 29/29 pass.
Pending: install Android SDK / Visual Studio C++ to build & verify on-device (see development-setup.md).

## Milestones
- **M1 — Foundation:** project builds, deps resolve, docs seeded. (Phase 01)
- **M2 — Calendar:** lunar dates compute, seed, and render in a month grid. (Phases 02–03)
- **M3 — Anniversaries:** create/list/edit anniversaries, persisted locally. (Phase 04)
- **M4 — Reminders:** Android scheduled notifications with advance-days config. (Phase 05)
- **M5 — Quality:** algorithm verified vs external reference, tests green. (Phase 06)

## Deferred (post-v1)
- Desktop notifications (Windows/Linux).
- Can chi / zodiac (năm con giáp) labels, lunar→solar reverse search.
- Backup/export, theming polish, i18n (EN/VI).
