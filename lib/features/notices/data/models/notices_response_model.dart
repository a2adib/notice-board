import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/features/notices/data/models/notice_model.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';

part 'notices_response_model.freezed.dart';
part 'notices_response_model.g.dart';

@freezed
abstract class NoticesResponseModel with _$NoticesResponseModel {
  const NoticesResponseModel._();

  @JsonSerializable(explicitToJson: true)
  const factory NoticesResponseModel({
    @JsonKey(name: 'server_time') required String serverTime,
    required List<NoticeModel> notices,
  }) = _NoticesResponseModel;

  factory NoticesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseModelFromJson(json);

  NoticesFeed toEntity() {
    return NoticesFeed(
      serverTime:
          DateTime.tryParse(serverTime) ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      notices: notices.map((model) => model.toEntity()).toList(growable: false),
    );
  }
}
