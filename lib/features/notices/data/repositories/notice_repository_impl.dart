import 'package:notice_board/core/errors/exceptions.dart';
import 'package:notice_board/core/errors/failures.dart';
import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:notice_board/features/notices/data/datasources/notice_remote_datasource.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final NoticeRemoteDataSource remoteDataSource;
  final NoticeLocalDataSource localDataSource;

  final Set<String> _knownNoticeIds = <String>{};

  @override
  Future<Result<NoticesFeed>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    try {
      final response = await remoteDataSource.getNotices(filter: filter);
      for (final notice in response.notices) {
        _knownNoticeIds.add(notice.id);
      }
      return Success<NoticesFeed>(response.toEntity());
    } on NetworkException {
      return const FailureResult<NoticesFeed>(Failure.network());
    } on ServerException {
      return const FailureResult<NoticesFeed>(Failure.server());
    } on CacheException {
      return const FailureResult<NoticesFeed>(Failure.cache());
    } on Object {
      return const FailureResult<NoticesFeed>(Failure.unexpected());
    }
  }

  @override
  Future<Result<void>> markNoticeAsRead(String noticeId) async {
    try {
      final response = await remoteDataSource.markNoticeAsRead(noticeId);
      _knownNoticeIds.add(response.id);

      // Persist locally ONLY after the server-side mock operation succeeds.
      await localDataSource.saveNoticeReadState(
        noticeId: response.id,
        isRead: response.isRead,
      );
      return const Success<void>(null);
    } on NetworkException {
      return const FailureResult<void>(Failure.network());
    } on ServerException {
      return const FailureResult<void>(Failure.server());
    } on CacheException {
      return const FailureResult<void>(Failure.cache());
    } on Object {
      return const FailureResult<void>(Failure.unexpected());
    }
  }

  @override
  Future<Result<int>> markAllNoticesAsRead() async {
    try {
      final response = await remoteDataSource.markAllNoticesAsRead();

      // Persist locally ONLY after the server-side bulk operation succeeds.
      await localDataSource.saveAllMarkedRead(knownNoticeIds: _knownNoticeIds);
      return Success<int>(response.updated);
    } on NetworkException {
      return const FailureResult<int>(Failure.network());
    } on ServerException {
      return const FailureResult<int>(Failure.server());
    } on CacheException {
      return const FailureResult<int>(Failure.cache());
    } on Object {
      return const FailureResult<int>(Failure.unexpected());
    }
  }
}
