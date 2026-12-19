import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template_app/features/play_update/domain/store_updates.dart';
import 'package:template_app/features/play_update/presentation/play_update_cubit.dart';
import 'package:template_app/features/play_update/presentation/play_update_gate.dart';

import '../../helpers/pump_app.dart';

class FakeStoreUpdates implements StoreUpdates {
  StoreUpdate? update;
  bool acceptFlexible = true;
  bool acceptImmediate = true;
  int checks = 0;
  int immediateRuns = 0;
  int flexibleStarts = 0;
  int installs = 0;
  final _downloaded = StreamController<void>.broadcast();

  void finishDownload() => _downloaded.add(null);

  @override
  Future<StoreUpdate?> check() async {
    checks++;
    return update;
  }

  @override
  Future<bool> startFlexible() async {
    flexibleStarts++;
    return acceptFlexible;
  }

  @override
  Stream<void> get downloaded => _downloaded.stream;

  @override
  Future<void> completeFlexible() async => installs++;

  @override
  Future<bool> runImmediate() async {
    immediateRuns++;
    return acceptImmediate;
  }
}

StoreUpdate update({int priority = 0, int? stale, bool immediate = true}) =>
    StoreUpdate(
      priority: priority,
      immediateAllowed: immediate,
      flexibleAllowed: true,
      stalenessDays: stale,
    );

void main() {
  group('UpdatePlan', () {
    test('no update, nothing to do', () {
      expect(UpdatePlan.of(null), UpdatePlan.none);
    });

    test('normal releases download in the background', () {
      expect(UpdatePlan.of(update(priority: 2)), UpdatePlan.flexible);
    });

    test('critical or long-ignored releases go full screen', () {
      expect(UpdatePlan.of(update(priority: 4)), UpdatePlan.immediate);
      expect(UpdatePlan.of(update(stale: 30)), UpdatePlan.immediate);
    });

    test('falls back to flexible when Play forbids immediate', () {
      expect(
        UpdatePlan.of(update(priority: 5, immediate: false)),
        UpdatePlan.flexible,
      );
    });
  });

  group('PlayUpdateCubit', () {
    late FakeStoreUpdates store;
    late FixedClock clock;
    late PlayUpdateCubit cubit;

    setUp(() {
      store = FakeStoreUpdates();
      clock = FixedClock(DateTime.utc(2027, 1, 10, 9));
      cubit = PlayUpdateCubit(store, clock);
    });

    tearDown(() => cubit.close());

    test('flexible: downloading, then ready, then install', () async {
      store.update = update(priority: 1);

      await cubit.check();
      expect(cubit.state, PlayUpdateStatus.downloading);

      store.finishDownload();
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state, PlayUpdateStatus.readyToInstall);

      await cubit.install();
      expect(store.installs, 1);
    });

    test('critical: runs the full-screen flow', () async {
      store.update = update(priority: 5);

      await cubit.check();

      expect(store.immediateRuns, 1);
      expect(cubit.state, PlayUpdateStatus.idle);
    });

    test('declined critical update blocks the app until updated', () async {
      store
        ..update = update(priority: 4)
        ..acceptImmediate = false;

      await cubit.check();
      expect(cubit.state, PlayUpdateStatus.required);

      await cubit.retryRequired();
      expect(store.immediateRuns, 2);
    });

    test('declined update that is only old does not block', () async {
      store
        ..update = update(stale: 40)
        ..acceptImmediate = false;

      await cubit.check();

      expect(store.immediateRuns, 1);
      expect(cubit.state, PlayUpdateStatus.idle);
    });

    test('declined download stays idle', () async {
      store
        ..update = update()
        ..acceptFlexible = false;

      await cubit.check();

      expect(store.flexibleStarts, 1);
      expect(cubit.state, PlayUpdateStatus.idle);
    });

    test('checks at most every six hours', () async {
      await cubit.check();
      await cubit.check();
      expect(store.checks, 1);

      clock = FixedClock(DateTime.utc(2027, 1, 10, 16));
      final later = PlayUpdateCubit(store, clock);
      addTearDown(later.close);
      await later.check();
      expect(store.checks, 2);
    });
  });

  testWidgets('declined critical update covers the app', (tester) async {
    final store = FakeStoreUpdates()
      ..update = update(priority: 5)
      ..acceptImmediate = false;
    final cubit = PlayUpdateCubit(store, FixedClock(DateTime.utc(2027)));
    addTearDown(cubit.close);

    await tester.pumpApp(
      BlocProvider.value(
        value: cubit,
        child: const PlayUpdateGate(child: Text('work')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Update required'), findsOneWidget);
    expect(find.text('work'), findsNothing);

    await tester.tap(find.text('Update now'));
    await tester.pump();
    expect(store.immediateRuns, 2);
  });
}
