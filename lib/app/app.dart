import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/router/app_router.dart';
import 'package:notice_board/app/theme/app_theme.dart';
import 'package:notice_board/app/theme/theme_mode_provider.dart';

class NoticeBoardApp extends ConsumerWidget {
  const NoticeBoardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(appThemeModeProvider);

    return MaterialApp.router(
      onGenerateTitle: (appContext) => appContext.tr('app.title'),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        ...GlobalMaterialLocalizations.delegates,
        ...context.localizationDelegates,
      ],
    );
  }
}
