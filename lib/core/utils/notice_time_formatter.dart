abstract final class NoticeTimeFormatter {
  static const List<String> _banglaDigits = <String>[
    '০',
    '১',
    '২',
    '৩',
    '৪',
    '৫',
    '৬',
    '৭',
    '৮',
    '৯',
  ];

  /// Formats an integer count using localized digits (`6` -> `৬` in Bangla).
  static String formatNumber(int value, {required String languageCode}) {
    final raw = value.toString();
    if (languageCode != 'bn') {
      return raw;
    }
    return localizeDigits(raw, languageCode: languageCode);
  }

  /// Converts ASCII digits in [input] to Bangla digits when [languageCode] is `bn`.
  static String localizeDigits(String input, {required String languageCode}) {
    if (languageCode != 'bn') {
      return input;
    }

    final buffer = StringBuffer();
    for (final codeUnit in input.codeUnits) {
      if (codeUnit >= 48 && codeUnit <= 57) {
        buffer.write(_banglaDigits[codeUnit - 48]);
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }

  /// Formats an `HH:mm:ss` or `HH:mm` time string into a human-friendly 12-hour
  /// representation (e.g. `09:45:00` -> `9:45 AM` or `৯:৪৫ পূর্বাহ্ণ`).
  static String formatPublishedTime(
    String rawTime, {
    required String languageCode,
    required String amLabel,
    required String pmLabel,
  }) {
    final parts = rawTime.trim().split(':');
    if (parts.length < 2) {
      return localizeDigits(rawTime, languageCode: languageCode);
    }

    final hour24 = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour24 == null ||
        minute == null ||
        hour24 < 0 ||
        hour24 > 23 ||
        minute < 0 ||
        minute > 59) {
      return localizeDigits(rawTime, languageCode: languageCode);
    }

    final isPm = hour24 >= 12;
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final minutePadded = minute.toString().padLeft(2, '0');
    final formattedClock = localizeDigits(
      '$hour12:$minutePadded',
      languageCode: languageCode,
    );
    final period = isPm ? pmLabel : amLabel;

    return '$formattedClock $period';
  }
}
