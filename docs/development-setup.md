# Development Setup

## Toolchain status (as of bootstrap)

| Tool | Status | Needed for |
|------|--------|-----------|
| Flutter 3.44.0 stable / Dart 3.12.0 | ✅ Installed at `%USERPROFILE%\flutter` | analyze, test, codegen |
| Java (Corretto JDK 21) | ✅ Installed | Android Gradle builds |
| Android SDK (cmdline-tools, platform-tools, platform-36, build-tools 36) | ✅ Installed at `%LOCALAPPDATA%\Android\Sdk` | building/running on Android |
| Web (Chrome) | ✅ Works (`flutter run -d chrome`) | browser preview |
| iOS target | ✅ Configured (deployment target 13.0) | **build needs macOS + Xcode** |
| Visual Studio (Desktop C++) | ❌ Not installed | building/running Windows desktop |
| Windows Developer Mode | ❌ Off | Windows plugin symlinks |

## What works now (no extra toolchain)
- `flutter pub get`
- `dart run build_runner build` (Drift + Riverpod codegen)
- `flutter analyze`
- `flutter test` (pure-Dart + widget tests run on the Dart VM)

## To build / run on a device (later)

### Android — DONE (SDK installed without Android Studio / admin)
The SDK lives at `%LOCALAPPDATA%\Android\Sdk` (cmdline-tools → `latest`, platform-tools,
platforms;android-36, build-tools;36.0.0). User env vars `ANDROID_HOME` / `ANDROID_SDK_ROOT`
are set and `platform-tools` is on PATH. `flutter doctor` shows Android toolchain ✅.

To run on a physical device:
1. On the phone: enable Developer Options (tap Build/OS version 7×) → turn on **USB debugging**
   (Xiaomi/HyperOS also needs **Install via USB**), connect USB (MTP), and tap **Allow** on the
   "Allow USB debugging?" prompt.
2. `adb devices` should list it as `device` (not `unauthorized`).
3. `flutter run -d <serial>` — first build auto-installs NDK + CMake via Gradle (slow once).

### iOS — configured, but CANNOT be built on Windows
The `ios/` platform is scaffolded with `IPHONEOS_DEPLOYMENT_TARGET = 13.0` (covers iPhone 6s
/ 2015 and newer — ~11 years; 13.0 is also the floor required by flutter_local_notifications v21).
Building/running iOS requires **macOS + Xcode + CocoaPods** (or a macOS CI runner such as
GitHub Actions `macos-latest` / Codemagic). On a Mac: `flutter pub get` → `cd ios && pod install`
→ `flutter run -d <ios-device>` (or `flutter build ipa`).

> Notifications stay **Android-only** for now (no-op on iOS). Enabling iOS reminders later needs
> `DarwinInitializationSettings` in the notification service + `UNUserNotificationCenter` delegate
> wiring in `ios/Runner/AppDelegate.swift`.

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
