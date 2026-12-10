# Student Notice Board (`notice_board`)

A production-quality, single-screen **Student Notice Board** Flutter application built for the **10 Minute School — Junior Product Engineer (Flutter)** technical recruitment assessment.

---

## 1. Project Overview

**Student Notice Board** gives school students a calm, clear, and scannable single-screen feed of school updates (`Classes`, `Exams`, and `General`). Unread notices stand out immediately without relying on color alone, tapping any notice expands its full body **in place** while optimistically marking it read and decrementing the unread badge, failed saves roll back cleanly with a **Retry** snackbar, and confirmed read states survive cold application restarts.

### Visual Showcase (Captured on iPhone Simulator)

> **30-Second Screen Recording:** [`docs/recordings/notice_board_demo.mp4`](docs/recordings/notice_board_demo.mp4)

| Initial Skeleton Load (5s) | Loaded List (`All`, Light, EN) | Expanded In Place (Optimistic Read) |
| :---: | :---: | :---: |
| ![Loading Skeleton](docs/screenshots/01_loading_skeleton.png) | ![Loaded List](docs/screenshots/02_notices_list_light_en.png) | ![Expanded Notice](docs/screenshots/03_notice_expanded_in_place.png) |

| `Unread` Filter | Failed Save Rollback + `RETRY` | Bangla (`বাংলা`) Localization |
| :---: | :---: | :---: |
| ![Unread Filter](docs/screenshots/04_unread_filter.png) | ![Rollback Snackbar](docs/screenshots/05_save_failed_rollback_snackbar.png) | ![Bangla Localization](docs/screenshots/06_bangla_localization.png) |

| Dark Theme (`Material 3`) | Empty `Unread` ("Caught Up") | Empty Dataset ("No Notices") |
| :---: | :---: | :---: |
| ![Dark Theme](docs/screenshots/07_dark_theme.png) | ![All Caught Up](docs/screenshots/09_empty_unread_all_caught_up.png) | ![No Notices Yet](docs/screenshots/10_empty_no_notices.png) |

| Load Error + `Retry` | Display & One-Shot Debug Sheet |
| :---: | :---: |
| ![Error State](docs/screenshots/11_error_state_retry.png) | ![Debug Sheet](docs/screenshots/08_debug_failure_simulation_sheet.png) |

---

## 2. Features

- **Single-Screen Experience:** Strictly single-route (`GoRouter` `/`) with smooth in-place card expansion (`AnimatedSize` + `AnimatedRotation`) and single-accordion collapse—no separate detail screen.
- **Immediate Visual Hierarchy:** Unread cards combine a `4dp` primary accent bar, elevated card background, bold `w700` title, vibrant category icon container, and `"New"` (`নতুন`) pill badge so unread status is unmistakable even without color alone.
- **Optimistic Mark-as-Read & Bulk Mark-All-Read:** Synchronously updates read state and decrements the unread counter before the network request finishes, rolling back affected items deterministically with a localized **RETRY** snackbar if saving fails.
- **Concurrency & Duplicate-Tap Protection:** Prevents duplicate API calls on rapid repeated taps (`pendingReadIds`), overlapping bulk actions (`isMarkingAllRead`), concurrent pull-to-refresh requests (`_activeLoadFuture`), and out-of-order single-save failures after bulk-save completion (`_lastSucceededBulkEpoch`).
- **Offline Read-State Persistence:** Synchronizes `SharedPreferences` read states with the mock backend on startup (local overrides taking precedence over seed JSON flags) and persists writes strictly after `200 OK` server confirmation.
- **Bilingual Localization (`en` & `bn`):** 100% translated UI chrome via `easy_localization`, bilingual notice titles/bodies preserved in domain entities, and localized Bangla numerals (`০–৯`) and 12-hour timestamps.
- **Material 3 Light & Dark Themes:** Built around the assessment palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) with persisted `ThemeMode` and automated WCAG AA (`>= 4.5:1`) contrast verification.
- **All Functional States:** 5-second initial skeleton loading placeholders, pull-to-refresh, `"No notices yet"` empty state, `"You're all caught up!"` unread empty state, and `"Couldn't load notices"` error recovery state.
- **Development-Only Failure Simulator:** `kDebugMode`-gated one-shot toggles (**Fail next load**, **Fail next individual save**, **Fail next mark-all-read save**) that automatically reset after triggering once.

---

## 3. Technology Stack

| Layer / Concern | Package / Tool | Version |
| :--- | :--- | :--- |
| **SDK** | Flutter (Stable) / Dart 3 | Flutter `3.50.1` / Dart `3.14.0` |
| **UI System** | Material 3 (`material_ui`) | `^1.1.0` |
| **State Management & DI** | `flutter_riverpod` + `riverpod_annotation` + `riverpod_generator` | `^3.5.0` / `^4.0.8` / `^4.0.10` |
| **Navigation** | `go_router` | `^18.2.0` |
| **Networking & Mock Transport** | `dio` (custom `HttpClientAdapter`) | `^5.11.1` |
| **Immutable Models & JSON** | `freezed` + `freezed_annotation` + `json_serializable` | `^4.0.3` / `^3.1.0` / `^6.15.2` |
| **Localization** | `easy_localization` | `^3.0.8` |
| **Local Persistence** | `shared_preferences` | `^2.5.6` |
| **Code Generation & Linting** | `build_runner` + `flutter_lints` (strict casts/inference/raw-types) | `^2.17.1` / `^6.0.0` |
| **Testing** | `flutter_test` (unit, provider, widget, WCAG & JSON parity tests) | SDK |

---

## 4. Architecture Explanation

The project follows **Feature-First Clean Architecture** with strict unidirectional dependencies:

```mermaid
flowchart TD
    UI["Presentation Widgets & NoticesScreen"] --> CTRL["NoticesController & Derived Selectors (@riverpod)"]
    CTRL --> UC["Domain UseCases (GetNotices, MarkNoticeRead, MarkAllNoticesRead)"]
    UC --> REPO_IF["NoticeRepository Interface (Domain — Pure Dart)"]
    REPO_IMPL["NoticeRepositoryImpl (Data)"] -. "Bound at lib/app/di/" .-> REPO_IF
    REPO_IMPL --> REMOTE["NoticeRemoteDataSource (Dio)"]
    REPO_IMPL --> LOCAL["NoticeLocalDataSource (SharedPreferences)"]
    REMOTE --> ADAPTER["MockNoticesHttpClientAdapter (In-Memory Store + Delays)"]
    ADAPTER --> SEED["assets/data/notices.json (12 Bilingual Notices)"]
    ADAPTER --> SIM["DebugFailureSimulator (lib/core/utils/)"]
```

- **Domain Layer (`features/notices/domain/`):** Pure Dart entities (`Notice`, `NoticesFeed`, `NoticeCategory`, `NoticeFilter`), `NoticeRepository` interface, single-responsibility use cases, and abstract domain providers. Zero Flutter UI or data-layer imports.
- **Data Layer (`features/notices/data/`):** Freezed + `json_serializable` DTOs, `MockNoticesHttpClientAdapter`, `NoticeRemoteDataSourceImpl`, `NoticeLocalDataSourceImpl`, and `NoticeRepositoryImpl` (mapping technical exceptions to sealed domain `Failure` types inside `Result<T>`).
- **Presentation Layer (`features/notices/presentation/`):** Immutable Freezed `NoticesState`, `NoticesController`, `.select(...)` derived providers, `NoticesScreen`, and focused single-responsibility widgets. **Never imports the `data/` layer.**
- **Composition Root (`app/di/app_providers.dart`):** Binds concrete `Dio`, `SharedPreferences`, and `NoticeRepositoryImpl` instances to `noticeRepositoryProvider` via `ProviderScope(overrides: ...)`.

---

## 5. Folder Structure

```text
lib/
├── app/
│   ├── app.dart
│   ├── di/
│   │   └── app_providers.dart
│   ├── localization/
│   │   └── app_locales.dart
│   ├── router/
│   │   └── app_router.dart
│   └── theme/
│       ├── app_colors.dart
│       ├── app_spacing.dart
│       ├── app_theme.dart
│       ├── app_typography.dart
│       ├── notice_theme_colors.dart
│       └── theme_mode_provider.dart
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── errors/
│   │   ├── exceptions.dart
│   │   ├── failure_localization.dart
│   │   └── failures.dart
│   ├── extensions/
│   │   └── build_context_extensions.dart
│   ├── utils/
│   │   ├── debug_failure_simulator.dart
│   │   ├── notice_time_formatter.dart
│   │   └── result.dart
│   └── widgets/
│       └── responsive_center.dart
├── features/
│   └── notices/
│       ├── data/
│       │   ├── datasources/
│       │   │   ├── mock_notices_http_client_adapter.dart
│       │   │   ├── notice_local_datasource.dart
│       │   │   └── notice_remote_datasource.dart
│       │   ├── models/
│       │   │   ├── mark_all_read_response_model.dart
│       │   │   ├── mark_read_response_model.dart
│       │   │   ├── notice_model.dart
│       │   │   └── notices_response_model.dart
│       │   └── repositories/
│       │       └── notice_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   ├── notice.dart
│       │   │   ├── notice_category.dart
│       │   │   ├── notice_filter.dart
│       │   │   └── notices_feed.dart
│       │   ├── providers/
│       │   │   └── notice_domain_providers.dart
│       │   ├── repositories/
│       │   │   └── notice_repository.dart
│       │   └── usecases/
│       │       ├── get_notices_usecase.dart
│       │       ├── mark_all_notices_read_usecase.dart
│       │       └── mark_notice_read_usecase.dart
│       └── presentation/
│           ├── providers/
│           │   ├── notice_action_feedback.dart
│           │   ├── notices_controller.dart
│           │   ├── notices_selectors.dart
│           │   └── notices_state.dart
│           ├── screens/
│           │   └── notices_screen.dart
│           └── widgets/
│               ├── notice_card.dart
│               ├── notice_category_icon.dart
│               ├── notice_filter_bar.dart
│               ├── notice_skeleton_list.dart
│               ├── notices_empty_view.dart
│               ├── notices_error_view.dart
│               ├── preferences_and_debug_sheet.dart
│               └── unread_count_badge.dart
└── main.dart

assets/
├── data/
│   └── notices.json
└── translations/
    ├── bn.json
    └── en.json

docs/
├── recordings/
│   └── notice_board_demo.mp4
└── screenshots/
    └── 01_loading_skeleton.png ... 11_error_state_retry.png

test/
├── core/
│   ├── localization_and_theme_test.dart
│   └── utils/
│       └── debug_failure_simulator_test.dart
└── features/
    └── notices/
        ├── data/
        │   └── notice_repository_and_mock_api_test.dart
        └── presentation/
            ├── notices_app_smoke_test.dart
            ├── providers/
            │   └── notices_controller_test.dart
            └── screens/
                └── notices_screen_test.dart
```

---

## 6. Installation Instructions

1. **Prerequisites:**
   - Flutter stable SDK (`3.50.x+` with Dart `3.14.x+`).
   - Xcode (for iOS Simulator) or Android Studio (for Android Emulator).
   - If running on iOS Simulator without CocoaPods, enable Flutter's built-in Swift Package Manager:
     ```bash
     flutter config --enable-swift-package-manager
     ```

2. **Clone & Install Dependencies:**
   ```bash
   git clone https://github.com/a2adib/notice-board.git
   cd notice-board
   flutter pub get
   ```

---

## 7. How to Run the Application

```bash
# List connected devices / simulators
flutter devices

# Run on the active simulator or device
flutter run
```

Run quality checks and the full automated test suite:

```bash
dart format .
flutter analyze
flutter test --reporter expanded
```

---

## 8. How to Generate Code

Generated files (`*.g.dart` and `*.freezed.dart`) are committed so the project builds out of the box. After modifying `@freezed`, `@JsonSerializable`, or `@riverpod` classes, regenerate outputs with:

```bash
dart run build_runner build
```

---

## 9. Mock API Explanation

There is no external server or API key. Networking uses a real `Dio` client backed by `MockNoticesHttpClientAdapter` (`HttpClientAdapter`):

| Endpoint | Success Response (`200`) | Behavior |
| :--- | :--- | :--- |
| `GET /notices` | `{ "server_time": "2026-12-09T10:00:00Z", "notices": [...] }` | Returns all 12 bilingual notices. Uses a **5-second delay** on initial cold fetch to demonstrate skeleton loading, and **~500ms** on subsequent refreshes. |
| `GET /notices?filter=unread` | `{ "server_time": "...", "notices": [...] }` | Returns only notices with `is_read: false` (`~500ms` delay). |
| `POST /notices/{id}/read` | `{ "id": "n_001", "is_read": true }` | Marks one notice as read in the mock server's memory (`~500ms` delay). |
| `POST /notices/read-all` | `{ "updated": 6 }` | Marks all currently unread notices as read in memory and returns the updated count (`~500ms` delay). |

- **Startup Synchronization:** On first request, the mock store loads `assets/data/notices.json` (the 5 exact starter notices `n_001`–`n_005` from the brief + 7 realistic school notices `n_006`–`n_012`) and overlays `SharedPreferences` persisted read states so local changes take precedence over seed `is_read` flags.
- **No Random Failures:** Failures happen deterministically only when armed via the one-shot Developer Failure Simulator.

---

## 10. How to Test Error and Rollback Scenarios

In debug builds (`kDebugMode`), tap the **tune icon** (`Icons.tune_rounded`) at the top-right of the AppBar to open **Display Preferences**, where a subtle **Developer Failure Simulation (One-Shot)** section appears at the bottom (an error dot appears on the icon whenever any flag is armed):

1. **Error Screen & Retry (`Fail next load`):**
   - Enable **Fail next load** and close the sheet.
   - Pull down on the notice list to refresh.
   - After `~500ms`, the `"Couldn't load notices"` Error screen appears and the failure flag automatically resets to `OFF`.
   - Tap **Retry** to reload the notice list cleanly.
2. **Individual Optimistic Rollback (`Fail next individual save`):**
   - Enable **Fail next individual save** and close the sheet.
   - Tap any unread notice (with a `"New"` badge).
   - Observe the card expand immediately, `"New"` disappear immediately, and the unread count badge decrement immediately.
   - After `~500ms`, the mock `POST` fails (`500`): the card smoothly rolls back to unread (`"New"` reappears, unread count increments back), local storage remains untouched, and a floating snackbar (`"Couldn't mark as read"`) offers **`RETRY`**.
   - Tap **`RETRY`** on the snackbar to persist the read state successfully.
3. **Bulk Mark-All-Read Rollback (`Fail next mark-all-read save`):**
   - Enable **Fail next mark-all-read save** and close the sheet.
   - Tap **Mark all read** in the AppBar.
   - All unread cards optimistically flip to read and the unread count clears to `0`.
   - After `~500ms`, all previously unread cards roll back to unread (while cards that were already confirmed read remain read!) and a snackbar offers **`RETRY`**.

---

## 11. Localization Instructions

- Translation files live in [`assets/translations/en.json`](assets/translations/en.json) and [`assets/translations/bn.json`](assets/translations/bn.json).
- Switch languages live at any time using either:
  - The 1-tap **`বাং` / `EN`** pill button in the filter bar, or
  - The **Language** segmented control (`English` / `বাংলা`) inside **Display Preferences**.
- **Adding Keys:** Add matching keys to both `en.json` and `bn.json` and read them in widgets via `context.tr('your.key')`. An automated unit test in `test/core/localization_and_theme_test.dart` enforces 100% recursive key parity and non-empty strings across both JSON files.

---

## 12. Key Architectural Decisions

1. **Custom Dio `HttpClientAdapter` Over Plain Fake Repository:** Implementing `HttpClientAdapter` exercises the real `Dio` request/response pipeline (URL encoding, query parameters, JSON decoding, status codes, and `DioException` mapping) while keeping the mock server completely independent of UI and zero-dependency.
2. **Explicit Freezed `NoticesState` Instead of Throwing Inside Riverpod 3 `AsyncNotifier.build()`:** Riverpod 3.5's `ProviderContainer.defaultRetry` automatically retries failed `AsyncNotifier` builds on an exponential timer, which would undermine a deterministic one-shot `"Fail next load -> show Error screen -> wait for user Retry"` demonstration. Modeling `NoticesStatus` explicitly inside `NoticesState` makes loading, error, and retry transitions 100% deterministic.
3. **Composition-Root DI (`lib/app/di/`) Preserving Pure Layer Boundaries:** Defining `noticeRepositoryProvider` in `domain/providers/` and binding `NoticeRepositoryImpl` in `app/di/app_providers.dart` ensures `grep -rn "features/notices/data" lib/features/notices/presentation lib/features/notices/domain` yields **0 matches**.
4. **UX-Safe In-Place Expansion Inside the `Unread` Filter:** When a student is viewing the `Unread` filter and taps an unread card, `visibleNoticesProvider` keeps that `expandedNoticeId` visible in place while it is expanded (even though `isRead` flips to `true` and the unread badge decrements immediately) so the card never vanishes out from under the student's finger before they read its body. Collapsing it, tapping another card, switching filters, or marking all read removes it cleanly.
5. **`O(1)` `Stack` + `Positioned` Left Accent Bar Instead of `IntrinsicHeight`:** Avoids `O(N^2)` intrinsic layout passes inside `ListView.separated` and prevents `RenderFlex` height clamping while `AnimatedSize` expands/collapses notice bodies.
6. **`context.tr(...)` Subscription & Zero `letterSpacing` Bilingual Typography:** Calling `context.tr(...)` subscribes widgets via `Localization.of(context)` so `const` subtrees under `GoRouter` rebuild immediately on locale switch, and `AppTypography` enforces `letterSpacing: 0` with `1.35–1.55` line height so Bangla OpenType conjuncts and vowel matras render cleanly without clipping.

---

## 13. Features Intentionally Cut or Not Implemented

Following the assessment brief's guidance (*"Finishing the core well beats starting everything"*), the optional bonus items on Page 3 of the brief were intentionally omitted to keep the UX focused and avoid speculative complexity:

- **Category Filter Chips (`Classes`, `Exams`, `General`):** Intentionally scoped strictly to the required `All` and `Unread` filters so primary read/unread triage remains effortless on narrow mobile viewports.
- **Swipe-to-Mark-Read / Unread with Undo:** Omitted because single-tap in-place expansion already marks notices read optimistically, and accidental horizontal swipe gestures can conflict with vertical scrolling and pull-to-refresh.
- **Attachment Link Chips:** None of the starter notices contain attachment URLs, so schema fields were kept strictly aligned with the specified JSON contract.

---

## 14. What Could Be Improved With More Development Time

- **Offline-First SQLite (`Drift`) Cache & Sync Queue:** Replace `SharedPreferences` boolean map storage with a local relational table caching full notice payloads for instant offline cold starts, paired with ETag/cursor incremental sync.
- **Cursor-Based Pagination & Date Grouping:** Group notices into sticky date headers (*Today*, *Yesterday*, *Earlier This Week*) and paginate `GET /notices?cursor=...` for multi-semester notice histories.
- **Bilingual Search & Category Filtering:** Debounced client/server search matching across both English and Bangla titles/bodies regardless of active UI locale.
- **Push Notification Deep-Linking:** Handle FCM payloads (`/?expand=n_006`) via `GoRouter` query parameters to scroll to and expand a newly published urgent exam notice in place.
- **Golden Regression Suite:** Automated multi-theme (`Light`/`Dark`), multi-locale (`en`/`bn`), and large accessibility text-scale (`1.3x`) golden snapshot tests in CI.

---

## 15. AI Usage Log

AI assistance was used transparently throughout planning, phased implementation, testing, and verification. Every actual user prompt and phase-by-phase engineering decision is recorded in [**`AI_USAGE_LOG.md`**](AI_USAGE_LOG.md):

1. **Prompt 1 (`/plan` + Master Prompt):** Workspace inspection and 6-phase Clean Architecture implementation plan.
2. **Prompt 2 (`Phase 1`):** Repository alignment in `notice-board`, strict Dart 3 linter configuration, dependencies, and Feature-First architectural foundation.
3. **Prompt 3 (`Phase 2`):** 12 bilingual notices dataset, pure domain entities/use cases, Freezed + `json_serializable` DTOs, Dio `MockNoticesHttpClientAdapter`, and `SharedPreferences` persistence.
4. **Prompt 4 (`Phase 3`):** Riverpod `NoticesController`, `.select(...)` derived providers, optimistic updates, deterministic rollback, and concurrency protection.
5. **Prompt 5 (`Phase 4`):** Polished single-screen Notice Board UI, in-place animations, skeleton/empty/error states, rollback snackbars, and `kDebugMode` one-shot failure simulation controls.
6. **Prompt 6 (`Phase 5`):** Centralized bilingual `AppTypography`, reactive `context.tr(...)` localization, WCAG AA theme contrast verification, and typed failure-to-localization mapping.
7. **Prompt 7 (`Phase 6`):** Extended edge-case widget tests, real iPhone Simulator screenshots & 30-second screen recording capture, comprehensive `README.md`, and final static analysis & test verification.
