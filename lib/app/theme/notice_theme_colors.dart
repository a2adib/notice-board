import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/theme/app_colors.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';

/// Semantic theme extension centralizing all notice-board surfaces, borders,
/// badges, category tints, skeleton stops, and layered elevation shadows for
/// both Light and Dark themes.
@immutable
class NoticeThemeColors extends ThemeExtension<NoticeThemeColors> {
  const NoticeThemeColors({
    required this.unreadCardBackground,
    required this.readCardBackground,
    required this.unreadCardBorder,
    required this.readCardBorder,
    required this.expandedCardBorder,
    required this.unreadAccentBar,
    required this.unreadTitleText,
    required this.readTitleText,
    required this.metadataText,
    required this.bodyText,
    required this.expandedBodyBackground,
    required this.newBadgeBackground,
    required this.newBadgeBorder,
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
    required this.emptyIllustrationHalo,
    required this.errorIllustrationBackground,
    required this.errorIllustrationHalo,
    required this.unreadShadowPrimary,
    required this.unreadShadowAmbient,
    required this.readShadowAmbient,
    required this.expandedShadowPrimary,
    required this.activePillShadow,
    required this.subtleControlShadow,
    required this.appBarDivider,
    required this.sheetGroupBackground,
  });

  static const NoticeThemeColors light = NoticeThemeColors(
    unreadCardBackground: AppColors.lightSurface,
    readCardBackground: AppColors.lightSurfaceSubdued,
    unreadCardBorder: Color(0xFFBBE3EE),
    readCardBorder: Color(0xFFDFEFF4),
    expandedCardBorder: Color(0xFF8CD2E4),
    unreadAccentBar: AppColors.primary,
    unreadTitleText: AppColors.primaryText,
    readTitleText: Color(0xFF536F7D),
    metadataText: AppColors.lightSecondaryText,
    bodyText: Color(0xFF1C3644),
    expandedBodyBackground: Color(0xFFF6FCFE),
    newBadgeBackground: AppColors.lightTintAccent,
    newBadgeBorder: Color(0xFFB3E3EE),
    newBadgeForeground: Color(0xFF067A96),
    classesIconBackground: AppColors.lightTintAccent,
    classesIconForeground: AppColors.primary,
    examsIconBackground: Color(0xFFE0F2FE),
    examsIconForeground: Color(0xFF0369A1),
    generalIconBackground: Color(0xFFE8FAFC),
    generalIconForeground: Color(0xFF0E7490),
    readIconBackground: Color(0xFFEAF2F5),
    readIconForeground: Color(0xFF748F9B),
    filterInactiveBackground: AppColors.lightSurface,
    filterInactiveBorder: Color(0xFFD2E8EF),
    skeletonBase: Color(0xFFD7EEF3),
    skeletonHighlight: Color(0xFFF1FAFC),
    emptyIllustrationBackground: Color(0xFFDDF3F8),
    emptyIllustrationHalo: Color(0xFFEBF8FB),
    errorIllustrationBackground: Color(0xFFFDE7E8),
    errorIllustrationHalo: Color(0xFFFEF3F3),
    unreadShadowPrimary: Color(0x120891B2),
    unreadShadowAmbient: Color(0x0A0F2530),
    readShadowAmbient: Color(0x050F2530),
    expandedShadowPrimary: Color(0x1A0891B2),
    activePillShadow: Color(0x2E0891B2),
    subtleControlShadow: Color(0x080F2530),
    appBarDivider: AppColors.lightAppBarDivider,
    sheetGroupBackground: Color(0xFFF5FAFC),
  );

  static const NoticeThemeColors dark = NoticeThemeColors(
    unreadCardBackground: AppColors.darkSurface,
    readCardBackground: AppColors.darkSurfaceSubdued,
    unreadCardBorder: Color(0xFF1F586B),
    readCardBorder: Color(0xFF162D38),
    expandedCardBorder: Color(0xFF28738A),
    unreadAccentBar: AppColors.darkPrimary,
    unreadTitleText: AppColors.darkPrimaryText,
    readTitleText: Color(0xFF8AA5B3),
    metadataText: AppColors.darkSecondaryText,
    bodyText: Color(0xFFD4E8F0),
    expandedBodyBackground: Color(0xFF0D1D26),
    newBadgeBackground: Color(0xFF113947),
    newBadgeBorder: Color(0xFF1D5D72),
    newBadgeForeground: AppColors.darkPrimary,
    classesIconBackground: Color(0xFF123A48),
    classesIconForeground: AppColors.darkPrimary,
    examsIconBackground: Color(0xFF123650),
    examsIconForeground: Color(0xFF38BDF8),
    generalIconBackground: Color(0xFF123741),
    generalIconForeground: Color(0xFF67E8F9),
    readIconBackground: Color(0xFF14252F),
    readIconForeground: Color(0xFF6A8695),
    filterInactiveBackground: AppColors.darkSurface,
    filterInactiveBorder: AppColors.darkOutline,
    skeletonBase: Color(0xFF142A36),
    skeletonHighlight: Color(0xFF1F3E4E),
    emptyIllustrationBackground: Color(0xFF123542),
    emptyIllustrationHalo: Color(0xFF0D2530),
    errorIllustrationBackground: Color(0xFF3B1A1E),
    errorIllustrationHalo: Color(0xFF261216),
    unreadShadowPrimary: Color(0x42000000),
    unreadShadowAmbient: Color(0x24000000),
    readShadowAmbient: Color(0x18000000),
    expandedShadowPrimary: Color(0x58000000),
    activePillShadow: Color(0x3322D3EE),
    subtleControlShadow: Color(0x22000000),
    appBarDivider: AppColors.darkAppBarDivider,
    sheetGroupBackground: Color(0xFF0C1B23),
  );

  final Color unreadCardBackground;
  final Color readCardBackground;
  final Color unreadCardBorder;
  final Color readCardBorder;
  final Color expandedCardBorder;
  final Color unreadAccentBar;
  final Color unreadTitleText;
  final Color readTitleText;
  final Color metadataText;
  final Color bodyText;
  final Color expandedBodyBackground;
  final Color newBadgeBackground;
  final Color newBadgeBorder;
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
  final Color emptyIllustrationHalo;
  final Color errorIllustrationBackground;
  final Color errorIllustrationHalo;
  final Color unreadShadowPrimary;
  final Color unreadShadowAmbient;
  final Color readShadowAmbient;
  final Color expandedShadowPrimary;
  final Color activePillShadow;
  final Color subtleControlShadow;
  final Color appBarDivider;
  final Color sheetGroupBackground;

  List<BoxShadow> cardShadows({
    required bool isUnread,
    required bool isExpanded,
  }) {
    if (isExpanded) {
      return <BoxShadow>[
        BoxShadow(
          color: expandedShadowPrimary,
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: unreadShadowAmbient,
          blurRadius: 5,
          offset: const Offset(0, 2),
        ),
      ];
    }
    if (isUnread) {
      return <BoxShadow>[
        BoxShadow(
          color: unreadShadowPrimary,
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: unreadShadowAmbient,
          blurRadius: 3,
          offset: const Offset(0, 1),
        ),
      ];
    }
    return <BoxShadow>[
      BoxShadow(
        color: readShadowAmbient,
        blurRadius: 4,
        offset: const Offset(0, 1),
      ),
    ];
  }

  List<BoxShadow> pillShadows({required bool isSelected}) {
    if (isSelected) {
      return <BoxShadow>[
        BoxShadow(
          color: activePillShadow,
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ];
    }
    return <BoxShadow>[
      BoxShadow(
        color: subtleControlShadow,
        blurRadius: 3,
        offset: const Offset(0, 1),
      ),
    ];
  }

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
    Color? expandedCardBorder,
    Color? unreadAccentBar,
    Color? unreadTitleText,
    Color? readTitleText,
    Color? metadataText,
    Color? bodyText,
    Color? expandedBodyBackground,
    Color? newBadgeBackground,
    Color? newBadgeBorder,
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
    Color? emptyIllustrationHalo,
    Color? errorIllustrationBackground,
    Color? errorIllustrationHalo,
    Color? unreadShadowPrimary,
    Color? unreadShadowAmbient,
    Color? readShadowAmbient,
    Color? expandedShadowPrimary,
    Color? activePillShadow,
    Color? subtleControlShadow,
    Color? appBarDivider,
    Color? sheetGroupBackground,
  }) {
    return NoticeThemeColors(
      unreadCardBackground: unreadCardBackground ?? this.unreadCardBackground,
      readCardBackground: readCardBackground ?? this.readCardBackground,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      expandedCardBorder: expandedCardBorder ?? this.expandedCardBorder,
      unreadAccentBar: unreadAccentBar ?? this.unreadAccentBar,
      unreadTitleText: unreadTitleText ?? this.unreadTitleText,
      readTitleText: readTitleText ?? this.readTitleText,
      metadataText: metadataText ?? this.metadataText,
      bodyText: bodyText ?? this.bodyText,
      expandedBodyBackground:
          expandedBodyBackground ?? this.expandedBodyBackground,
      newBadgeBackground: newBadgeBackground ?? this.newBadgeBackground,
      newBadgeBorder: newBadgeBorder ?? this.newBadgeBorder,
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
      emptyIllustrationHalo:
          emptyIllustrationHalo ?? this.emptyIllustrationHalo,
      errorIllustrationBackground:
          errorIllustrationBackground ?? this.errorIllustrationBackground,
      errorIllustrationHalo:
          errorIllustrationHalo ?? this.errorIllustrationHalo,
      unreadShadowPrimary: unreadShadowPrimary ?? this.unreadShadowPrimary,
      unreadShadowAmbient: unreadShadowAmbient ?? this.unreadShadowAmbient,
      readShadowAmbient: readShadowAmbient ?? this.readShadowAmbient,
      expandedShadowPrimary:
          expandedShadowPrimary ?? this.expandedShadowPrimary,
      activePillShadow: activePillShadow ?? this.activePillShadow,
      subtleControlShadow: subtleControlShadow ?? this.subtleControlShadow,
      appBarDivider: appBarDivider ?? this.appBarDivider,
      sheetGroupBackground: sheetGroupBackground ?? this.sheetGroupBackground,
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
      expandedCardBorder: Color.lerp(
        expandedCardBorder,
        other.expandedCardBorder,
        t,
      )!,
      unreadAccentBar: Color.lerp(unreadAccentBar, other.unreadAccentBar, t)!,
      unreadTitleText: Color.lerp(unreadTitleText, other.unreadTitleText, t)!,
      readTitleText: Color.lerp(readTitleText, other.readTitleText, t)!,
      metadataText: Color.lerp(metadataText, other.metadataText, t)!,
      bodyText: Color.lerp(bodyText, other.bodyText, t)!,
      expandedBodyBackground: Color.lerp(
        expandedBodyBackground,
        other.expandedBodyBackground,
        t,
      )!,
      newBadgeBackground: Color.lerp(
        newBadgeBackground,
        other.newBadgeBackground,
        t,
      )!,
      newBadgeBorder: Color.lerp(newBadgeBorder, other.newBadgeBorder, t)!,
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
      emptyIllustrationHalo: Color.lerp(
        emptyIllustrationHalo,
        other.emptyIllustrationHalo,
        t,
      )!,
      errorIllustrationBackground: Color.lerp(
        errorIllustrationBackground,
        other.errorIllustrationBackground,
        t,
      )!,
      errorIllustrationHalo: Color.lerp(
        errorIllustrationHalo,
        other.errorIllustrationHalo,
        t,
      )!,
      unreadShadowPrimary: Color.lerp(
        unreadShadowPrimary,
        other.unreadShadowPrimary,
        t,
      )!,
      unreadShadowAmbient: Color.lerp(
        unreadShadowAmbient,
        other.unreadShadowAmbient,
        t,
      )!,
      readShadowAmbient: Color.lerp(
        readShadowAmbient,
        other.readShadowAmbient,
        t,
      )!,
      expandedShadowPrimary: Color.lerp(
        expandedShadowPrimary,
        other.expandedShadowPrimary,
        t,
      )!,
      activePillShadow: Color.lerp(
        activePillShadow,
        other.activePillShadow,
        t,
      )!,
      subtleControlShadow: Color.lerp(
        subtleControlShadow,
        other.subtleControlShadow,
        t,
      )!,
      appBarDivider: Color.lerp(appBarDivider, other.appBarDivider, t)!,
      sheetGroupBackground: Color.lerp(
        sheetGroupBackground,
        other.sheetGroupBackground,
        t,
      )!,
    );
  }
}
