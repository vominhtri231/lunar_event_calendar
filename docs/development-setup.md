# Development Setup

## Toolchain status (as of bootstrap)

| Tool | Status | Needed for |
|------|--------|-----------|
| Flutter 3.44.0 stable / Dart 3.12.0 | ✅ Installed at `%USERPROFILE%\flutter` | analyze, test, codegen |
| Java (Corretto JDK 21) | ✅ Installed | Android Gradle builds |
| Android SDK | ❌ Not installed | building/running on Android |
| Visual Studio (Desktop C++) | ❌ Not installed | building/running Windows desktop |
| Windows Developer Mode | ❌ Off | Windows plugin symlinks |

## What works now (no extra toolchain)
- `flutter pub get`
- `dart run build_runner build` (Drift + Riverpod codegen)
- `flutter analyze`
- `flutter test` (pure-Dart + widget tests run on the Dart VM)

## To build / run on a device (later)

### Android
1. Install Android Studio → it installs the Android SDK + platform tools.
2. `flutter doctor --android-licenses` (accept all).
3. `flutter config --android-sdk <path>` if non-default.
4. `flutter run -d <device>` or `flutter build apk --debug`.

### Windows desktop
1. Install Visual Studio with the **"Desktop development with C++"** workload.
2. Enable **Developer Mode**: `start ms-settings:developers` (required for plugin symlinks).
3. `flutter run -d windows`.

## Common commands
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # regenerate Drift/Riverpod
flutter analyze
flutter test
```

> Flutter is on the user PATH (`%USERPROFILE%\flutter\bin`). New terminals pick it up automatically.
