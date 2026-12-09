import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_colors.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';

/// Semantic theme extension centralizing all notice-board surface, badge,
/// category, and skeleton shimmer colors for both Light and Dark themes.
@immutable
class NoticeThemeColors extends ThemeExtension<NoticeThemeColors> {
  const NoticeThemeColors({
    required this.unreadCardBackground,
    required this.readCardBackground,
    required this.unreadCardBorder,
    required this.readCardBorder,
    required this.unreadAccentBar,
    required this.unreadTitleText,
    required this.readTitleText,
    required this.metadataText,
    required this.bodyText,
    required this.newBadgeBackground,
    required this.newBadgeForeground,
    required this.classesIconBackground,
    required this.classesIconForeground,
    required this.examsIconBackground,
    required this.examsIconForeground,
    required this.generalIconBackground,
    required this.generalIconForeground,
    required this.readIconBackground,
    required this.readIconForeground,
    required this.filterInactiveBackground,
    required this.filterInactiveBorder,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.emptyIllustrationBackground,
    required this.errorIllustrationBackground,
  });

  static const NoticeThemeColors light = NoticeThemeColors(
    unreadCardBackground: AppColors.lightSurface,
    readCardBackground: AppColors.lightSurfaceSubdued,
    unreadCardBorder: Color(0xFF9ADAE8),
    readCardBorder: Color(0xFFDCEEF3),
    unreadAccentBar: AppColors.primary,
    unreadTitleText: AppColors.primaryText,
    readTitleText: Color(0xFF56727F),
    metadataText: AppColors.lightSecondaryText,
    bodyText: Color(0xFF1E3846),
    newBadgeBackground: AppColors.lightBackground,
    newBadgeForeground: AppColors.primary,
    classesIconBackground: AppColors.lightBackground,
    classesIconForeground: AppColors.primary,
    examsIconBackground: Color(0xFFE0F2FE),
    examsIconForeground: Color(0xFF0369A1),
    generalIconBackground: Color(0xFFECFEFF),
    generalIconForeground: Color(0xFF0E7490),
    readIconBackground: Color(0xFFE8F1F4),
    readIconForeground: Color(0xFF75909C),
    filterInactiveBackground: AppColors.lightSurface,
    filterInactiveBorder: AppColors.lightOutline,
    skeletonBase: Color(0xFFD4ECF2),
    skeletonHighlight: Color(0xFFF0FAFC),
    emptyIllustrationBackground: Color(0xFFD7F0F7),
    errorIllustrationBackground: Color(0xFFFDE8E9),
  );

  static const NoticeThemeColors dark = NoticeThemeColors(
    unreadCardBackground: AppColors.darkSurface,
    readCardBackground: AppColors.darkSurfaceSubdued,
    unreadCardBorder: Color(0xFF1B5B6E),
    readCardBorder: AppColors.darkOutline,
    unreadAccentBar: AppColors.darkPrimary,
    unreadTitleText: AppColors.darkPrimaryText,
    readTitleText: Color(0xFF8AA5B3),
    metadataText: AppColors.darkSecondaryText,
    bodyText: Color(0xFFD1E6EE),
    newBadgeBackground: Color(0xFF123B49),
    newBadgeForeground: AppColors.darkPrimary,
    classesIconBackground: Color(0xFF123B49),
    classesIconForeground: AppColors.darkPrimary,
    examsIconBackground: Color(0xFF133752),
    examsIconForeground: Color(0xFF38BDF8),
    generalIconBackground: Color(0xFF133842),
    generalIconForeground: Color(0xFF67E8F9),
    readIconBackground: Color(0xFF152731),
    readIconForeground: Color(0xFF698594),
    filterInactiveBackground: AppColors.darkSurface,
    filterInactiveBorder: AppColors.darkOutline,
    skeletonBase: Color(0xFF152C38),
    skeletonHighlight: Color(0xFF214252),
    emptyIllustrationBackground: Color(0xFF123542),
    errorIllustrationBackground: Color(0xFF3B1A1E),
  );

  final Color unreadCardBackground;
  final Color readCardBackground;
  final Color unreadCardBorder;
  final Color readCardBorder;
  final Color unreadAccentBar;
  final Color unreadTitleText;
  final Color readTitleText;
  final Color metadataText;
  final Color bodyText;
  final Color newBadgeBackground;
  final Color newBadgeForeground;
  final Color classesIconBackground;
  final Color classesIconForeground;
  final Color examsIconBackground;
  final Color examsIconForeground;
  final Color generalIconBackground;
  final Color generalIconForeground;
  final Color readIconBackground;
  final Color readIconForeground;
  final Color filterInactiveBackground;
  final Color filterInactiveBorder;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color emptyIllustrationBackground;
  final Color errorIllustrationBackground;

  Color categoryBackground(NoticeCategory category, {required bool isRead}) {
    if (isRead) {
      return readIconBackground;
    }
    switch (category) {
      case NoticeCategory.classes:
        return classesIconBackground;
      case NoticeCategory.exams:
        return examsIconBackground;
      case NoticeCategory.general:
        return generalIconBackground;
    }
  }

  Color categoryForeground(NoticeCategory category, {required bool isRead}) {
    if (isRead) {
      return readIconForeground;
    }
    switch (category) {
      case NoticeCategory.classes:
        return classesIconForeground;
      case NoticeCategory.exams:
        return examsIconForeground;
      case NoticeCategory.general:
        return generalIconForeground;
    }
  }

  @override
  NoticeThemeColors copyWith({
    Color? unreadCardBackground,
    Color? readCardBackground,
    Color? unreadCardBorder,
    Color? readCardBorder,
    Color? unreadAccentBar,
    Color? unreadTitleText,
    Color? readTitleText,
    Color? metadataText,
    Color? bodyText,
    Color? newBadgeBackground,
    Color? newBadgeForeground,
    Color? classesIconBackground,
    Color? classesIconForeground,
    Color? examsIconBackground,
    Color? examsIconForeground,
    Color? generalIconBackground,
    Color? generalIconForeground,
    Color? readIconBackground,
    Color? readIconForeground,
    Color? filterInactiveBackground,
    Color? filterInactiveBorder,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? emptyIllustrationBackground,
    Color? errorIllustrationBackground,
  }) {
    return NoticeThemeColors(
      unreadCardBackground: unreadCardBackground ?? this.unreadCardBackground,
      readCardBackground: readCardBackground ?? this.readCardBackground,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      unreadAccentBar: unreadAccentBar ?? this.unreadAccentBar,
      unreadTitleText: unreadTitleText ?? this.unreadTitleText,
      readTitleText: readTitleText ?? this.readTitleText,
      metadataText: metadataText ?? this.metadataText,
      bodyText: bodyText ?? this.bodyText,
      newBadgeBackground: newBadgeBackground ?? this.newBadgeBackground,
      newBadgeForeground: newBadgeForeground ?? this.newBadgeForeground,
      classesIconBackground:
          classesIconBackground ?? this.classesIconBackground,
      classesIconForeground:
          classesIconForeground ?? this.classesIconForeground,
      examsIconBackground: examsIconBackground ?? this.examsIconBackground,
      examsIconForeground: examsIconForeground ?? this.examsIconForeground,
      generalIconBackground:
          generalIconBackground ?? this.generalIconBackground,
      generalIconForeground:
          generalIconForeground ?? this.generalIconForeground,
      readIconBackground: readIconBackground ?? this.readIconBackground,
      readIconForeground: readIconForeground ?? this.readIconForeground,
      filterInactiveBackground:
          filterInactiveBackground ?? this.filterInactiveBackground,
      filterInactiveBorder: filterInactiveBorder ?? this.filterInactiveBorder,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      emptyIllustrationBackground:
          emptyIllustrationBackground ?? this.emptyIllustrationBackground,
      errorIllustrationBackground:
          errorIllustrationBackground ?? this.errorIllustrationBackground,
    );
  }

  @override
  NoticeThemeColors lerp(ThemeExtension<NoticeThemeColors>? other, double t) {
    if (other is! NoticeThemeColors) {
      return this;
    }
    return NoticeThemeColors(
      unreadCardBackground: Color.lerp(
        unreadCardBackground,
        other.unreadCardBackground,
        t,
      )!,
      readCardBackground: Color.lerp(
        readCardBackground,
        other.readCardBackground,
        t,
      )!,
      unreadCardBorder: Color.lerp(
        unreadCardBorder,
        other.unreadCardBorder,
        t,
      )!,
      readCardBorder: Color.lerp(readCardBorder, other.readCardBorder, t)!,
      unreadAccentBar: Color.lerp(unreadAccentBar, other.unreadAccentBar, t)!,
      unreadTitleText: Color.lerp(unreadTitleText, other.unreadTitleText, t)!,
      readTitleText: Color.lerp(readTitleText, other.readTitleText, t)!,
      metadataText: Color.lerp(metadataText, other.metadataText, t)!,
      bodyText: Color.lerp(bodyText, other.bodyText, t)!,
      newBadgeBackground: Color.lerp(
        newBadgeBackground,
        other.newBadgeBackground,
        t,
      )!,
      newBadgeForeground: Color.lerp(
        newBadgeForeground,
        other.newBadgeForeground,
        t,
      )!,
      classesIconBackground: Color.lerp(
        classesIconBackground,
        other.classesIconBackground,
        t,
      )!,
      classesIconForeground: Color.lerp(
        classesIconForeground,
        other.classesIconForeground,
        t,
      )!,
      examsIconBackground: Color.lerp(
        examsIconBackground,
        other.examsIconBackground,
        t,
      )!,
      examsIconForeground: Color.lerp(
        examsIconForeground,
        other.examsIconForeground,
        t,
      )!,
      generalIconBackground: Color.lerp(
        generalIconBackground,
        other.generalIconBackground,
        t,
      )!,
      generalIconForeground: Color.lerp(
        generalIconForeground,
        other.generalIconForeground,
        t,
      )!,
      readIconBackground: Color.lerp(
        readIconBackground,
        other.readIconBackground,
        t,
      )!,
      readIconForeground: Color.lerp(
        readIconForeground,
        other.readIconForeground,
        t,
      )!,
      filterInactiveBackground: Color.lerp(
        filterInactiveBackground,
        other.filterInactiveBackground,
        t,
      )!,
      filterInactiveBorder: Color.lerp(
        filterInactiveBorder,
        other.filterInactiveBorder,
        t,
      )!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      emptyIllustrationBackground: Color.lerp(
        emptyIllustrationBackground,
        other.emptyIllustrationBackground,
        t,
      )!,
      errorIllustrationBackground: Color.lerp(
        errorIllustrationBackground,
        other.errorIllustrationBackground,
        t,
      )!,
    );
  }
}
