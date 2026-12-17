import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kit_app/kit_app.dart';
import 'package:kit_core/kit_core.dart';
import 'package:material_ui/material_ui.dart';

import 'data/play_store_updates.dart';
import 'domain/store_updates.dart';
import 'presentation/play_update_cubit.dart';
import 'presentation/play_update_gate.dart';

/// Google Play In-App Updates: new versions download in the background and
/// install with one tap; critical ones (priority 4–5 in the Play Console)
/// use Play's full-screen flow.
///
/// Needs no server and no permission. Only release builds on Android talk
/// to Play; everywhere else [NoStoreUpdates] keeps it silent.
class PlayUpdateModule extends FeatureModule {
  const new();

  @override
  String get name => 'play_update';

  static bool get _playAvailable =>
      kReleaseMode &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.android;

  @override
  void register(GetIt di, AppConfig config) => di
    ..registerLazySingleton<StoreUpdates>(
      () => _playAvailable ? const PlayStoreUpdates() : const NoStoreUpdates(),
    )
    ..registerLazySingleton(() => PlayUpdateCubit(di(), di()));

  @override
  Widget wrapApp(GetIt di, Widget child) => BlocProvider.value(
    value: di<PlayUpdateCubit>(),
    child: PlayUpdateGate(child: child),
  );
}
