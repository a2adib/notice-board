// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_selectors.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reactive count of unread notices across the entire notice board.

@ProviderFor(unreadNoticesCount)
final unreadNoticesCountProvider = UnreadNoticesCountProvider._();

/// Reactive count of unread notices across the entire notice board.

final class UnreadNoticesCountProvider
    extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Reactive count of unread notices across the entire notice board.
  UnreadNoticesCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadNoticesCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadNoticesCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadNoticesCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadNoticesCountHash() =>
    r'fcd78b87328462d67884ca2ea9776608ebaa8503';

/// Currently selected filter (`All` or `Unread`).

@ProviderFor(activeNoticeFilter)
final activeNoticeFilterProvider = ActiveNoticeFilterProvider._();

/// Currently selected filter (`All` or `Unread`).

final class ActiveNoticeFilterProvider
    extends $FunctionalProvider<NoticeFilter, NoticeFilter, NoticeFilter>
    with $Provider<NoticeFilter> {
  /// Currently selected filter (`All` or `Unread`).
  ActiveNoticeFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeNoticeFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeNoticeFilterHash();

  @$internal
  @override
  $ProviderElement<NoticeFilter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeFilter create(Ref ref) {
    return activeNoticeFilter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$activeNoticeFilterHash() =>
    r'e307a9ed766a9ed67cb0ef7230d67dc929bb2179';

/// Whether the "Mark all read" action should be enabled.

@ProviderFor(canMarkAllRead)
final canMarkAllReadProvider = CanMarkAllReadProvider._();

/// Whether the "Mark all read" action should be enabled.

final class CanMarkAllReadProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the "Mark all read" action should be enabled.
  CanMarkAllReadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'canMarkAllReadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$canMarkAllReadHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return canMarkAllRead(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$canMarkAllReadHash() => r'4d62888037681972294c7f7c064089fd52fc1427';

/// Filtered list of notices for display.
///
/// When `NoticeFilter.unread` is active and the student taps an unread notice,
/// that currently expanded notice remains visible in place until collapsed,
/// replaced by another expanded notice, refreshed, or filter-switched so the
/// card does not vanish while the student is reading its body.

@ProviderFor(visibleNotices)
final visibleNoticesProvider = VisibleNoticesProvider._();

/// Filtered list of notices for display.
///
/// When `NoticeFilter.unread` is active and the student taps an unread notice,
/// that currently expanded notice remains visible in place until collapsed,
/// replaced by another expanded notice, refreshed, or filter-switched so the
/// card does not vanish while the student is reading its body.

final class VisibleNoticesProvider
    extends $FunctionalProvider<List<Notice>, List<Notice>, List<Notice>>
    with $Provider<List<Notice>> {
  /// Filtered list of notices for display.
  ///
  /// When `NoticeFilter.unread` is active and the student taps an unread notice,
  /// that currently expanded notice remains visible in place until collapsed,
  /// replaced by another expanded notice, refreshed, or filter-switched so the
  /// card does not vanish while the student is reading its body.
  VisibleNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleNoticesHash();

  @$internal
  @override
  $ProviderElement<List<Notice>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Notice> create(Ref ref) {
    return visibleNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Notice> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Notice>>(value),
    );
  }
}

String _$visibleNoticesHash() => r'31dfb9e9146fb321d176e17e090ae095c5c640bf';
