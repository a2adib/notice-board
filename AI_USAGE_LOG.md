# AI Usage Log — Flutter Student Notice Board (`notice_board`)

This file transparently documents the actual user prompts and engineering decisions phase by phase during the development of the **10 Minute School Student Notice Board** technical assessment.

---

## Planning & Environment Discovery

### Prompt 1
- `/plan` invoked with the **Master Prompt — Flutter Student Notice Board Assessment**, requesting workspace inspection and a 6-phase Feature-First Clean Architecture implementation plan before writing application code.

### Key Actions & Engineering Decisions
- Inspected the environment, verified macOS `arm64`, Xcode, and iOS Simulator availability, and installed Flutter `3.50.1` (`Dart 3.14.0`).
- Produced the 6-phase Clean Architecture implementation plan covering strict layer isolation (`presentation` never imports `data`), generated Riverpod providers, Freezed + `json_serializable` models, Dio mock adapter, `SharedPreferences` read-state persistence, optimistic UI updates with deterministic rollback, bilingual (`en`/`bn`) localization, and Material 3 light/dark themes.

---

## Phase 1: Project Initialization & Clean Architecture Foundation

### Prompt 2
> `Now you can see their everything and notice-board inside has project name notice_board their you will implement the phase-1`

### What Was Implemented
1. **Brief & Repository Alignment:**
   - Inspected `Assessment Brief.pdf` (Pages 1–4 wireframes, states, Mock API contract, and the 5 starter notices `n_001`–`n_005`) and the initialized `notice-board` Git repository (`package:notice_board`, branch `dev`, remote `origin https://github.com/a2adib/notice-board.git`).
2. **Dependencies & Static Analysis:**
   - Configured required packages in `pubspec.yaml` (`flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`, `go_router`, `dio`, `freezed`, `freezed_annotation`, `json_serializable`, `json_annotation`, `easy_localization`, `shared_preferences`, `build_runner`, `material_ui`) and removed unused `cupertino_icons`.
   - Enabled strict Dart 3 type checking (`strict-casts`, `strict-inference`, `strict-raw-types`) in `analysis_options.yaml`.
3. **Feature-First Folder Skeleton & Core Modules:**
   - Scaffolded `lib/app/` (`app.dart`, `router/`, `theme/`, `localization/`), `lib/core/` (`constants/`, `errors/`, `extensions/`, `utils/`, `widgets/`), and `lib/features/notices/` (`data/`, `domain/`, `presentation/`).
   - Configured single-route generated `GoRouter` (`/` -> `NoticesScreen`), sealed Freezed `Failure` hierarchy, one-shot `DebugFailureSimulator` notifier, Material 3 palette baseline (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`), and bilingual (`en`/`bn`) `EasyLocalization` + `material_ui` `GlobalMaterialLocalizations.delegates`.
   - Added unit tests for `DebugFailureSimulator` and bilingual widget smoke tests for `NoticeBoardApp`.

---

## Phase 2: Models, Mock API, Repository & Persistence

### Prompt 3
> `start Phase 2`

### What Was Implemented
1. **Bilingual Seed Dataset (`assets/data/notices.json`):**
   - Preserved the exact 5 starter notices (`n_001`–`n_005`) from `Assessment Brief.pdf` (IDs, categories, English/Bangla titles and bodies, published times, and initial read flags) and authored 7 additional realistic Bangladeshi school/EdTech notices (`n_006`–`n_012`) across `classes`, `exams`, and `general` (`6` unread and `6` read initially).
2. **Pure Domain Layer (`lib/features/notices/domain/`):**
   - Created immutable Freezed entities (`Notice`, `NoticesFeed`), enums (`NoticeCategory`, `NoticeFilter`), sealed `Result<T>` (`Success` / `FailureResult`), `NoticeRepository` interface, single-responsibility use cases (`GetNoticesUseCase`, `MarkNoticeReadUseCase`, `MarkAllNoticesReadUseCase`), and generated domain providers (`notice_domain_providers.dart`) with zero `data/` or Flutter UI imports.
3. **Data Layer, Dio Mock Adapter & Local Persistence (`lib/features/notices/data/`):**
   - Built Freezed + `json_serializable` wire models (`NoticeModel`, `NoticesResponseModel`, `MarkReadResponseModel`, `MarkAllReadResponseModel`).
   - Implemented `MockNoticesHttpClientAdapter` (`HttpClientAdapter`) supporting `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, and `POST /notices/read-all`, with configurable delays (`5s` initial load, `500ms` normal requests), in-memory read-state retention, startup synchronization with `SharedPreferences`, and one-shot failure simulation that never mutates state on error.
   - Implemented `NoticeLocalDataSourceImpl` (`SharedPreferences`) and `NoticeRepositoryImpl`, ensuring local persistence writes occur **only after** successful remote operations and survive cold restarts (for both individual reads and mark-all-read).
   - Wired DI cleanly at the composition root (`lib/app/di/app_providers.dart` and `lib/main.dart`).
   - Added 9 comprehensive Phase 2 unit tests in `test/features/notices/data/notice_repository_and_mock_api_test.dart`.

---

## Phase 3: Riverpod State Management & Business Logic

### Prompt 4
> `Start the phase 3`

### What Was Implemented
1. **Immutable Presentation State & Rollback Events:**
   - Created Freezed `NoticesState` (`NoticesStatus`, canonical `notices`, `activeFilter`, `expandedNoticeId`, `pendingReadIds`, `isMarkingAllRead`, `isRefreshing`, `loadFailure`, `feedback`) and sealed Freezed `NoticeActionFeedback` (`markSingleReadFailed`, `markAllReadFailed` with monotonic `eventId` for deterministic snackbar delivery).
2. **`NoticesController` (`@Riverpod(keepAlive: true)`) & Concurrency Safeguards:**
   - Implemented initial loading, `retryLoad()`, deduplicated `refresh()` (reconciling any in-flight optimistic states), `selectFilter()` (`All` / `Unread`), single-accordion `onNoticeTapped()`, `retryMarkNoticeAsRead()`, `markAllAsRead()`, and `clearFeedback()`.
   - Optimistic individual and bulk updates capture exact prior states, update UI counts/read flags synchronously, guard against duplicate taps via `pendingReadIds` / `isMarkingAllRead`, protect against stale single-save rollbacks after bulk-save success via `_lastSucceededBulkEpoch`, and roll back affected items on failure.
3. **Fine-Grained Derived Selectors (`notices_selectors.dart`):**
   - Added `@riverpod` selectors (`unreadNoticesCountProvider`, `activeNoticeFilterProvider`, `canMarkAllReadProvider`, `visibleNoticesProvider`) using `.select(...)` to avoid unnecessary widget rebuilds and keep a newly expanded card readable in place while inside the `Unread` filter until collapsed or switched.
4. **Controller & Selector Unit Tests:**
   - Added 8 `Completer`-driven unit tests in `test/features/notices/presentation/providers/notices_controller_test.dart` verifying mid-flight optimistic states, rollbacks, retries, concurrency deduplication, filter edge cases, empty states, and error recovery.

---

## Phase 4: UI Implementation & Interactions

### Prompt 5
> `Start Phase 4`

### What Was Implemented
1. **Focused Single-Responsibility Presentation Widgets (`lib/features/notices/presentation/widgets/`):**
   - `UnreadCountBadge`: Animated AppBar count badge with localized English/Bangla numerals and screen-reader semantics.
   - `NoticeFilterBar`: Accessible `48dp` `All` / `Unread` filter pills plus quick 1-tap `EN/বাং` language and Light/Dark theme toggles.
   - `NoticeCategoryIcon` & `NoticeCard`: Visual unread vs. subdued read hierarchy (4dp primary accent bar, bold vs. subdued typography, `"New"` pill badge, category icons matching the wireframes, localized 12-hour timestamps, animated chevron, and smooth `AnimatedSize` in-place card expansion).
   - `NoticeSkeletonList`: Theme-aware pulsing skeleton placeholders visible across the 5-second initial loading demonstration.
   - `NoticesEmptyView` & `NoticesErrorView`: Pull-to-refresh-capable empty views (`"No notices yet"` and `"You're all caught up!"`) and user-friendly connection error view (`"Couldn't load notices"` + `"Retry"` button).
   - `PreferencesAndDebugSheet`: Display preferences modal with `kDebugMode`-gated one-shot failure simulation toggles (`Fail next load`, `Fail next individual save`, `Fail next mark-all-read save`).
2. **Theme Tokens & Main `NoticesScreen`:**
   - Added semantic `NoticeThemeColors` (`ThemeExtension`) and persisted `AppThemeMode` provider so widgets use zero hardcoded colors.
   - Wired `NoticesScreen` with `RefreshIndicator`, `ResponsiveCenter`, and `ref.listen` rollback snackbars (`"Couldn't mark as read"` / `"Couldn't mark all notices as read"` + `RETRY` action).
3. **Widget Interaction Tests:**
   - Added 5 end-to-end widget tests in `test/features/notices/presentation/screens/notices_screen_test.dart` covering the 5-second skeleton loading state, in-place expansion & single-accordion collapse, `Unread` filter + `Mark all read` caught-up flow, rollback snackbar `RETRY`, and Error/Empty states.

---

## Phase 5: Localization, Themes & Error Handling

### Prompt 6
> `Start phase 5`

### What Was Implemented
1. **Centralized Bilingual Typography (`lib/app/theme/app_typography.dart`):**
   - Created `AppTypography` with `letterSpacing: 0` (preventing broken OpenType Bangla conjunct shaping) and tuned `1.35`–`1.55` line heights so Bangla vowel signs/matras never clip, wired into `AppTheme.light` and `AppTheme.dark`.
   - Centralized dark snackbar surface in `AppColors` so zero raw hex colors exist outside `app_colors.dart` and `notice_theme_colors.dart`.
2. **Reactive `EasyLocalization` Context Subscriptions (`context.tr`) & Screen-Reader Semantics:**
   - Migrated all widget string lookups to `context.tr(...)` (`Localization.of(context)` `InheritedWidget` subscription) so live `EN` <-> `বাং` switching inside `GoRouter` updates `const` AppBar, cards, badges, empty views, and error views instantaneously while preserving expanded card state.
   - Added localized screen-reader `Semantics` hints on `NoticeCard` for unread/expand/collapse actions in both English and Bangla.
3. **Typed Failure-to-Localization Mapping (`lib/core/errors/failure_localization.dart`):**
   - Mapped `NetworkFailure`, `ServerFailure`, `CacheFailure`, and `UnexpectedFailure` to localized user-friendly error messages while guaranteeing raw exceptions never reach the UI.
4. **Localization, WCAG Contrast & Live-Toggle Tests:**
   - Added `test/core/localization_and_theme_test.dart` verifying 100% recursive key parity between `en.json` and `bn.json`, `FailureLocalizationExtension` coverage, `NoticeTimeFormatter` edge cases, WCAG AA (`>= 4.5:1`) contrast ratios for Light & Dark themes, and `AppThemeMode` persistence across restarts.
   - Added live English <-> Bangla and Light <-> Dark widget switching verification in `notices_screen_test.dart`.

---

## Phase 6: Final Testing, Visual Evidence, Documentation & Polishing

### Prompt 7
> `Start phase 6`

### What Was Implemented
1. **Extended Widget & Restart Persistence Test Coverage:**
   - Added widget tests for bulk `Mark all read` failure rollback + `RETRY` snackbar recovery, rapid double-tap deduplication on unread `NoticeCard`s, pull-to-refresh repository invocation, `PreferencesAndDebugSheet` one-shot failure switch toggling, and end-to-end UI cold-restart persistence over `SharedPreferences`.
2. **iOS Simulator Visual Evidence (`docs/screenshots/` & `docs/recordings/`):**
   - Enabled Flutter Swift Package Manager, built `Runner.app` for the `Dayframe Test iPhone` iOS Simulator, captured all 11 required UI state screenshots (`01_loading_skeleton.png` through `11_error_state_retry.png`), visually inspected every screenshot for layout/Bangla rendering fidelity, and recorded a continuous ~30-second H.264 walkthrough (`docs/recordings/notice_board_demo.mp4`).
3. **Comprehensive Documentation & Final Quality Gate:**
   - Authored the complete 15-section `README.md` covering setup, architecture, Mock API contracts, rollback testing guide, localization, architectural decisions, intentionally cut bonus features, and future roadmap.
   - Executed final `flutter pub get`, `dart run build_runner build`, `dart format .`, `flutter analyze`, and `flutter test`.

---

## Post-Phase 6: Micro-Detail UI Refinement (Shadows, Concentric Radii & Keylines)

### Prompt 8
> `Refine all small details and designs where small shadows and corners all need to be fix`

### What Was Implemented
1. **Multi-Layered Semantic Shadows (`NoticeThemeColors`):**
   - Added state-aware `cardShadows(isUnread:, isExpanded:)` and `pillShadows(isSelected:)` in `NoticeThemeColors` for both Light and Dark themes (ambient + primary cyan-tinted drop shadows on unread/expanded cards and active pills, subdued flat elevation on read cards).
2. **Concentric Corner Radii & Inset Unread Capsule (`NoticeCard`, `PreferencesAndDebugSheet`):**
   - Applied concentric corner radii (`16px` outer card -> `15px` inner `Material` ripple clip -> `12px` category icon & `12px` expanded body surface; `12px` segmented track with `4px` inset -> `8px` active pill) so ink splashes and inner fills never bleed into `1px` borders.
   - Inset the vertical unread indicator (`top: 18, bottom: 18, width: 3.5`) along the straight left edge so it never clips into the `16px` rounded corners.
3. **Strict `16px` Keyline Alignment, Pill Ripples & Halo Polish:**
   - Added a `1px` `AppBar` bottom divider, aligned AppBar actions/filter pills/cards to a unified `16px` horizontal grid, added clipped `StadiumBorder`/`CircleBorder` ripples on filter and toolbar pills, added double-ring halos to empty/error states, and re-verified `flutter analyze` (`No issues found!`) and all `38` automated tests.
