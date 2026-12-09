import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/app.dart';
import 'package:notice_board/app/di/app_providers.dart';
import 'package:notice_board/app/localization/app_locales.dart';
import 'package:notice_board/core/errors/failures.dart';
import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Loads real `assets/translations/*.json` files once in `setUpAll` so
/// `EasyLocalization` resolves synchronously inside `FakeAsync` widget tests.
class PreloadedTranslationsAssetLoader extends AssetLoader {
  const PreloadedTranslationsAssetLoader(this._translationsByLang);

  final Map<String, Map<String, dynamic>> _translationsByLang;

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    return _translationsByLang[locale.languageCode] ??
        _translationsByLang['en']!;
  }
}

class WidgetTestNoticeRepository implements NoticeRepository {
  WidgetTestNoticeRepository({
    List<Notice>? notices,
    this.loadDelay = Duration.zero,
    this.saveDelay = Duration.zero,
    this.failNextLoad = false,
    this.failNextSingleSave = false,
    this.failNextBulkSave = false,
  }) : _notices = List<Notice>.of(notices ?? _sampleNotices);

  final List<Notice> _notices;
  Duration loadDelay;
  Duration saveDelay;
  bool failNextLoad;
  bool failNextSingleSave;
  bool failNextBulkSave;

  int getNoticesCalls = 0;
  int markSingleCalls = 0;
  int markAllCalls = 0;

  static const List<Notice> _sampleNotices = <Notice>[
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
      bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
      publishedAt: '09:45:00',
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Classes will be off on Monday for the national holiday.',
      bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
    Notice(
      id: 'n_003',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 starts tomorrow at 10 AM.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে।',
      publishedAt: '16:00:01',
      isRead: false,
    ),
  ];

  @override
  Future<Result<NoticesFeed>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    getNoticesCalls++;
    if (loadDelay > Duration.zero) {
      await Future<void>.delayed(loadDelay);
    }
    if (failNextLoad) {
      failNextLoad = false;
      return const FailureResult<NoticesFeed>(Failure.network());
    }
    final list = filter == NoticeFilter.unread
        ? _notices.where((n) => !n.isRead).toList(growable: false)
        : List<Notice>.unmodifiable(_notices);
    return Success<NoticesFeed>(
      NoticesFeed(serverTime: DateTime.utc(2026, 12, 9), notices: list),
    );
  }

  @override
  Future<Result<void>> markNoticeAsRead(String noticeId) async {
    markSingleCalls++;
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    if (failNextSingleSave) {
      failNextSingleSave = false;
      return const FailureResult<void>(Failure.server());
    }
    final index = _notices.indexWhere((n) => n.id == noticeId);
    if (index != -1) {
      _notices[index] = _notices[index].copyWith(isRead: true);
    }
    return const Success<void>(null);
  }

  @override
  Future<Result<int>> markAllNoticesAsRead() async {
    markAllCalls++;
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    if (failNextBulkSave) {
      failNextBulkSave = false;
      return const FailureResult<int>(Failure.server());
    }
    var updated = 0;
    for (var i = 0; i < _notices.length; i++) {
      if (!_notices[i].isRead) {
        _notices[i] = _notices[i].copyWith(isRead: true);
        updated++;
      }
    }
    return Success<int>(updated);
  }
}

void main() {
  late SharedPreferences prefs;
  late PreloadedTranslationsAssetLoader assetLoader;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    EasyLocalization.logger.enableBuildModes = const [];
    await EasyLocalization.ensureInitialized();
    prefs = await SharedPreferences.getInstance();

    final enMap = jsonDecode(
      await File('assets/translations/en.json').readAsString(),
    ) as Map<String, dynamic>;
    final bnMap = jsonDecode(
      await File('assets/translations/bn.json').readAsString(),
    ) as Map<String, dynamic>;
    assetLoader = PreloadedTranslationsAssetLoader(
      <String, Map<String, dynamic>>{'en': enMap, 'bn': bnMap},
    );
  });

  Widget buildTestApp({
    required WidgetTestNoticeRepository repository,
    Locale startLocale = AppLocales.english,
  }) {
    return EasyLocalization(
      supportedLocales: AppLocales.supportedLocales,
      path: AppLocales.translationsPath,
      fallbackLocale: AppLocales.fallbackLocale,
      startLocale: startLocale,
      useOnlyLangCode: true,
      assetLoader: assetLoader,
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWithValue(repository),
        ],
        child: const NoticeBoardApp(),
      ),
    );
  }

  group('Phase 4 — NoticesScreen UI & Interactions', () {
    testWidgets(
      'keeps skeleton placeholders visible during 5-second initial loading delay',
      (tester) async {
        final repo = WidgetTestNoticeRepository(
          loadDelay: const Duration(seconds: 5),
        );

        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();

        expect(
          find.byKey(const ValueKey<String>('notice_skeleton_list')),
          findsOneWidget,
        );

        // At 4 seconds, skeletons must STILL be visible.
        await tester.pump(const Duration(seconds: 4));
        expect(
          find.byKey(const ValueKey<String>('notice_skeleton_list')),
          findsOneWidget,
        );

        // Completing the 5th second transitions to the notice list.
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('notice_skeleton_list')),
          findsNothing,
        );
        expect(find.text('Class rescheduled'), findsOneWidget);
      },
    );

    testWidgets(
      'expands unread notice in place, decrements badge immediately, and collapses previous card when opening another',
      (tester) async {
        final repo = WidgetTestNoticeRepository();
        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();
        await tester.pumpAndSettle();

        // Initial unread count badge is 2 and n_001 has a "New" badge.
        expect(find.text('2'), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('notice_body_n_001')),
          findsNothing,
        );

        // Tap n_001 -> expands in place, marks read, removes "New", badge -> 1.
        await tester.tap(
          find.byKey(const ValueKey<String>('notice_card_tap_n_001')),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('notice_body_n_001')),
          findsOneWidget,
        );
        expect(
          find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsNothing,
        );
        expect(find.text('1'), findsOneWidget);

        // Tap n_003 -> expands n_003 and collapses n_001.
        await tester.tap(
          find.byKey(const ValueKey<String>('notice_card_tap_n_003')),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('notice_body_n_001')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey<String>('notice_body_n_003')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'filters by Unread and displays caught-up empty state after Mark all read',
      (tester) async {
        final repo = WidgetTestNoticeRepository();
        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();
        await tester.pumpAndSettle();

        // Switch to Unread filter -> read notice "Holiday notice" disappears.
        await tester.tap(
          find.byKey(const ValueKey<String>('filter_chip_unread')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Class rescheduled'), findsOneWidget);
        expect(find.text('Exam reminder'), findsOneWidget);
        expect(find.text('Holiday notice'), findsNothing);

        // Tap "Mark all read" -> transitions to "You're all caught up!"
        await tester.tap(
          find.byKey(const ValueKey<String>('mark_all_read_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text("You're all caught up!"), findsOneWidget);
      },
    );

    testWidgets(
      'rolls back failed individual save, shows snackbar with RETRY, and succeeds on retry',
      (tester) async {
        final repo = WidgetTestNoticeRepository(
          saveDelay: const Duration(milliseconds: 200),
          failNextSingleSave: true,
        );
        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();
        await tester.pumpAndSettle();

        await tester.tap(
          find.byKey(const ValueKey<String>('notice_card_tap_n_001')),
        );
        await tester.pump();

        // Optimistically read while request is in flight.
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsNothing,
        );

        // Wait for 200ms save failure -> rolls back and shows Retry snackbar.
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsOneWidget,
        );
        expect(find.text("Couldn't mark as read"), findsOneWidget);
        expect(find.text('RETRY'), findsOneWidget);

        // Tap RETRY on snackbar -> succeeds and removes "New" badge.
        await tester.tap(find.text('RETRY'));
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'displays error screen on initial load failure and recovers via Retry button, plus empty state when list is empty',
      (tester) async {
        final emptyRepo = WidgetTestNoticeRepository(
          notices: const <Notice>[],
          failNextLoad: true,
        );

        await tester.pumpWidget(buildTestApp(repository: emptyRepo));
        await tester.pump();
        await tester.pumpAndSettle();

        expect(find.text("Couldn't load notices"), findsOneWidget);
        expect(
          find.text('Check your connection and try again.'),
          findsOneWidget,
        );

        // Tap Retry -> loads empty list -> displays "No notices yet".
        await tester.tap(
          find.byKey(const ValueKey<String>('error_retry_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('No notices yet'), findsOneWidget);
        expect(
          find.text('New notices from your school show up here.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'switches live between English and Bangla and between Light and Dark themes while preserving expanded state',
      (tester) async {
        final repo = WidgetTestNoticeRepository();
        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();
        await tester.pumpAndSettle();

        // Expand unread notice n_001 in English.
        await tester.tap(
          find.byKey(const ValueKey<String>('notice_card_tap_n_001')),
        );
        await tester.pumpAndSettle();
        expect(
          find.text("Tomorrow's Math class moves from 4 PM to 5 PM."),
          findsOneWidget,
        );

        // Tap live Bangla toggle ("বাং") -> entire UI and expanded body update in place!
        await tester.tap(
          find.byKey(const ValueKey<String>('quick_locale_toggle')),
        );
        await tester.pumpAndSettle();

        expect(find.text('নোটিশসমূহ'), findsOneWidget);
        expect(find.text('সব পঠিত করুন'), findsOneWidget);
        expect(find.text('সব'), findsOneWidget);
        expect(find.text('অপঠিত'), findsOneWidget);
        expect(find.text('নতুন'), findsOneWidget);
        expect(find.text('১'), findsOneWidget);
        expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
        expect(
          find.text('আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।'),
          findsOneWidget,
        );

        // Tap live theme toggle -> switches MaterialApp theme brightness cleanly.
        await tester.tap(
          find.byKey(const ValueKey<String>('quick_theme_toggle')),
        );
        await tester.pumpAndSettle();

        final scaffoldContext = tester.element(find.byType(Scaffold));
        expect(Theme.of(scaffoldContext).brightness, Brightness.dark);
      },
    );

    testWidgets(
      'rolls back failed bulk Mark all read, displays snackbar with RETRY, and succeeds on retry',
      (tester) async {
        final repo = WidgetTestNoticeRepository(
          saveDelay: const Duration(milliseconds: 200),
          failNextBulkSave: true,
        );
        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();
        await tester.pumpAndSettle();

        expect(find.text('2'), findsOneWidget);

        await tester.tap(
          find.byKey(const ValueKey<String>('mark_all_read_button')),
        );
        await tester.pump();

        // Optimistically all marked read while request is in flight.
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_003')),
          findsNothing,
        );

        // Bulk save fails after 200ms -> rolls back both unread items + snackbar.
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsOneWidget,
        );
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_003')),
          findsOneWidget,
        );
        expect(find.text("Couldn't mark all notices as read"), findsOneWidget);
        expect(find.text('RETRY'), findsOneWidget);

        // Tap RETRY on snackbar -> succeeds and clears all "New" badges.
        await tester.tap(find.text('RETRY'));
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('new_badge_n_001')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey<String>('new_badge_n_003')),
          findsNothing,
        );
        expect(repo.markAllCalls, 2);
      },
    );

    testWidgets(
      'protects against rapid double-taps on an unread notice card and supports pull-to-refresh',
      (tester) async {
        final repo = WidgetTestNoticeRepository(
          saveDelay: const Duration(milliseconds: 300),
        );
        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();
        await tester.pumpAndSettle();

        final cardFinder = find.byKey(
          const ValueKey<String>('notice_card_tap_n_001'),
        );

        // Rapid double tap while 300ms save request is in flight.
        await tester.tap(cardFinder);
        await tester.pump(const Duration(milliseconds: 30));
        await tester.tap(cardFinder);
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();

        // Only a single API save request must have been sent, and card stays expanded.
        expect(repo.markSingleCalls, 1);
        expect(
          find.byKey(const ValueKey<String>('notice_body_n_001')),
          findsOneWidget,
        );

        // Pull-to-refresh triggers another repository GET fetch.
        final callsBeforeRefresh = repo.getNoticesCalls;
        await tester.fling(
          find.byKey(const ValueKey<String>('notices_list_view')),
          const Offset(0, 320),
          1000,
        );
        await tester.pumpAndSettle();
        expect(repo.getNoticesCalls, callsBeforeRefresh + 1);
      },
    );

    testWidgets(
      'PreferencesAndDebugSheet toggles one-shot failure flags cleanly',
      (tester) async {
        final repo = WidgetTestNoticeRepository();
        await tester.pumpWidget(buildTestApp(repository: repo));
        await tester.pump();
        await tester.pumpAndSettle();

        // Open the Preferences & Debug bottom sheet from the AppBar action.
        await tester.tap(
          find.byKey(const ValueKey<String>('preferences_action_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Display Preferences'), findsOneWidget);

        final failLoadSwitch = find.byKey(
          const ValueKey<String>('debug_fail_next_load_switch'),
        );
        await tester.ensureVisible(failLoadSwitch);
        await tester.tap(failLoadSwitch);
        await tester.pumpAndSettle();

        final switchWidget = tester.widget<SwitchListTile>(failLoadSwitch);
        expect(switchWidget.value, isTrue);

        // Toggle back off cleanly and close sheet.
        await tester.tap(failLoadSwitch);
        await tester.pumpAndSettle();
        expect(tester.widget<SwitchListTile>(failLoadSwitch).value, isFalse);
      },
    );
  });
}
