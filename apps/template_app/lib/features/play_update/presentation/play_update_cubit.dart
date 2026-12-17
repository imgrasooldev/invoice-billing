import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_core/kit_core.dart';

import '../domain/store_updates.dart';

enum PlayUpdateStatus {
  /// Current, or nothing offered yet.
  idle,

  /// A flexible update is downloading in the background.
  downloading,

  /// Downloaded: offer "Restart to update".
  readyToInstall,
}

/// Checks the store at start and when the app comes back to the front, at
/// most every [checkEvery], and runs the [UpdatePlan] it gets.
class PlayUpdateCubit extends Cubit<PlayUpdateStatus> {
  new(this._updates, this._clock) : super(PlayUpdateStatus.idle) {
    _downloaded = _updates.downloaded.listen(
      (_) => emit(PlayUpdateStatus.readyToInstall),
    );
  }

  final StoreUpdates _updates;
  final Clock _clock;
  late final StreamSubscription<void> _downloaded;
  DateTime? _lastCheck;
  bool _busy = false;

  static const checkEvery = Duration(hours: 6);

  Future<void> check() async {
    final now = _clock.nowUtc();
    final last = _lastCheck;
    if (_busy ||
        state != PlayUpdateStatus.idle ||
        (last != null && now.difference(last) < checkEvery)) {
      return;
    }
    _busy = true;
    _lastCheck = now;
    try {
      final update = await _updates.check();
      switch (UpdatePlan.of(update)) {
        case UpdatePlan.none:
          break;
        case UpdatePlan.immediate:
          await _updates.runImmediate();
        case UpdatePlan.flexible:
          if (await _updates.startFlexible() && !isClosed) {
            emit(PlayUpdateStatus.downloading);
          }
      }
    } finally {
      _busy = false;
    }
  }

  /// Restarts into the downloaded version.
  Future<void> install() => _updates.completeFlexible();

  @override
  Future<void> close() async {
    await _downloaded.cancel();
    return await super.close();
  }
}
