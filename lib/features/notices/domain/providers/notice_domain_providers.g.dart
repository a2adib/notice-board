// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_domain_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Domain-level repository provider contract.
/// Concrete data-layer wiring is injected at the `lib/app/di/` composition root
/// so neither `domain` nor `presentation` ever imports `data`.

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

/// Domain-level repository provider contract.
/// Concrete data-layer wiring is injected at the `lib/app/di/` composition root
/// so neither `domain` nor `presentation` ever imports `data`.

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// Domain-level repository provider contract.
  /// Concrete data-layer wiring is injected at the `lib/app/di/` composition root
  /// so neither `domain` nor `presentation` ever imports `data`.
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'c01e4bcf01b9fe76d6dc44e51410bae7c607c26f';

@ProviderFor(getNoticesUseCase)
final getNoticesUseCaseProvider = GetNoticesUseCaseProvider._();

final class GetNoticesUseCaseProvider
    extends
        $FunctionalProvider<
          GetNoticesUseCase,
          GetNoticesUseCase,
          GetNoticesUseCase
        >
    with $Provider<GetNoticesUseCase> {
  GetNoticesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetNoticesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetNoticesUseCase create(Ref ref) {
    return getNoticesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNoticesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNoticesUseCase>(value),
    );
  }
}

String _$getNoticesUseCaseHash() => r'1cdc244eecbfc885226c2fe6d579300f6f267971';

@ProviderFor(markNoticeReadUseCase)
final markNoticeReadUseCaseProvider = MarkNoticeReadUseCaseProvider._();

final class MarkNoticeReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkNoticeReadUseCase,
          MarkNoticeReadUseCase,
          MarkNoticeReadUseCase
        >
    with $Provider<MarkNoticeReadUseCase> {
  MarkNoticeReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markNoticeReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markNoticeReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkNoticeReadUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkNoticeReadUseCase create(Ref ref) {
    return markNoticeReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkNoticeReadUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkNoticeReadUseCase>(value),
    );
  }
}

String _$markNoticeReadUseCaseHash() =>
    r'79083af5bebf3d3f03837552ede9a7d71d3290eb';

@ProviderFor(markAllNoticesReadUseCase)
final markAllNoticesReadUseCaseProvider = MarkAllNoticesReadUseCaseProvider._();

final class MarkAllNoticesReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkAllNoticesReadUseCase,
          MarkAllNoticesReadUseCase,
          MarkAllNoticesReadUseCase
        >
    with $Provider<MarkAllNoticesReadUseCase> {
  MarkAllNoticesReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllNoticesReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllNoticesReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkAllNoticesReadUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAllNoticesReadUseCase create(Ref ref) {
    return markAllNoticesReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllNoticesReadUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllNoticesReadUseCase>(value),
    );
  }
}

String _$markAllNoticesReadUseCaseHash() =>
    r'faab93ff3632224fbb78aaccf7a1dd7fd9a50747';
