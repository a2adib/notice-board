import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/app.dart';
import 'package:notice_board/app/di/app_providers.dart';
import 'package:notice_board/app/localization/app_locales.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notices_http_client_adapter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    EasyLocalization.logger.enableBuildModes = const [];
    await EasyLocalization.ensureInitialized();
  });

  Future<SharedPreferences> createCleanPreferences() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    return SharedPreferences.getInstance();
  }

  testWidgets('boots full single-screen notice board in English locale', (
    tester,
  ) async {
    final sharedPreferences = await createCleanPreferences();

    await tester.runAsync(() async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: AppLocales.supportedLocales,
          path: AppLocales.translationsPath,
          fallbackLocale: AppLocales.fallbackLocale,
          startLocale: AppLocales.english,
          useOnlyLangCode: true,
          child: ProviderScope(
            overrides: buildAppProviderOverrides(
              sharedPreferences: sharedPreferences,
              mockApiConfig: MockApiConfig.instant,
            ),
            child: const NoticeBoardApp(),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);
    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('boots full single-screen notice board in Bangla locale', (
    tester,
  ) async {
    final sharedPreferences = await createCleanPreferences();

    await tester.runAsync(() async {
      await tester.pumpWidget(
        EasyLocalization(
          supportedLocales: AppLocales.supportedLocales,
          path: AppLocales.translationsPath,
          fallbackLocale: AppLocales.fallbackLocale,
          startLocale: AppLocales.bangla,
          useOnlyLangCode: true,
          child: ProviderScope(
            overrides: buildAppProviderOverrides(
              sharedPreferences: sharedPreferences,
              mockApiConfig: MockApiConfig.instant,
            ),
            child: const NoticeBoardApp(),
          ),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pumpAndSettle();

    expect(find.text('নোটিশসমূহ'), findsOneWidget);
    expect(find.text('সব পঠিত করুন'), findsOneWidget);
    expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
  });

  testWidgets(
    'retains read state across simulated cold app restart over SharedPreferences',
    (tester) async {
      final sharedPreferences = await createCleanPreferences();

      // Session 1: Boot app, verify 6 unread and n_001 has "New" badge, tap n_001.
      await tester.runAsync(() async {
        await tester.pumpWidget(
          EasyLocalization(
            key: const ValueKey<String>('session_1'),
            supportedLocales: AppLocales.supportedLocales,
            path: AppLocales.translationsPath,
            fallbackLocale: AppLocales.fallbackLocale,
            startLocale: AppLocales.english,
            useOnlyLangCode: true,
            child: ProviderScope(
              overrides: buildAppProviderOverrides(
                sharedPreferences: sharedPreferences,
                mockApiConfig: MockApiConfig.instant,
              ),
              child: const NoticeBoardApp(),
            ),
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await tester.pump();
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpAndSettle();

      expect(find.text('6'), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('new_badge_n_001')),
        findsOneWidget,
      );

      await tester.tap(
        find.byKey(const ValueKey<String>('notice_card_tap_n_001')),
      );
      await tester.pumpAndSettle();
      expect(find.text('5'), findsOneWidget);

      // Unmount entire widget tree to destroy ProviderScope, Dio, and in-memory store.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();

      // Session 2: Cold restart over the same SharedPreferences instance.
      await tester.runAsync(() async {
        await tester.pumpWidget(
          EasyLocalization(
            key: const ValueKey<String>('session_2'),
            supportedLocales: AppLocales.supportedLocales,
            path: AppLocales.translationsPath,
            fallbackLocale: AppLocales.fallbackLocale,
            startLocale: AppLocales.english,
            useOnlyLangCode: true,
            child: ProviderScope(
              overrides: buildAppProviderOverrides(
                sharedPreferences: sharedPreferences,
                mockApiConfig: MockApiConfig.instant,
              ),
              child: const NoticeBoardApp(),
            ),
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await tester.pump();
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpAndSettle();

      // n_001 remains read (no "New" badge) and unread count starts at 5.
      expect(find.text('5'), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('new_badge_n_001')),
        findsNothing,
      );
    },
  );
}
