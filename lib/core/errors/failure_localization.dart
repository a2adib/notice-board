import 'package:notice_board/core/errors/failures.dart';

/// Maps domain [Failure] types to safe user-facing localization keys so raw
/// technical errors or exceptions are never exposed in widgets.
extension FailureLocalizationExtension on Failure {
  String get loadErrorTitleKey => 'notices.error.load_failed_title';

  String get loadErrorSubtitleKey {
    return switch (this) {
      NetworkFailure() => 'notices.error.load_failed_subtitle',
      ServerFailure() => 'notices.error.load_failed_subtitle',
      CacheFailure() => 'notices.error.cache_failed_subtitle',
      UnexpectedFailure() => 'notices.error.unexpected_failed_subtitle',
    };
  }
}
