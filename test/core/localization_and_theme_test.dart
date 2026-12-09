import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/app/di/app_providers.dart';
import 'package:notice_board/app/theme/app_theme.dart';
import 'package:notice_board/app/theme/notice_theme_colors.dart';
import 'package:notice_board/app/theme/theme_mode_provider.dart';
import 'package:notice_board/core/errors/failure_localization.dart';
import 'package:notice_board/core/errors/failures.dart';
import 'package:notice_board/core/utils/notice_time_formatter.dart';
import 'package:shared_preferences/shared_preferences.dart';

Map<String, String> flattenTranslationKeys(
  Map<String, dynamic> json, [
  String prefix = '',
]) {
  final result = <String, String>{};
  for (final entry in json.entries) {
    final fullKey = prefix.isEmpty ? entry.key : '$prefix.${entry.key}';
    final value = entry.value;
    if (value is Map<String, dynamic>) {
      result.addAll(flattenTranslationKeys(value, fullKey));
    } else if (value is String) {
      result[fullKey] = value;
    }
  }
  return result;
}

double wcagContrastRatio(Color foreground, Color background) {
  double channelLuminance(double channel) {
    return channel <= 0.03928
        ? channel / 12.92
        : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();
  }

  double relativeLuminance(Color color) {
    final r = channelLuminance(color.r);
    final g = channelLuminance(color.g);
    final b = channelLuminance(color.b);
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  }

  final l1 = relativeLuminance(foreground);
  final l2 = relativeLuminance(background);
  final lighter = math.max(l1, l2);
  final darker = math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  group('Phase 5 — Localization, Formatting, Themes & Error Mapping', () {
    late Map<String, String> enKeys;
    late Map<String, String> bnKeys;

    setUpAll(() async {
      final enJson = jsonDecode(
        await File('assets/translations/en.json').readAsString(),
      ) as Map<String, dynamic>;
      final bnJson = jsonDecode(
        await File('assets/translations/bn.json').readAsString(),
      ) as Map<String, dynamic>;
      enKeys = flattenTranslationKeys(enJson);
      bnKeys = flattenTranslationKeys(bnJson);
    });

    test('en.json and bn.json have 100% key parity and no blank values', () {
      expect(enKeys.keys.toSet(), equals(bnKeys.keys.toSet()));
      for (final entry in enKeys.entries) {
        expect(
          entry.value.trim(),
          isNotEmpty,
          reason: 'English key "${entry.key}" must not be blank.',
        );
      }
      for (final entry in bnKeys.entries) {
        expect(
          entry.value.trim(),
          isNotEmpty,
          reason: 'Bangla key "${entry.key}" must not be blank.',
        );
      }
    });

    test('every Failure variant maps to existing localized title and subtitle keys', () {
      const failures = <Failure>[
        Failure.network(),
        Failure.server(),
        Failure.cache(),
        Failure.unexpected(),
      ];

      for (final failure in failures) {
        expect(enKeys.containsKey(failure.loadErrorTitleKey), isTrue);
        expect(bnKeys.containsKey(failure.loadErrorTitleKey), isTrue);
        expect(enKeys.containsKey(failure.loadErrorSubtitleKey), isTrue);
        expect(bnKeys.containsKey(failure.loadErrorSubtitleKey), isTrue);
      }
    });

    test('NoticeTimeFormatter formats 12-hour timestamps and localizes Bangla digits', () {
      expect(
        NoticeTimeFormatter.formatPublishedTime(
          '00:00:00',
          languageCode: 'en',
          amLabel: 'AM',
          pmLabel: 'PM',
        ),
        '12:00 AM',
      );
      expect(
        NoticeTimeFormatter.formatPublishedTime(
          '09:45:00',
          languageCode: 'en',
          amLabel: 'AM',
          pmLabel: 'PM',
        ),
        '9:45 AM',
      );
      expect(
        NoticeTimeFormatter.formatPublishedTime(
          '12:00:00',
          languageCode: 'en',
          amLabel: 'AM',
          pmLabel: 'PM',
        ),
        '12:00 PM',
      );
      expect(
        NoticeTimeFormatter.formatPublishedTime(
          '16:00:01',
          languageCode: 'bn',
          amLabel: 'পূর্বাহ্ণ',
          pmLabel: 'অপরাহ্ণ',
        ),
        '৪:০০ অপরাহ্ণ',
      );
      expect(NoticeTimeFormatter.formatNumber(12, languageCode: 'bn'), '১২');
      expect(NoticeTimeFormatter.formatNumber(12, languageCode: 'en'), '12');
    });

    test('Light and Dark themes use Material 3, register NoticeThemeColors, and meet WCAG AA text contrast', () {
      final light = AppTheme.light;
      final dark = AppTheme.dark;

      expect(light.useMaterial3, isTrue);
      expect(dark.useMaterial3, isTrue);

      final lightColors = light.extension<NoticeThemeColors>();
      final darkColors = dark.extension<NoticeThemeColors>();
      expect(lightColors, isNotNull);
      expect(darkColors, isNotNull);

      // Unread & read titles and body text must meet WCAG AA (>= 4.5:1) in both themes.
      expect(
        wcagContrastRatio(
          lightColors!.unreadTitleText,
          lightColors.unreadCardBackground,
        ),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        wcagContrastRatio(
          lightColors.readTitleText,
          lightColors.readCardBackground,
        ),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        wcagContrastRatio(lightColors.bodyText, lightColors.readCardBackground),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        wcagContrastRatio(
          darkColors!.unreadTitleText,
          darkColors.unreadCardBackground,
        ),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        wcagContrastRatio(
          darkColors.readTitleText,
          darkColors.readCardBackground,
        ),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        wcagContrastRatio(darkColors.bodyText, darkColors.readCardBackground),
        greaterThanOrEqualTo(4.5),
      );

      // Verify ThemeExtension lerp and copyWith execute cleanly.
      final lerped = lightColors.lerp(darkColors, 0.5);
      expect(
        lerped.unreadCardBackground,
        isNot(lightColors.unreadCardBackground),
      );
      final copied = lightColors.copyWith(unreadAccentBar: Colors.teal);
      expect(copied.unreadAccentBar, Colors.teal);
    });

    test(
      'AppThemeMode persists theme changes across simulated restarts',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final prefs = await SharedPreferences.getInstance();

        final session1 = ProviderContainer(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        );
        expect(session1.read(appThemeModeProvider), ThemeMode.system);

        await session1
            .read(appThemeModeProvider.notifier)
            .setThemeMode(ThemeMode.dark);
        expect(session1.read(appThemeModeProvider), ThemeMode.dark);
        session1.dispose();

        final session2 = ProviderContainer(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        );
        addTearDown(session2.dispose);
        expect(session2.read(appThemeModeProvider), ThemeMode.dark);
      },
    );
  });
}
