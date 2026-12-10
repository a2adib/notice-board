import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/domain/usecases/get_notices_usecase.dart';
import 'package:notice_board/features/notices/domain/usecases/mark_all_notices_read_usecase.dart';
import 'package:notice_board/features/notices/domain/usecases/mark_notice_read_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_domain_providers.g.dart';

/// Domain-level repository provider contract.
/// Concrete data-layer wiring is injected at the `lib/app/di/` composition root
/// so neither `domain` nor `presentation` ever imports `data`.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden at the composition root.',
  );
}

@riverpod
GetNoticesUseCase getNoticesUseCase(Ref ref) {
  return GetNoticesUseCase(ref.watch(noticeRepositoryProvider));
}

@riverpod
MarkNoticeReadUseCase markNoticeReadUseCase(Ref ref) {
  return MarkNoticeReadUseCase(ref.watch(noticeRepositoryProvider));
}

@riverpod
MarkAllNoticesReadUseCase markAllNoticesReadUseCase(Ref ref) {
  return MarkAllNoticesReadUseCase(ref.watch(noticeRepositoryProvider));
}
