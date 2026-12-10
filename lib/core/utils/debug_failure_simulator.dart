import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_failure_simulator.freezed.dart';
part 'debug_failure_simulator.g.dart';

/// Immutable configuration for development-only one-shot failure simulation.
@freezed
abstract class DebugFailureConfig with _$DebugFailureConfig {
  const factory DebugFailureConfig({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextIndividualSave,
    @Default(false) bool failNextMarkAllSave,
  }) = _DebugFailureConfig;
}

/// Manages one-shot failure flags for assessment demonstration of error states
/// and optimistic rollback. Each flag automatically resets to `false` as soon
/// as it is consumed by an operation.
@Riverpod(keepAlive: true)
class DebugFailureSimulator extends _$DebugFailureSimulator {
  @override
  DebugFailureConfig build() => const DebugFailureConfig();

  void setFailNextLoad({required bool enabled}) {
    state = state.copyWith(failNextLoad: enabled);
  }

  void setFailNextIndividualSave({required bool enabled}) {
    state = state.copyWith(failNextIndividualSave: enabled);
  }

  void setFailNextMarkAllSave({required bool enabled}) {
    state = state.copyWith(failNextMarkAllSave: enabled);
  }

  bool consumeFailNextLoad() {
    if (!state.failNextLoad) {
      return false;
    }
    state = state.copyWith(failNextLoad: false);
    return true;
  }

  bool consumeFailNextIndividualSave() {
    if (!state.failNextIndividualSave) {
      return false;
    }
    state = state.copyWith(failNextIndividualSave: false);
    return true;
  }

  bool consumeFailNextMarkAllSave() {
    if (!state.failNextMarkAllSave) {
      return false;
    }
    state = state.copyWith(failNextMarkAllSave: false);
    return true;
  }

  void resetAll() {
    state = const DebugFailureConfig();
  }
}
