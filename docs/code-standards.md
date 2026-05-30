# Code Standards

Principles: **YAGNI · KISS · DRY**.

## Files
- **< 200 lines** per file. Split widgets/logic when larger.
- **kebab-case** file names (`lunar-converter.dart`, `day-cell.dart`).
- One primary class/concern per file; descriptive names.

## Dart / Flutter
- `const` constructors wherever possible.
- No `print` in app code — use a logger or remove.
- Pure logic (lunar math, date calc) lives in `core/**` with **no Flutter imports** → unit-testable.
- No `DateTime.now()` inside pure functions — inject `now` so tests are deterministic.

## State management (Riverpod 3)
- Providers in the feature/module they serve.
- Prefer `Notifier`/`AsyncNotifier` for stateful controllers.
- Repositories exposed via providers; widgets depend on providers, not concrete classes.

## Database (Drift)
- Tables in `core/db/tables/`, DAOs in `core/db/`.
- Generated code (`*.g.dart`, `*.drift.dart`) excluded from analyzer.
- Regenerate: `dart run build_runner build --delete-conflicting-outputs`.

## Errors
- Wrap DB / notification / permission calls in try/catch; surface user-friendly states.
- Never swallow errors silently in app flow — log and degrade gracefully.

## Testing
- Pure modules: high coverage, verify lunar math against an **external reference** (not self-output).
- Widget smoke tests for screens; in-memory Drift for DB tests.

## Comments
- Explain *why*, not *what*. Document algorithm steps (Ho Ngoc Duc) with references.
