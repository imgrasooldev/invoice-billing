import 'package:equatable/equatable.dart';

/// A newer version waiting in the store.
class StoreUpdate extends Equatable {
  const new({
    required this.priority,
    required this.immediateAllowed,
    required this.flexibleAllowed,
    this.stalenessDays,
  });

  /// 0–5, set per release in the Play Console (publishing API).
  final int priority;
  final bool immediateAllowed;
  final bool flexibleAllowed;

  /// Days since the store first offered this update to the device.
  final int? stalenessDays;

  @override
  List<Object?> get props => [
    priority,
    immediateAllowed,
    flexibleAllowed,
    stalenessDays,
  ];
}

/// How to offer an update.
enum UpdatePlan {
  /// Nothing to do.
  none,

  /// Downloads in the background while the app is used; the user restarts
  /// when it suits them.
  flexible,

  /// The store's full-screen update flow, before carrying on.
  immediate;

  /// Priority 4–5 (critical fixes), or an update ignored for
  /// [staleAfterDays] days, goes full screen. Everything else is flexible,
  /// so a working tradesperson is never stopped mid-invoice.
  static UpdatePlan of(StoreUpdate? update) {
    if (update == null) return none;
    final urgent =
        update.priority >= urgentPriority ||
        (update.stalenessDays ?? 0) >= staleAfterDays;
    if (urgent && update.immediateAllowed) return immediate;
    if (update.flexibleAllowed) return flexible;
    if (update.immediateAllowed) return immediate;
    return none;
  }

  static const urgentPriority = 4;
  static const staleAfterDays = 30;
}

/// The app store's own update service (Google Play In-App Updates).
abstract interface class StoreUpdates {
  /// The waiting update, or null when the app is current, not installed
  /// from the store, or the store cannot be reached.
  Future<StoreUpdate?> check();

  /// Starts a background download. False when the user declined.
  Future<bool> startFlexible();

  /// Emits once a flexible download has finished.
  Stream<void> get downloaded;

  /// Installs a downloaded flexible update (the app restarts).
  Future<void> completeFlexible();

  /// The store's full-screen flow. False when the user declined.
  Future<bool> runImmediate();
}

/// For platforms and builds without a store: never an update.
class NoStoreUpdates implements StoreUpdates {
  const new();

  @override
  Future<StoreUpdate?> check() async => null;

  @override
  Future<bool> startFlexible() async => false;

  @override
  Stream<void> get downloaded => const Stream.empty();

  @override
  Future<void> completeFlexible() async {}

  @override
  Future<bool> runImmediate() async => false;
}
