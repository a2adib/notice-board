import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_board/features/notices/domain/entities/notices_feed.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

class GetNoticesUseCase {
  const GetNoticesUseCase(this._repository);

  final NoticeRepository _repository;

  Future<Result<NoticesFeed>> call({NoticeFilter filter = NoticeFilter.all}) {
    return _repository.getNotices(filter: filter);
  }
}
