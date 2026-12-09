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
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.xl),
        ),
      ),
      builder: (_) => const PreferencesAndDebugSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = context.locale;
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
              width: 40,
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
                  'preferences.title'.tr(),
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'common.close'.tr(),
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'preferences.language_label'.tr(),
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SegmentedButton<Locale>(
            segments: <ButtonSegment<Locale>>[
              ButtonSegment<Locale>(
                value: AppLocales.english,
                label: Text('preferences.english'.tr()),
              ),
              ButtonSegment<Locale>(
                value: AppLocales.bangla,
                label: Text('preferences.bangla'.tr()),
              ),
            ],
            selected: <Locale>{
              currentLocale.languageCode == 'bn'
                  ? AppLocales.bangla
                  : AppLocales.english,
            },
            onSelectionChanged: (selection) {
              unawaited(context.setLocale(selection.first));
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'preferences.theme_label'.tr(),
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SegmentedButton<ThemeMode>(
            segments: <ButtonSegment<ThemeMode>>[
              ButtonSegment<ThemeMode>(
                value: ThemeMode.system,
                label: Text('preferences.theme_system'.tr()),
              ),
              ButtonSegment<ThemeMode>(
                value: ThemeMode.light,
                label: Text('preferences.theme_light'.tr()),
              ),
              ButtonSegment<ThemeMode>(
                value: ThemeMode.dark,
                label: Text('preferences.theme_dark'.tr()),
              ),
            ],
            selected: <ThemeMode>{themeMode},
            onSelectionChanged: (selection) {
              unawaited(
                ref
                    .read(appThemeModeProvider.notifier)
                    .setThemeMode(selection.first),
              );
            },
          ),
          if (showDebugSection) ...<Widget>[
            const SizedBox(height: AppSpacing.xl),
            const Divider(),
            const SizedBox(height: AppSpacing.md),
            Text(
              'debug.section_title'.tr(),
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'debug.section_subtitle'.tr(),
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              key: const ValueKey<String>('debug_fail_next_load_switch'),
              contentPadding: EdgeInsets.zero,
              title: Text('debug.fail_next_load'.tr()),
              subtitle: Text('debug.fail_next_load_hint'.tr()),
              value: debugConfig.failNextLoad,
              onChanged: (value) {
                debugNotifier.setFailNextLoad(enabled: value);
              },
            ),
            SwitchListTile(
              key: const ValueKey<String>('debug_fail_next_single_switch'),
              contentPadding: EdgeInsets.zero,
              title: Text('debug.fail_next_single_save'.tr()),
              subtitle: Text('debug.fail_next_single_save_hint'.tr()),
              value: debugConfig.failNextIndividualSave,
              onChanged: (value) {
                debugNotifier.setFailNextIndividualSave(enabled: value);
              },
            ),
            SwitchListTile(
              key: const ValueKey<String>('debug_fail_next_bulk_switch'),
              contentPadding: EdgeInsets.zero,
              title: Text('debug.fail_next_bulk_save'.tr()),
              subtitle: Text('debug.fail_next_bulk_save_hint'.tr()),
              value: debugConfig.failNextMarkAllSave,
              onChanged: (value) {
                debugNotifier.setFailNextMarkAllSave(enabled: value);
              },
            ),
          ],
        ],
      ),
    );
  }
}
