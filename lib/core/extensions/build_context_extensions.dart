import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/notice_theme_colors.dart';

extension BuildContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

  NoticeThemeColors get noticeColors =>
      Theme.of(this).extension<NoticeThemeColors>() ?? NoticeThemeColors.light;

  Size get screenSize => MediaQuery.sizeOf(this);
}
