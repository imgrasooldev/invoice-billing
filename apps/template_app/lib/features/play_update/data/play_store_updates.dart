import 'package:in_app_update/in_app_update.dart';

import '../domain/store_updates.dart';

/// Google Play In-App Updates. Play itself knows about new versions, so no
/// server of ours is needed. Works only for builds installed from Play;
/// anywhere else every call quietly reports "no update".
class PlayStoreUpdates implements StoreUpdates {
  const new();

  @override
  Future<StoreUpdate?> check() async {
    try {
      final info = await InAppUpdate.checkForUpdate();
      if (info.updateAvailability != UpdateAvailability.updateAvailable) {
        return null;
      }
      return StoreUpdate(
        priority: info.updatePriority,
        immediateAllowed: info.immediateUpdateAllowed,
        flexibleAllowed: info.flexibleUpdateAllowed,
        stalenessDays: info.clientVersionStalenessDays,
      );
    } on Object {
      return null;
    }
  }

  @override
  Future<bool> startFlexible() async {
    try {
      return await InAppUpdate.startFlexibleUpdate() == AppUpdateResult.success;
    } on Object {
      return false;
    }
  }

  @override
  Stream<void> get downloaded => InAppUpdate.installUpdateListener
      .where((status) => status == InstallStatus.downloaded)
      .map((_) {})
      .handleError((Object _) {});

  @override
  Future<void> completeFlexible() async {
    try {
      await InAppUpdate.completeFlexibleUpdate();
    } on Object {
      // Play shows its own error; nothing to add.
    }
  }

  @override
  Future<bool> runImmediate() async {
    try {
      return await InAppUpdate.performImmediateUpdate() ==
          AppUpdateResult.success;
    } on Object {
      return false;
    }
  }
}
