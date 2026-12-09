import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_read_response_model.freezed.dart';
part 'mark_read_response_model.g.dart';

@freezed
abstract class MarkReadResponseModel with _$MarkReadResponseModel {
  const factory MarkReadResponseModel({
    required String id,
    @JsonKey(name: 'is_read') required bool isRead,
  }) = _MarkReadResponseModel;

  factory MarkReadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MarkReadResponseModelFromJson(json);
}
