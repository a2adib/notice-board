import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/localization/app_locales.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/app/theme/theme_mode_provider.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';

class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({
    required this.activeFilter,
    required this.onFilterSelected,
    super.key,
  });

  final NoticeFilter activeFilter;
  final ValueChanged<NoticeFilter> onFilterSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBangla = context.locale.languageCode == 'bn';
    final isDark = context.theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: <Widget>[
                for (final filter in NoticeFilter.values)
                  _FilterPill(
                    key: ValueKey<String>('filter_chip_${filter.name}'),
                    label: context.tr(filter.translationKey),
                    isSelected: activeFilter == filter,
                    onTap: () => onFilterSelected(filter),
                  ),
              ],
            ),
          ),
          _QuickLocaleButton(
            isBangla: isBangla,
            onPressed: () {
              final nextLocale = isBangla
                  ? AppLocales.english
                  : AppLocales.bangla;
              unawaited(context.setLocale(nextLocale));
            },
          ),
          const SizedBox(width: AppSpacing.sm),
          _QuickThemeButton(
            isDark: isDark,
            onPressed: () {
              ref
                  .read(appThemeModeProvider.notifier)
                  .toggleLightDark(currentBrightness: context.theme.brightness);
            },
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final noticeColors = context.noticeColors;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: 64,
            minHeight: AppSpacing.minTouchTarget,
          ),
          child: Center(
            widthFactor: 1,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              height: AppSpacing.controlHeight,
              decoration: BoxDecoration(
                color: isSelected
                    ? colorScheme.primary
                    : noticeColors.filterInactiveBackground,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                border: Border.all(
                  color: isSelected
                      ? colorScheme.primary
                      : noticeColors.filterInactiveBorder,
                ),
                boxShadow: noticeColors.pillShadows(isSelected: isSelected),
              ),
              child: Material(
                color: Colors.transparent,
                shape: const StadiumBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  customBorder: const StadiumBorder(),
                  excludeFromSemantics: true,
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: Center(
                      widthFactor: 1,
                      child: Text(
                        label,
                        style: context.textTheme.labelLarge?.copyWith(
                          color: isSelected
                              ? colorScheme.onPrimary
                              : colorScheme.onSurfaceVariant,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickLocaleButton extends StatelessWidget {
  const _QuickLocaleButton({required this.isBangla, required this.onPressed});

  final bool isBangla;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;

    return Tooltip(
      message: context.tr('preferences.language_toggle_tooltip'),
      child: GestureDetector(
        key: const ValueKey<String>('quick_locale_toggle'),
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: AppSpacing.minTouchTarget,
            minHeight: AppSpacing.minTouchTarget,
          ),
          child: Center(
            widthFactor: 1,
            child: Container(
              height: AppSpacing.controlHeight,
              decoration: BoxDecoration(
                color: noticeColors.filterInactiveBackground,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                border: Border.all(color: noticeColors.filterInactiveBorder),
                boxShadow: noticeColors.pillShadows(isSelected: false),
              ),
              child: Material(
                color: Colors.transparent,
                shape: const StadiumBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  customBorder: const StadiumBorder(),
                  excludeFromSemantics: true,
                  onTap: onPressed,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Center(
                      widthFactor: 1,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            Icons.translate_rounded,
                            size: 14,
                            color: context.colorScheme.primary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            isBangla
                                ? context.tr('preferences.english_short')
                                : context.tr('preferences.bangla_short'),
                            style: context.textTheme.labelMedium?.copyWith(
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickThemeButton extends StatelessWidget {
  const _QuickThemeButton({required this.isDark, required this.onPressed});

  final bool isDark;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;

    return Tooltip(
      message: context.tr('preferences.theme_toggle_tooltip'),
      child: GestureDetector(
        key: const ValueKey<String>('quick_theme_toggle'),
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: AppSpacing.controlHeight,
            minHeight: AppSpacing.minTouchTarget,
          ),
          child: Center(
            widthFactor: 1,
            child: Container(
              width: AppSpacing.controlHeight,
              height: AppSpacing.controlHeight,
              decoration: BoxDecoration(
                color: noticeColors.filterInactiveBackground,
                shape: BoxShape.circle,
                border: Border.all(color: noticeColors.filterInactiveBorder),
                boxShadow: noticeColors.pillShadows(isSelected: false),
              ),
              child: Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  excludeFromSemantics: true,
                  onTap: onPressed,
                  child: Center(
                    child: Icon(
                      isDark
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_outlined,
                      size: 18,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
