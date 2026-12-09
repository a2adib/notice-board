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
