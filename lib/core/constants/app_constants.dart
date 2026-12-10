abstract final class AppConstants {
  static const String noticesRoutePath = '/';
  static const String noticesRouteName = 'notices';

  static const String translationsPath = 'assets/translations';
  static const String noticesSeedAssetPath = 'assets/data/notices.json';

  static const String persistedReadStatesKey =
      'persisted_notice_read_states_v1';
  static const String persistedAllMarkedReadKey =
      'persisted_all_marked_read_v1';
  static const String persistedThemeModeKey = 'persisted_theme_mode_v1';

  static const String mockBaseUrl = 'https://mock.10minuteschool.local';
  static const String noticesEndpoint = '/notices';
  static const String markAllReadEndpoint = '/notices/read-all';

  static const Duration initialLoadDelay = Duration(seconds: 5);
  static const Duration normalRequestDelay = Duration(milliseconds: 500);

  static const double maxContentWidth = 680;
}
