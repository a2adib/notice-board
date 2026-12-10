import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/errors/failures.dart';
import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_action_feedback.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_selectors.dart';
import 'package:notice_board/features/notices/presentation/providers/notices_state.dart';

class ControllableSpyNoticeRepository implements NoticeRepository {
  ControllableSpyNoticeRepository({List<Notice>? seedNotices})
    : _store = List<Notice>.of(seedNotices ?? _defaultNotices());

  final List<Notice> _store;

  int getNoticesCallCount = 0;
  int markSingleCallCount = 0;
  int markAllCallCount = 0;
  final List<String> markedIdsLog = <String>[];

  Completer<Result<NoticesFeed>>? nextGetCompleter;
  Completer<Result<void>>? nextMarkSingleCompleter;
  Completer<Result<int>>? nextMarkAllCompleter;

  Result<NoticesFeed>? nextGetOverride;
  Result<void>? nextMarkSingleOverride;
  Result<int>? nextMarkAllOverride;

  static List<Notice> _defaultNotices() {
    return const <Notice>[
      Notice(
        id: 'n_001',
        category: NoticeCategory.classes,
        titleEn: 'Class rescheduled',
        titleBn: 'ক্লাসের সময় পরিবর্তন',
        bodyEn: 'Math moved to 5 PM.',
        bodyBn: 'গণিত ক্লাস ৫টায় হবে।',
        publishedAt: '09:45:00',
        isRead: false,
      ),
      Notice(
        id: 'n_002',
        category: NoticeCategory.general,
        titleEn: 'Holiday notice',
        titleBn: 'ছুটির বিজ্ঞপ্তি',
        bodyEn: 'School closed Monday.',
        bodyBn: 'সোমবার স্কুল বন্ধ।',
        publishedAt: '11:59:59',
        isRead: true,
      ),
      Notice(
        id: 'n_003',
        category: NoticeCategory.exams,
        titleEn: 'Exam reminder',
        titleBn: 'পরীক্ষার অনুস্মারক',
        bodyEn: 'Model Test 2 tomorrow.',
        bodyBn: 'আগামীকাল মডেল টেস্ট ২।',
        publishedAt: '16:00:01',
        isRead: false,
      ),
    ];
  }

  @override
  Future<Result<NoticesFeed>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    getNoticesCallCount++;

    final completer = nextGetCompleter;
    if (completer != null) {
      nextGetCompleter = null;
      return completer.future;
    }

    final override = nextGetOverride;
    if (override != null) {
      nextGetOverride = null;
      return override;
    }

    final items = filter == NoticeFilter.unread
        ? _store.where((n) => !n.isRead).toList(growable: false)
        : List<Notice>.unmodifiable(_store);

    return Success<NoticesFeed>(
      NoticesFeed(serverTime: DateTime.utc(2026, 12, 9, 10), notices: items),
    );
  }

  @override
  Future<Result<void>> markNoticeAsRead(String noticeId) async {
    markSingleCallCount++;
    markedIdsLog.add(noticeId);

    final completer = nextMarkSingleCompleter;
    if (completer != null) {
      nextMarkSingleCompleter = null;
      final res = await completer.future;
      if (res is Success<void>) {
        _setReadInStore(noticeId);
      }
      return res;
    }

    final override = nextMarkSingleOverride;
    if (override != null) {
      nextMarkSingleOverride = null;
      if (override is Success<void>) {
        _setReadInStore(noticeId);
      }
      return override;
    }

    _setReadInStore(noticeId);
    return const Success<void>(null);
  }

  @override
  Future<Result<int>> markAllNoticesAsRead() async {
    markAllCallCount++;

    final completer = nextMarkAllCompleter;
    if (completer != null) {
      nextMarkAllCompleter = null;
      final res = await completer.future;
      if (res is Success<int>) {
        _setAllReadInStore();
      }
      return res;
    }

    final override = nextMarkAllOverride;
    if (override != null) {
      nextMarkAllOverride = null;
      if (override is Success<int>) {
        _setAllReadInStore();
      }
      return override;
    }

    final updated = _setAllReadInStore();
    return Success<int>(updated);
  }

  void _setReadInStore(String id) {
    final index = _store.indexWhere((n) => n.id == id);
    if (index != -1) {
      _store[index] = _store[index].copyWith(isRead: true);
    }
  }

  int _setAllReadInStore() {
    var updated = 0;
    for (var i = 0; i < _store.length; i++) {
      if (!_store[i].isRead) {
        _store[i] = _store[i].copyWith(isRead: true);
        updated++;
      }
    }
    return updated;
  }
}

void main() {
  ProviderContainer createContainer(ControllableSpyNoticeRepository repo) {
    return ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
  }

  group('Phase 3 — NoticesController & Derived Selectors', () {
    test(
      'starts in initialLoading and loads notices with derived counts',
      () async {
        final repo = ControllableSpyNoticeRepository();
        final loadCompleter = Completer<Result<NoticesFeed>>();
        repo.nextGetCompleter = loadCompleter;

        final container = createContainer(repo);
        addTearDown(container.dispose);

        final initialState = container.read(noticesControllerProvider);
        expect(initialState.status, NoticesStatus.initialLoading);
        expect(container.read(canMarkAllReadProvider), isFalse);

        loadCompleter.complete(
          Success<NoticesFeed>(
            NoticesFeed(
              serverTime: DateTime.utc(2026, 12, 9),
              notices: ControllableSpyNoticeRepository._defaultNotices(),
            ),
          ),
        );
        await container
            .read(noticesControllerProvider.notifier)
            .initialLoadFuture;

        final loadedState = container.read(noticesControllerProvider);
        expect(loadedState.status, NoticesStatus.loaded);
        expect(loadedState.notices, hasLength(3));
        expect(container.read(unreadNoticesCountProvider), 2);
        expect(container.read(canMarkAllReadProvider), isTrue);
        expect(container.read(visibleNoticesProvider), hasLength(3));
      },
    );

    test('tapping unread notice optimistically marks read, expands in place, and decrements unread count immediately', () async {
      final repo = ControllableSpyNoticeRepository();
      final container = createContainer(repo);
      addTearDown(container.dispose);
      await container
          .read(noticesControllerProvider.notifier)
          .initialLoadFuture;

      final saveCompleter = Completer<Result<void>>();
      repo.nextMarkSingleCompleter = saveCompleter;

      final tapFuture = container
          .read(noticesControllerProvider.notifier)
          .onNoticeTapped('n_001');

      // Verify synchronous optimistic state BEFORE server responds.
      final midFlightState = container.read(noticesControllerProvider);
      expect(midFlightState.expandedNoticeId, 'n_001');
      expect(midFlightState.pendingReadIds, contains('n_001'));
      expect(
        midFlightState.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );
      expect(container.read(unreadNoticesCountProvider), 1);

      saveCompleter.complete(const Success<void>(null));
      await tapFuture;

      final settledState = container.read(noticesControllerProvider);
      expect(settledState.pendingReadIds, isEmpty);
      expect(
        settledState.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );
      expect(container.read(unreadNoticesCountProvider), 1);
    });

    test('single-accordion expansion collapses previous card, and tapping read card makes zero API calls', () async {
      final repo = ControllableSpyNoticeRepository();
      final container = createContainer(repo);
      addTearDown(container.dispose);
      final notifier = container.read(noticesControllerProvider.notifier);
      await notifier.initialLoadFuture;

      // Open already-read notice n_002 -> 0 API calls.
      await notifier.onNoticeTapped('n_002');
      expect(
        container.read(noticesControllerProvider).expandedNoticeId,
        'n_002',
      );
      expect(repo.markSingleCallCount, 0);

      // Open unread notice n_001 -> collapses n_002, expands n_001, 1 API call.
      await notifier.onNoticeTapped('n_001');
      expect(
        container.read(noticesControllerProvider).expandedNoticeId,
        'n_001',
      );
      expect(repo.markSingleCallCount, 1);

      // Tap n_001 again (now read) -> collapses to null, still 1 API call total.
      await notifier.onNoticeTapped('n_001');
      expect(
        container.read(noticesControllerProvider).expandedNoticeId,
        isNull,
      );
      expect(repo.markSingleCallCount, 1);
    });

    test('individual save failure rolls back unread state, emits retry feedback, and recovers on retry', () async {
      final repo = ControllableSpyNoticeRepository();
      final container = createContainer(repo);
      addTearDown(container.dispose);
      final notifier = container.read(noticesControllerProvider.notifier);
      await notifier.initialLoadFuture;

      final failCompleter = Completer<Result<void>>();
      repo.nextMarkSingleCompleter = failCompleter;

      final tapFuture = notifier.onNoticeTapped('n_001');

      // Optimistically read while request is in flight.
      expect(container.read(unreadNoticesCountProvider), 1);

      failCompleter.complete(const FailureResult<void>(Failure.server()));
      await tapFuture;

      // Rolled back cleanly to unread!
      final rolledBack = container.read(noticesControllerProvider);
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(container.read(unreadNoticesCountProvider), 2);
      expect(rolledBack.feedback, isA<MarkSingleReadFailedFeedback>());

      final feedback = rolledBack.feedback! as MarkSingleReadFailedFeedback;
      expect(feedback.noticeId, 'n_001');

      // Clear feedback and trigger retry from snackbar action.
      notifier.clearFeedback(feedback.eventId);
      expect(container.read(noticesControllerProvider).feedback, isNull);

      await notifier.retryMarkNoticeAsRead('n_001');
      expect(
        container
            .read(noticesControllerProvider)
            .notices
            .firstWhere((n) => n.id == 'n_001')
            .isRead,
        isTrue,
      );
      expect(container.read(unreadNoticesCountProvider), 1);
    });

    test('markAllAsRead optimistically updates all unread notices, rolls back only previously unread on failure, and succeeds on retry', () async {
      final repo = ControllableSpyNoticeRepository();
      final container = createContainer(repo);
      addTearDown(container.dispose);
      final notifier = container.read(noticesControllerProvider.notifier);
      await notifier.initialLoadFuture;

      final bulkFailCompleter = Completer<Result<int>>();
      repo.nextMarkAllCompleter = bulkFailCompleter;

      final bulkFuture = notifier.markAllAsRead();

      // Mid-flight: 0 unread, Mark All disabled.
      expect(container.read(unreadNoticesCountProvider), 0);
      expect(container.read(canMarkAllReadProvider), isFalse);

      bulkFailCompleter.complete(const FailureResult<int>(Failure.network()));
      await bulkFuture;

      // Rolled back: n_001 and n_003 revert to unread; n_002 remains read!
      final rolledBack = container.read(noticesControllerProvider);
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_002').isRead,
        isTrue,
      );
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_003').isRead,
        isFalse,
      );
      expect(container.read(unreadNoticesCountProvider), 2);
      expect(rolledBack.feedback, isA<MarkAllReadFailedFeedback>());

      // Retry markAllAsRead succeeds.
      await notifier.markAllAsRead();
      expect(container.read(unreadNoticesCountProvider), 0);
      expect(container.read(canMarkAllReadProvider), isFalse);

      // Calling markAllAsRead when 0 unread is a no-op (no duplicate API call).
      final callsBeforeNoOp = repo.markAllCallCount;
      await notifier.markAllAsRead();
      expect(repo.markAllCallCount, callsBeforeNoOp);
    });

    test('protects against rapid duplicate taps, concurrent bulk saves, and overlapping refreshes', () async {
      final repo = ControllableSpyNoticeRepository();
      final container = createContainer(repo);
      addTearDown(container.dispose);
      final notifier = container.read(noticesControllerProvider.notifier);
      await notifier.initialLoadFuture;

      // 1. Rapid repeated taps on n_001 while request is in flight.
      final singleCompleter = Completer<Result<void>>();
      repo.nextMarkSingleCompleter = singleCompleter;

      final tap1 = notifier.onNoticeTapped('n_001');
      final tap2 = notifier.onNoticeTapped('n_001');
      final tap3 = notifier.onNoticeTapped('n_001');

      expect(repo.markSingleCallCount, 1);
      singleCompleter.complete(const Success<void>(null));
      await Future.wait(<Future<void>>[tap1, tap2, tap3]);
      expect(repo.markSingleCallCount, 1);

      // 2. Concurrent markAllAsRead calls while bulk request is in flight.
      final bulkCompleter = Completer<Result<int>>();
      repo.nextMarkAllCompleter = bulkCompleter;

      final bulk1 = notifier.markAllAsRead();
      final bulk2 = notifier.markAllAsRead();
      expect(repo.markAllCallCount, 1);
      bulkCompleter.complete(const Success<int>(1));
      await Future.wait(<Future<void>>[bulk1, bulk2]);
      expect(repo.markAllCallCount, 1);

      // 3. Overlapping refresh() calls deduplicate to a single GET request.
      final callsBeforeRefresh = repo.getNoticesCallCount;
      final refreshCompleter = Completer<Result<NoticesFeed>>();
      repo.nextGetCompleter = refreshCompleter;

      final r1 = notifier.refresh();
      final r2 = notifier.refresh();
      expect(repo.getNoticesCallCount, callsBeforeRefresh + 1);
      refreshCompleter.complete(
        Success<NoticesFeed>(
          NoticesFeed(
            serverTime: DateTime.utc(2026, 12, 9),
            notices: ControllableSpyNoticeRepository._defaultNotices(),
          ),
        ),
      );
      await Future.wait(<Future<void>>[r1, r2]);
      expect(repo.getNoticesCallCount, callsBeforeRefresh + 1);
    });

    test('Unread filter keeps newly opened card visible until collapsed and clears read expanded card when switching filters', () async {
      final repo = ControllableSpyNoticeRepository();
      final container = createContainer(repo);
      addTearDown(container.dispose);
      final notifier = container.read(noticesControllerProvider.notifier);
      await notifier.initialLoadFuture;

      // Expand read card n_002 in All filter, then switch to Unread filter.
      await notifier.onNoticeTapped('n_002');
      expect(
        container.read(noticesControllerProvider).expandedNoticeId,
        'n_002',
      );

      notifier.selectFilter(NoticeFilter.unread);
      expect(container.read(activeNoticeFilterProvider), NoticeFilter.unread);
      expect(
        container.read(noticesControllerProvider).expandedNoticeId,
        isNull,
      );
      expect(container.read(visibleNoticesProvider).map((n) => n.id), <String>[
        'n_001',
        'n_003',
      ]);

      // Tap unread n_001 while inside Unread filter: remains visible while expanded!
      await notifier.onNoticeTapped('n_001');
      expect(container.read(unreadNoticesCountProvider), 1);
      expect(container.read(visibleNoticesProvider).map((n) => n.id), <String>[
        'n_001',
        'n_003',
      ]);

      // Collapse n_001: now leaves the Unread filtered list cleanly.
      await notifier.onNoticeTapped('n_001');
      expect(container.read(visibleNoticesProvider).map((n) => n.id), <String>[
        'n_003',
      ]);
    });

    test(
      'handles empty state and recovers from load error state via retryLoad()',
      () async {
        final emptyRepo = ControllableSpyNoticeRepository(
          seedNotices: const <Notice>[],
        );
        emptyRepo.nextGetOverride = const FailureResult<NoticesFeed>(
          Failure.network(),
        );

        final container = createContainer(emptyRepo);
        addTearDown(container.dispose);
        final notifier = container.read(noticesControllerProvider.notifier);
        await notifier.initialLoadFuture;

        // Error state after initial load fails.
        expect(
          container.read(noticesControllerProvider).status,
          NoticesStatus.failure,
        );
        expect(
          container.read(noticesControllerProvider).loadFailure,
          const Failure.network(),
        );

        // Retry transitions to loaded empty state.
        await notifier.retryLoad();
        expect(
          container.read(noticesControllerProvider).status,
          NoticesStatus.loaded,
        );
        expect(container.read(visibleNoticesProvider), isEmpty);
        expect(container.read(unreadNoticesCountProvider), 0);
      },
    );
  });
}
