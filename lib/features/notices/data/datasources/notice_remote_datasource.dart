import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/errors/exceptions.dart';
import 'package:notice_board/features/notices/data/models/mark_all_read_response_model.dart';
import 'package:notice_board/features/notices/data/models/mark_read_response_model.dart';
import 'package:notice_board/features/notices/data/models/notices_response_model.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';

abstract interface class NoticeRemoteDataSource {
  Future<NoticesResponseModel> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  });

  Future<MarkReadResponseModel> markNoticeAsRead(String noticeId);

  Future<MarkAllReadResponseModel> markAllNoticesAsRead();
}

class NoticeRemoteDataSourceImpl implements NoticeRemoteDataSource {
  const NoticeRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<NoticesResponseModel> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    try {
      final response = await _dio.get<Object?>(
        AppConstants.noticesEndpoint,
        queryParameters: filter == NoticeFilter.unread
            ? const <String, String>{'filter': 'unread'}
            : null,
      );
      return NoticesResponseModel.fromJson(_decodeJsonMap(response.data));
    } on DioException catch (error) {
      throw _mapDioException(error);
    }
  }

  @override
  Future<MarkReadResponseModel> markNoticeAsRead(String noticeId) async {
    try {
      final encodedId = Uri.encodeComponent(noticeId);
      final response = await _dio.post<Object?>(
        '${AppConstants.noticesEndpoint}/$encodedId/read',
      );
      return MarkReadResponseModel.fromJson(_decodeJsonMap(response.data));
    } on DioException catch (error) {
      throw _mapDioException(error);
    }
  }

  @override
  Future<MarkAllReadResponseModel> markAllNoticesAsRead() async {
    try {
      final response = await _dio.post<Object?>(
        AppConstants.markAllReadEndpoint,
      );
      return MarkAllReadResponseModel.fromJson(_decodeJsonMap(response.data));
    } on DioException catch (error) {
      throw _mapDioException(error);
    }
  }

  Map<String, dynamic> _decodeJsonMap(Object? raw) {
    if (raw is Map<String, dynamic>) {
      return raw;
    }
    if (raw is String) {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    }
    throw const ServerException('Unexpected response payload shape.');
  }

  AppException _mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkException();
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        return ServerException(
          'Remote notice operation failed.',
          error.response?.statusCode,
        );
    }
  }
}
