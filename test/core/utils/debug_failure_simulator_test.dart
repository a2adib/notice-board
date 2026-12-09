import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/utils/debug_failure_simulator.dart';

void main() {
  group('DebugFailureSimulator', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('starts with all failure flags disabled', () {
      final config = container.read(debugFailureSimulatorProvider);

      expect(config.failNextLoad, isFalse);
      expect(config.failNextIndividualSave, isFalse);
      expect(config.failNextMarkAllSave, isFalse);
    });

    test('consumes failNextLoad once and automatically resets to false', () {
      final notifier = container.read(debugFailureSimulatorProvider.notifier)
        ..setFailNextLoad(enabled: true);

      expect(
        container.read(debugFailureSimulatorProvider).failNextLoad,
        isTrue,
      );
      expect(notifier.consumeFailNextLoad(), isTrue);
      expect(
        container.read(debugFailureSimulatorProvider).failNextLoad,
        isFalse,
      );
      expect(notifier.consumeFailNextLoad(), isFalse);
    });

    test(
      'consumes failNextIndividualSave once and automatically resets to false',
      () {
        final notifier = container.read(debugFailureSimulatorProvider.notifier)
          ..setFailNextIndividualSave(enabled: true);

        expect(notifier.consumeFailNextIndividualSave(), isTrue);
        expect(
          container.read(debugFailureSimulatorProvider).failNextIndividualSave,
          isFalse,
        );
        expect(notifier.consumeFailNextIndividualSave(), isFalse);
      },
    );

    test(
      'consumes failNextMarkAllSave once and automatically resets to false',
      () {
        final notifier = container.read(debugFailureSimulatorProvider.notifier)
          ..setFailNextMarkAllSave(enabled: true);

        expect(notifier.consumeFailNextMarkAllSave(), isTrue);
        expect(
          container.read(debugFailureSimulatorProvider).failNextMarkAllSave,
          isFalse,
        );
        expect(notifier.consumeFailNextMarkAllSave(), isFalse);
      },
    );
  });
}
