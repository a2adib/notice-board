import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/app/di/app_providers.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/errors/failures.dart';
import 'package:notice_board/core/utils/debug_failure_simulator.dart';
import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notices_http_client_adapter.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProviderContainer> createTestContainer({
    SharedPreferences? existingPrefs,
    MockApiConfig config = MockApiConfig.instant,
  }) async {
    if (existingPrefs == null) {
      SharedPreferences.setMockInitialValues(<String, Object>{});
    }
    final prefs = existingPrefs ?? await SharedPreferences.getInstance();
    return ProviderContainer(
      overrides: buildAppProviderOverrides(
        sharedPreferences: prefs,
        mockApiConfig: config,
      ),
    );
  }

  NoticesFeed unwrapSuccess(Result<NoticesFeed> result) {
    expect(result, isA<Success<NoticesFeed>>());
    return (result as Success<NoticesFeed>).data;
  }

  group('Phase 2 — Mock API, Repository, UseCases & Persistence', () {
    test(
      'GET /notices loads all 12 bilingual notices with exact starter items',
      () async {
        final container = await createTestContainer();
        addTearDown(container.dispose);

        final getNotices = container.read(getNoticesUseCaseProvider);
        final feed = unwrapSuccess(await getNotices());

        expect(feed.notices, hasLength(12));

        final first = feed.notices.first;
        expect(first.id, 'n_001');
        expect(first.category, NoticeCategory.classes);
        expect(first.localizedTitle('en'), 'Class rescheduled');
        expect(first.localizedTitle('bn'), 'ক্লাসের সময় পরিবর্তন');
        expect(
          first.localizedBody('en'),
          "Tomorrow's Math class moves from 4 PM to 5 PM.",
        );
        expect(
          first.localizedBody('bn'),
          'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
        );
        expect(first.publishedAt, '09:45:00');
        expect(first.isRead, isFalse);

        final unreadCount = feed.notices.where((n) => !n.isRead).length;
        final readCount = feed.notices.where((n) => n.isRead).length;
        expect(unreadCount, 6);
        expect(readCount, 6);
      },
    );

    test('GET /notices?filter=unread returns only unread notices', () async {
      final container = await createTestContainer();
      addTearDown(container.dispose);

      final getNotices = container.read(getNoticesUseCaseProvider);
      final unreadFeed = unwrapSuccess(
        await getNotices(filter: NoticeFilter.unread),
      );

      expect(unreadFeed.notices, hasLength(6));
      expect(unreadFeed.notices.every((notice) => !notice.isRead), isTrue);
    });

    test(
      'POST /notices/{id}/read updates in-memory state and local persistence',
      () async {
        final container = await createTestContainer();
        addTearDown(container.dispose);

        final markRead = container.read(markNoticeReadUseCaseProvider);
        final getNotices = container.read(getNoticesUseCaseProvider);

        final saveResult = await markRead('n_001');
        expect(saveResult, isA<Success<void>>());

        final allAfter = unwrapSuccess(await getNotices());
        final updatedNotice = allAfter.notices.firstWhere(
          (n) => n.id == 'n_001',
        );
        expect(updatedNotice.isRead, isTrue);

        final unreadAfter = unwrapSuccess(
          await getNotices(filter: NoticeFilter.unread),
        );
        expect(unreadAfter.notices, hasLength(5));
        expect(unreadAfter.notices.any((n) => n.id == 'n_001'), isFalse);
      },
    );

    test(
      'POST /notices/read-all marks all unread notices read and returns count',
      () async {
        final container = await createTestContainer();
        addTearDown(container.dispose);

        final getNotices = container.read(getNoticesUseCaseProvider);
        final markAllRead = container.read(markAllNoticesReadUseCaseProvider);

        unwrapSuccess(await getNotices());

        final firstBulk = await markAllRead();
        expect(firstBulk, isA<Success<int>>());
        expect((firstBulk as Success<int>).data, 6);

        final unreadAfter = unwrapSuccess(
          await getNotices(filter: NoticeFilter.unread),
        );
        expect(unreadAfter.notices, isEmpty);

        final secondBulk = await markAllRead();
        expect(secondBulk, isA<Success<int>>());
        expect((secondBulk as Success<int>).data, 0);
      },
    );

    test(
      'failNextLoad fails once with ServerFailure and succeeds on retry',
      () async {
        final container = await createTestContainer();
        addTearDown(container.dispose);

        container
            .read(debugFailureSimulatorProvider.notifier)
            .setFailNextLoad(enabled: true);

        final getNotices = container.read(getNoticesUseCaseProvider);
        final failedResult = await getNotices();

        expect(failedResult, isA<FailureResult<NoticesFeed>>());
        expect(
          (failedResult as FailureResult<NoticesFeed>).failure,
          const Failure.server(),
        );
        expect(
          container.read(debugFailureSimulatorProvider).failNextLoad,
          isFalse,
        );

        final retryFeed = unwrapSuccess(await getNotices());
        expect(retryFeed.notices, hasLength(12));
      },
    );

    test(
      'failNextIndividualSave does not mutate memory or persist failed state',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final prefs = await SharedPreferences.getInstance();
        final container = await createTestContainer(existingPrefs: prefs);
        addTearDown(container.dispose);

        container
            .read(debugFailureSimulatorProvider.notifier)
            .setFailNextIndividualSave(enabled: true);

        final markRead = container.read(markNoticeReadUseCaseProvider);
        final getNotices = container.read(getNoticesUseCaseProvider);

        final failedSave = await markRead('n_001');
        expect(failedSave, isA<FailureResult<void>>());
        expect(
          container.read(debugFailureSimulatorProvider).failNextIndividualSave,
          isFalse,
        );

        // In-memory mock API state must still have n_001 unread.
        final feed = unwrapSuccess(await getNotices());
        expect(feed.notices.firstWhere((n) => n.id == 'n_001').isRead, isFalse);

        // Local persistence must not contain n_001.
        expect(prefs.getString(AppConstants.persistedReadStatesKey), isNull);

        // Immediate retry succeeds because the one-shot flag auto-reset.
        final retrySave = await markRead('n_001');
        expect(retrySave, isA<Success<void>>());
        expect(prefs.getString(AppConstants.persistedReadStatesKey), isNotNull);
      },
    );

    test(
      'failNextMarkAllSave does not mutate memory or persist bulk state',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final prefs = await SharedPreferences.getInstance();
        final container = await createTestContainer(existingPrefs: prefs);
        addTearDown(container.dispose);

        final getNotices = container.read(getNoticesUseCaseProvider);
        final markAllRead = container.read(markAllNoticesReadUseCaseProvider);

        unwrapSuccess(await getNotices());

        container
            .read(debugFailureSimulatorProvider.notifier)
            .setFailNextMarkAllSave(enabled: true);

        final failedBulk = await markAllRead();
        expect(failedBulk, isA<FailureResult<int>>());
        expect(
          container.read(debugFailureSimulatorProvider).failNextMarkAllSave,
          isFalse,
        );

        final unreadStill = unwrapSuccess(
          await getNotices(filter: NoticeFilter.unread),
        );
        expect(unreadStill.notices, hasLength(6));
        expect(prefs.getBool(AppConstants.persistedAllMarkedReadKey), isNull);
      },
    );

    test('persisted read states survive simulated app restarts and take precedence over seed flags', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final sharedPrefs = await SharedPreferences.getInstance();

      // Session 1: Mark n_001 read (succeeds), fail to mark n_003 read.
      final session1 = await createTestContainer(existingPrefs: sharedPrefs);
      unwrapSuccess(await session1.read(getNoticesUseCaseProvider)());
      expect(
        await session1.read(markNoticeReadUseCaseProvider)('n_001'),
        isA<Success<void>>(),
      );

      session1
          .read(debugFailureSimulatorProvider.notifier)
          .setFailNextIndividualSave(enabled: true);
      expect(
        await session1.read(markNoticeReadUseCaseProvider)('n_003'),
        isA<FailureResult<void>>(),
      );
      session1.dispose();

      // Session 2 (simulated cold restart with new Dio & in-memory store):
      final session2 = await createTestContainer(existingPrefs: sharedPrefs);
      final restoredFeed = unwrapSuccess(
        await session2.read(getNoticesUseCaseProvider)(),
      );
      expect(
        restoredFeed.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );
      expect(
        restoredFeed.notices.firstWhere((n) => n.id == 'n_003').isRead,
        isFalse,
      );

      // Now mark all remaining notices read in Session 2 and restart again.
      final bulkResult = await session2.read(
        markAllNoticesReadUseCaseProvider,
      )();
      expect((bulkResult as Success<int>).data, 5);
      session2.dispose();

      // Session 3: Verify mark-all-read persisted across restart.
      final session3 = await createTestContainer(existingPrefs: sharedPrefs);
      addTearDown(session3.dispose);
      final afterBulkRestart = unwrapSuccess(
        await session3.read(getNoticesUseCaseProvider)(),
      );
      expect(afterBulkRestart.notices.every((n) => n.isRead), isTrue);
    });

    test(
      'applies initialLoadDelay on first GET and normalRequestDelay afterwards',
      () async {
        expect(AppConstants.initialLoadDelay, const Duration(seconds: 5));
        expect(
          AppConstants.normalRequestDelay,
          const Duration(milliseconds: 500),
        );

        final container = await createTestContainer(
          config: const MockApiConfig(
            initialLoadDelay: Duration(milliseconds: 120),
            normalRequestDelay: Duration(milliseconds: 20),
          ),
        );
        addTearDown(container.dispose);

        final getNotices = container.read(getNoticesUseCaseProvider);

        final firstWatch = Stopwatch()..start();
        unwrapSuccess(await getNotices());
        firstWatch.stop();

        final secondWatch = Stopwatch()..start();
        unwrapSuccess(await getNotices());
        secondWatch.stop();

        expect(firstWatch.elapsedMilliseconds, greaterThanOrEqualTo(100));
        expect(
          secondWatch.elapsedMilliseconds,
          lessThan(firstWatch.elapsedMilliseconds),
        );
      },
    );
  });
}
