import 'package:notice_board/core/utils/result.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

class MarkAllNoticesReadUseCase {
  const MarkAllNoticesReadUseCase(this._repository);

  final NoticeRepository _repository;

  Future<Result<int>> call() {
    return _repository.markAllNoticesAsRead();
  }
}
