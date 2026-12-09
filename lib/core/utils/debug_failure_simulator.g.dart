// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_failure_simulator.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages one-shot failure flags for assessment demonstration of error states
/// and optimistic rollback. Each flag automatically resets to `false` as soon
/// as it is consumed by an operation.

@ProviderFor(DebugFailureSimulator)
final debugFailureSimulatorProvider = DebugFailureSimulatorProvider._();

/// Manages one-shot failure flags for assessment demonstration of error states
/// and optimistic rollback. Each flag automatically resets to `false` as soon
/// as it is consumed by an operation.
final class DebugFailureSimulatorProvider
    extends $NotifierProvider<DebugFailureSimulator, DebugFailureConfig> {
  /// Manages one-shot failure flags for assessment demonstration of error states
  /// and optimistic rollback. Each flag automatically resets to `false` as soon
  /// as it is consumed by an operation.
  DebugFailureSimulatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFailureSimulatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFailureSimulatorHash();

  @$internal
  @override
  DebugFailureSimulator create() => DebugFailureSimulator();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFailureConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFailureConfig>(value),
    );
  }
}

String _$debugFailureSimulatorHash() =>
    r'74eaa4d0ae41a93ae8e697031098982554827a65';

/// Manages one-shot failure flags for assessment demonstration of error states
/// and optimistic rollback. Each flag automatically resets to `false` as soon
/// as it is consumed by an operation.

abstract class _$DebugFailureSimulator extends $Notifier<DebugFailureConfig> {
  DebugFailureConfig build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFailureConfig, DebugFailureConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFailureConfig, DebugFailureConfig>,
              DebugFailureConfig,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
