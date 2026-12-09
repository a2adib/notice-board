import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/app.dart';
import 'package:notice_board/app/localization/app_locales.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supportedLocales,
      path: AppLocales.translationsPath,
      fallbackLocale: AppLocales.fallbackLocale,
      useOnlyLangCode: true,
      child: const ProviderScope(child: NoticeBoardApp()),
    ),
  );
}
