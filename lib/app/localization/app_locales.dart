import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/constants/app_constants.dart';

abstract final class AppLocales {
  static const Locale english = Locale('en');
  static const Locale bangla = Locale('bn');

  static const List<Locale> supportedLocales = <Locale>[english, bangla];

  static const Locale fallbackLocale = english;
  static const String translationsPath = AppConstants.translationsPath;
}
