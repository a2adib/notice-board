import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/localization/app_locales.dart';
import 'package:notice_board/app/theme/app_spacing.dart';
import 'package:notice_board/app/theme/theme_mode_provider.dart';
import 'package:notice_board/core/extensions/build_context_extensions.dart';
import 'package:notice_board/core/utils/debug_failure_simulator.dart';

class PreferencesAndDebugSheet extends ConsumerWidget {
  const PreferencesAndDebugSheet({
    super.key,
    this.showDebugSection = kDebugMode,
  });

  final bool showDebugSection;

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const PreferencesAndDebugSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final noticeColors = context.noticeColors;
    final currentLocale = context.locale;
    final selectedLocale = currentLocale.languageCode == 'bn'
        ? AppLocales.bangla
        : AppLocales.english;
    final themeMode = ref.watch(appThemeModeProvider);
    final debugConfig = ref.watch(debugFailureSimulatorProvider);
    final debugNotifier = ref.read(debugFailureSimulatorProvider.notifier);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: context.colorScheme.outline,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  context.tr('preferences.title'),
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Tooltip(
                message: context.tr('common.close'),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: noticeColors.sheetGroupBackground,
                      shape: BoxShape.circle,
                      border: Border.all(color: noticeColors.readCardBorder),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.tr('preferences.language_label'),
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _ConcentricSegmentedTrack<Locale>(
            options: <({Locale value, String label})>[
              (
                value: AppLocales.english,
                label: context.tr('preferences.english'),
              ),
              (
                value: AppLocales.bangla,
                label: context.tr('preferences.bangla'),
              ),
            ],
            selectedValue: selectedLocale,
            onSelected: (locale) => unawaited(context.setLocale(locale)),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.tr('preferences.theme_label'),
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          _ConcentricSegmentedTrack<ThemeMode>(
            options: <({ThemeMode value, String label})>[
              (
                value: ThemeMode.system,
                label: context.tr('preferences.theme_system'),
              ),
              (
                value: ThemeMode.light,
                label: context.tr('preferences.theme_light'),
              ),
              (
                value: ThemeMode.dark,
                label: context.tr('preferences.theme_dark'),
              ),
            ],
            selectedValue: themeMode,
            onSelected: (mode) {
              unawaited(
                ref.read(appThemeModeProvider.notifier).setThemeMode(mode),
              );
            },
          ),
          if (showDebugSection) ...<Widget>[
            const SizedBox(height: AppSpacing.xl),
            Text(
              context.tr('debug.section_title'),
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.tr('debug.section_subtitle'),
              style: context.textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.md),
            Material(
              color: noticeColors.sheetGroupBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                side: BorderSide(color: noticeColors.readCardBorder),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SwitchListTile(
                    key: const ValueKey<String>('debug_fail_next_load_switch'),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.xxs,
                    ),
                    title: Text(
                      context.tr('debug.fail_next_load'),
                      style: context.textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      context.tr('debug.fail_next_load_hint'),
                      style: context.textTheme.bodySmall,
                    ),
                    value: debugConfig.failNextLoad,
                    onChanged: (value) {
                      debugNotifier.setFailNextLoad(enabled: value);
                    },
                  ),
                  Divider(height: 1, color: noticeColors.readCardBorder),
                  SwitchListTile(
                    key: const ValueKey<String>(
                      'debug_fail_next_single_switch',
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.xxs,
                    ),
                    title: Text(
                      context.tr('debug.fail_next_single_save'),
                      style: context.textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      context.tr('debug.fail_next_single_save_hint'),
                      style: context.textTheme.bodySmall,
                    ),
                    value: debugConfig.failNextIndividualSave,
                    onChanged: (value) {
                      debugNotifier.setFailNextIndividualSave(enabled: value);
                    },
                  ),
                  Divider(height: 1, color: noticeColors.readCardBorder),
                  SwitchListTile(
                    key: const ValueKey<String>('debug_fail_next_bulk_switch'),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.xxs,
                    ),
                    title: Text(
                      context.tr('debug.fail_next_bulk_save'),
                      style: context.textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      context.tr('debug.fail_next_bulk_save_hint'),
                      style: context.textTheme.bodySmall,
                    ),
                    value: debugConfig.failNextMarkAllSave,
                    onChanged: (value) {
                      debugNotifier.setFailNextMarkAllSave(enabled: value);
                    },
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Full-width segmented selector using concentric corner radii (12px outer track
/// with 4px inset padding -> 8px inner segment pill + soft elevation shadow).
class _ConcentricSegmentedTrack<T> extends StatelessWidget {
  const _ConcentricSegmentedTrack({
    required this.options,
    required this.selectedValue,
    required this.onSelected,
  });

  final List<({T value, String label})> options;
  final T selectedValue;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: noticeColors.sheetGroupBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: noticeColors.readCardBorder),
      ),
      child: Row(
        children: <Widget>[
          for (final option in options)
            Expanded(
              child: _SegmentOption(
                label: option.label,
                isSelected: option.value == selectedValue,
                onTap: () => onSelected(option.value),
              ),
            ),
        ],
      ),
    );
  }
}

class _SegmentOption extends StatelessWidget {
  const _SegmentOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final noticeColors = context.noticeColors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        constraints: const BoxConstraints(minHeight: 40),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? noticeColors.unreadCardBackground
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          border: isSelected
              ? Border.all(color: noticeColors.unreadCardBorder)
              : null,
          boxShadow: isSelected
              ? noticeColors.pillShadows(isSelected: false)
              : null,
        ),
        child: Text(
          label,
          style: context.textTheme.labelLarge?.copyWith(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.onSurfaceVariant,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
