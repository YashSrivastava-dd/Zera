# FLUTTER_SETUP — ZERA mobile app

**Location:** `apps/mobile/`
**Last updated:** 2026-12-13 (Phase 1.3)

## Toolchain (verified)

| Tool | Version | Path / notes |
|------|---------|----------------|
| Flutter | 3.50.3 (stable) | `~/development/flutter` |
| Dart | 3.14.3 | Bundled with Flutter |
| Xcode | **Not installed** | Required for iOS Simulator builds |
| CocoaPods | **Not installed** | Required after Xcode |
| Android SDK | **Not installed** | Optional for Android debug builds |

### PATH (current shell)

```bash
export PATH="$HOME/development/flutter/bin:$PATH"
```

Add to your shell profile when convenient (manual step).

## Dependencies (direct)

| Package | Version (lockfile) |
|---------|------------------|
| flutter_riverpod | 3.5.0 |
| go_router | 17.5.0 |
| dio | 5.11.1 |
| flutter_lints | 6.0.0 (dev) |

`pubspec.lock` is committed.

## Architecture

```
lib/
  main.dart
  app/
    app.dart
    router/app_router.dart
  core/
    config/app_config.dart
    constants/app_constants.dart
    theme/app_theme.dart
    errors/app_bootstrap_error.dart
  shared/widgets/
  features/home/presentation/screens/home_screen.dart
```

Future modules (planner, AI, Jyotish, etc.) are **not** implemented in Phase 1.3.

## Local commands

```bash
cd apps/mobile
export PATH="$HOME/development/flutter/bin:$PATH"

flutter pub get
dart format lib test
flutter analyze
flutter test
```

### Run on device (after Xcode / Android setup)

```bash
flutter devices
flutter run -d <device_id>
```

## Build status (Phase 1.3)

| Target | Command | Result |
|--------|---------|--------|
| iOS Simulator | `flutter build ios --simulator` | **Failed** — “Application not configured for iOS” (full Xcode not installed) |
| Android debug | `flutter build apk --debug` | **Failed** — no Android SDK |
| Analyzer | `flutter analyze` | **Passed** (no issues) |
| Tests | `flutter test` | **Passed** (7 tests) |

## iOS setup (manual)

1. Install **Xcode** from the Mac App Store.
2. Run:
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```
3. Install CocoaPods (Homebrew recommended): `brew install cocoapods`
4. `cd apps/mobile/ios && pod install`
5. Open Simulator: `open -a Simulator`, then `flutter run`.

Physical iPhone: Apple Developer signing in Xcode (Runner → Signing & Capabilities); trust device on first connect.

## Known issues

- Flutter SDK cloned to `~/development/flutter` during 1.3 (not Homebrew).
- `flutter doctor`: Xcode incomplete; Android SDK missing.
- Flutter 3.50 deprecates `flutter/material.dart` in favor of `material_ui`; project uses MaterialApp per Phase 1.3 spec (`deprecated_member_use` ignored in `analysis_options.yaml` until Phase 2).

## Next phase

Phase **1.4** — local CI scripts (see [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md)).