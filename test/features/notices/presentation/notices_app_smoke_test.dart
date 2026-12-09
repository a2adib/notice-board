import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/app/app.dart';
import 'package:notice_board/app/di/app_providers.dart';
import 'package:notice_board/app/localization/app_locales.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notices_http_client_adapter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences sharedPreferences;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    EasyLocalization.logger.enableBuildModes = const [];
    await EasyLocalization.ensureInitialized();
    sharedPreferences = await SharedPreferences.getInstance();
  });

  testWidgets('boots full single-screen notice board in English locale', (
    tester,
  ) async {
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
}
