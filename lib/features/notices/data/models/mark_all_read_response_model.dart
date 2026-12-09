import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_all_read_response_model.freezed.dart';
part 'mark_all_read_response_model.g.dart';

@freezed
abstract class MarkAllReadResponseModel with _$MarkAllReadResponseModel {
  const factory MarkAllReadResponseModel({required int updated}) =
      _MarkAllReadResponseModel;

  factory MarkAllReadResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MarkAllReadResponseModelFromJson(json);
}
