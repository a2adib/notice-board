import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/app/app.dart';
import 'package:notice_board/app/localization/app_locales.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    EasyLocalization.logger.enableBuildModes = const [];
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('boots single-screen app shell in English locale', (
    tester,
  ) async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supportedLocales,
        path: AppLocales.translationsPath,
        fallbackLocale: AppLocales.fallbackLocale,
        startLocale: AppLocales.english,
        useOnlyLangCode: true,
        child: const ProviderScope(child: NoticeBoardApp()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
  });

  testWidgets('boots single-screen app shell in Bangla locale', (tester) async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: AppLocales.supportedLocales,
        path: AppLocales.translationsPath,
        fallbackLocale: AppLocales.fallbackLocale,
        startLocale: AppLocales.bangla,
        useOnlyLangCode: true,
        child: const ProviderScope(child: NoticeBoardApp()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('নোটিশসমূহ'), findsOneWidget);
  });
}
