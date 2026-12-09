import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';

part 'notice.freezed.dart';

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
  }) = _Notice;

  String localizedTitle(String languageCode) {
    if (languageCode == 'bn' && titleBn.trim().isNotEmpty) {
      return titleBn;
    }
    return titleEn;
  }

  String localizedBody(String languageCode) {
    if (languageCode == 'bn' && bodyBn.trim().isNotEmpty) {
      return bodyBn;
    }
    return bodyEn;
  }
}
