import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/app.dart';
import 'package:notice_board/app/di/app_providers.dart';
import 'package:notice_board/app/localization/app_locales.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supportedLocales,
      path: AppLocales.translationsPath,
      fallbackLocale: AppLocales.fallbackLocale,
      useOnlyLangCode: true,
      child: ProviderScope(
        overrides: buildAppProviderOverrides(
          sharedPreferences: sharedPreferences,
        ),
        child: const NoticeBoardApp(),
      ),
    ),
  );
}
