// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Coordinates notice board loading, filtering, single-card expansion,
/// optimistic mark-as-read mutations, rollback on failure, and concurrency
/// safeguards without coupling widgets to business logic.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Coordinates notice board loading, filtering, single-card expansion,
/// optimistic mark-as-read mutations, rollback on failure, and concurrency
/// safeguards without coupling widgets to business logic.
final class NoticesControllerProvider
    extends $NotifierProvider<NoticesController, NoticesState> {
  /// Coordinates notice board loading, filtering, single-card expansion,
  /// optimistic mark-as-read mutations, rollback on failure, and concurrency
  /// safeguards without coupling widgets to business logic.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesState>(value),
    );
  }
}

String _$noticesControllerHash() => r'18ded0271932d587e4fe92280eefcc67d75e46b9';

/// Coordinates notice board loading, filtering, single-card expansion,
/// optimistic mark-as-read mutations, rollback on failure, and concurrency
/// safeguards without coupling widgets to business logic.

abstract class _$NoticesController extends $Notifier<NoticesState> {
  NoticesState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticesState, NoticesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticesState, NoticesState>,
              NoticesState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
