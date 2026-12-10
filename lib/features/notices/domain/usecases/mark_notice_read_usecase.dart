import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

class MarkNoticeReadUseCase {
  const MarkNoticeReadUseCase(this._repository);

  final NoticeRepository _repository;

  Future<Result<void>> call(String noticeId) {
    return _repository.markNoticeAsRead(noticeId);
  }
}
