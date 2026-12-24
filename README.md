# RootLearn – Stocks

Education-only stock-market learning app for complete beginners. India-first conventions, English UI, synthetic data only. Package id: `com.rootlearn.stocks`.

This repository currently contains milestones **M0 (setup)**, **M1 (foundation)**, **M2 (Firebase Analytics + Crashlytics)**, **M3 (shared components gallery)**, **M4 (market engine and chart renderer)**, **M5 (drill engine and lesson runner)**, **M6 (M3 vertical slice)** and **M7 (onboarding, placement, chapter map and the M1 slice)**. Later milestones add the rest of the product.

## What is in this build

- Dark theme assembled from Design System v1 tokens (`assets/tokens/design_tokens.json` → `lib/core/theme/`).
- Bundled Outfit, Inter and JetBrains Mono. Inter is the fallback for ₹ and ▲▼.
- `go_router` table with the Learn / Daily / Replay / Profile shell, matching the approved tab bar.
- Typed config with compile-time defaults → bundled JSON → optional remote manifest (flag off) → `--dart-define-from-file`.
- Drift schema for progress, attempts, review vault, streaks, settings, install id, ads frequency and consent.
- Connectivity gate overlay. Default policy is `required`. Offline copy: “RootLearn – Stocks needs an internet connection to continue. Your progress is saved.”
- Provider-independent ads, analytics and crash interfaces. Ads use a no-op adapter only. Analytics and crash use Firebase when native config is present, otherwise no-op adapters.
- Settings switches for “Share anonymous usage data” and “Send crash reports”.
- Debug component gallery at `/dev/gallery` with buttons, chrome, module and lesson rows, progress, sheets, dialogs, toasts, answer feedback, the completion badge, and loading, empty, error, disabled and success states.
- Phone, tablet and foldable layout rules: bottom tab bar on compact widths, navigation rail from 840 dp, content max widths, and hinge-aware padding.
- Pure-Dart market engine: seeded xoshiro128**, GBM and Ornstein–Uhlenbeck regimes, curriculum candlestick injection, NSE-shaped volume, and exact multi-timeframe aggregation. Parameters come from `MarketSimulationConfig`.
- Native chart renderer with candle, volume and indicator panes, prototype draw-in and morph, and a stop-loss handle that can travel the price range.
- Chart drill at `/dev/chart-drill`, matching the prototype timeframe and predict flow.
- JSON lesson models with validation, all four M3 lessons, and a lesson runner with the prototype cards for candle anatomy, momentum, reversals and context.
- Drill shell for TAP_PART, CHOICE, TAP_CANDLE and TAP_CHART, prototype correct/incorrect feedback, Drift progress saving, and mid-lesson restore after the app is killed or backgrounded.
- Lesson analytics: `lesson_started`, `lesson_completed`, `lesson_exited` and `drill_answered`.
- The M3 module list, optional 6-question mastery check (pass at 5/6), completion screen, and Home. A mastery pass marks the module `Completed · Mastered`. Skipping or failing still leaves a finished module `Completed`.
- Mastery analytics: `mastery_started`, `mastery_finished` and `module_completed`.
- First run: disclaimer and 18+ note, daily goal, then the prototype Welcome screen. Funnel events: `onboarding_step_viewed` and `onboarding_completed`.
- Optional 12-drill placement. It only suggests a start. Every chapter stays open, and the check can be skipped or retaken from Profile.
- The full chapter map, with M1 and M3 playable. Other chapters open their lesson lists.
- M1 Stock Market Basics: 12 lessons, CONCEPT_SORT, CHARGES_CALCULATOR, CORPORATE_ACTION_SIM and PREDICT_REPLAY, plus an optional 10-question mastery check that passes at 8/10.

Screens that are not built yet are honest “coming in a later milestone” routes.

The Learn tab opens the chapter list. Home greets with “Welcome”. No sample name is shown.

## Architecture

```
lib/app/                 bootstrap, MaterialApp, Riverpod bindings
lib/core/config/         loader and environment defines
lib/core/theme/          RLColors, RLTypography, RLSpacing, RLRadii, RLShadows, RLMotion, RLChartTheme
lib/core/router/         go_router table and tab shell
lib/core/persistence/    Drift database
lib/core/connectivity/   probe + gate
lib/core/monetization/   AdService + AdPolicy + NoOpAdService
lib/core/analytics/      taxonomy, pipeline, Firebase + no-op adapters
lib/core/crash/          CrashReporter, scrubber, Firebase + no-op adapters
lib/ui/                  shared components
lib/features/            feature folders (presentation / application / domain / data)
packages/                pure-Dart engines and content_schema (workspace, no melos)
```

Business code depends on `AdService`, `AnalyticsService` and `CrashReporter`. Only `lib/app/providers.dart` and `**/adapters/` may import Firebase.

## Token and config rules

- Widgets read colours, type, spacing, radii, shadows, motion and chart styling from theme extensions (`context.rlColors`, `context.rlText`, …) or the `RL*` token classes.
- Do not put `Color(0x…)`, `Colors.*`, raw `fontSize`, numeric `EdgeInsets` or `Duration(...)` in `lib/features`, `lib/ui`, `lib/charts` or `lib/drills`.
- Shared business rules live in config classes, not in screens.
- CI runs `dart run tool/hardcoded_value_check.dart`.

Config layers, later wins field by field:

1. `AppConfig.defaults()`
2. `assets/config/*.json`
3. Remote manifest (off)
4. `config/env/<env>.json` via `--dart-define-from-file`

Invalid values are recorded and replaced with the previous valid layer.

## Run from a fresh clone

Use **Flutter 3.50.4** (Dart 3.14.4). Confirm with `flutter --version`.

```bash
git clone https://github.com/rkgn/rootlearn_stocks.git
cd rootlearn_stocks
flutter pub get
```

Drift’s generated file `lib/core/persistence/app_database.g.dart` is committed, so a normal run does not need codegen. After changing Drift tables, regenerate with:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Android emulator

1. Start an emulator from Android Studio, or `flutter emulators --launch <emulator_id>`.
2. Confirm it is visible: `flutter devices`.
3. Run the app:

```bash
flutter run -d <android-device-id> --dart-define-from-file=config/env/dev.json
```

The connectivity gate requires a working network on the emulator. If the gate stays up, check that the emulator can reach the internet, then tap Retry.

### iOS simulator

iOS builds need macOS and Xcode. This Linux environment cannot launch a simulator.

```bash
open -a Simulator
flutter devices
flutter run -d <ios-simulator-id> --dart-define-from-file=config/env/dev.json
```

### Firebase stays inactive without config files

`config/env/dev.json` sets `FIREBASE_ENABLED=false`. The repo also ships without `android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist`. In that state the app builds and runs, and analytics and crash reporting use the no-op adapters. Do not add those files unless you intend to turn Firebase on. See **Add Firebase (owner)** below.

### Dev gallery routes

Launch with `config/env/dev.json`. That file sets `DEBUG_GALLERY=true`, which registers the debug routes. `staging.json` and `prod.json` leave them off.

There is no tab-bar button for these screens. After a debug launch, open:

- Component gallery: `/dev/gallery`
- Chart drill: `/dev/chart-drill`

`flutter run --route=/dev/gallery` is not enough on its own, because the router starts at `/learn`. Open the path from the running debug session, for example with the Flutter DevTools debugger, or by navigating the running app to that route.

M1 lesson 1 is `/lesson/m1-l1`. M3 lesson 1 is `/lesson/m3-l1`.

## M4 performance notes

Measured on this Linux cloud host, not on a budget Android phone:

- Generating 300 one-minute candles took **153 µs** in the package test (the spec budget is under 4 ms on a Snapdragon 695 estimate).
- Thirty chart widget-test pumps, including framework overhead, averaged **2.18–3.07 ms** across runs. Those numbers are not GPU frame times. The product target remains under 12 ms of chart work per frame on a budget phone, which this environment cannot measure.

```bash
flutter analyze
flutter test
dart run tool/hardcoded_value_check.dart
flutter build apk --debug --dart-define-from-file=config/env/dev.json
```

iOS is built on Codemagic (`codemagic.yaml`): `flutter build ios --no-codesign`. This Linux environment has no macOS runner, so the iOS binary is produced by that Codemagic job rather than locally.

## Add Firebase (owner)

The app builds and runs without Firebase files. Until they exist, analytics and crash reporting use the no-op adapters.

1. Create a Firebase project and add Android app `com.rootlearn.stocks` and iOS app `com.rootlearn.stocks`.
2. From the repo root, with the FlutterFire CLI installed:

```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=<your-project-id> --platforms=android,ios --android-package-name=com.rootlearn.stocks --ios-bundle-id=com.rootlearn.stocks
```

3. Confirm these files exist (do not commit secrets beyond the public app ids Firebase already puts in them):
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
   - `lib/firebase_options.dart` (optional; native files are enough for mobile)
4. Build with Firebase enabled:

```bash
flutter run --dart-define-from-file=config/env/staging.json
```

`staging.json` and `prod.json` set `FIREBASE_ENABLED=true`. `dev.json` keeps it false so local runs stay on the no-op adapters.

Advertising ID collection is off (`google_analytics_adid_collection_enabled=false`, `AD_ID` permission removed). Analytics never receives names, emails, phone numbers, location or free text. The install id is a random UUID.

### Play Data safety (draft)

- App activity / app interactions: collected, not linked to identity, encrypted in transit, users can opt out.
- Crash logs and diagnostics: collected, not linked to identity, users can opt out.
- Device or other IDs: anonymous install id only. Advertising ID is not collected.
- No location, contacts, financial info or personal info.

### Apple privacy label and PrivacyInfo.xcprivacy (draft)

- Usage Data → Product Interaction (analytics, not linked, not tracking).
- Diagnostics → Crash Data (not linked, not tracking).
- Identifiers → Device ID for the anonymous install id (not the advertising identifier).
- `NSPrivacyTracking` is false. Tracking domains are empty.
- Required-reason APIs declared: UserDefaults, file timestamps, disk space, boot time.

## What’s next

- **M8** Remaining Phase 1 drill types and content for M2 and M4–M8.
- **M9** Fundamentals and risk, M9–M11.
- **M10** Daily, Review Vault, streaks, full Profile.
- **M11** Phase 2, Replay, Decode the Tip.
- **M12** Non-AdMob ads adapter (provider still to be chosen).
- **M13** Hardening and launch.
