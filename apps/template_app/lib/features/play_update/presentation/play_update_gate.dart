import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/l10n.dart';
import 'play_update_cubit.dart';

/// Checks for a store update at start and on return to the app; once a
/// background download is done, shows a small "Restart" card at the
/// bottom. Only a critical update the user declined blocks the app, with
/// an "Update required" screen (data stays safe on the device).

class PlayUpdateGate extends StatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  State<PlayUpdateGate> createState() => _PlayUpdateGateState();
}

class _PlayUpdateGateState extends State<PlayUpdateGate>
    with WidgetsBindingObserver {
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(context.read<PlayUpdateCubit>().check());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(context.read<PlayUpdateCubit>().check());
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = context.watch<PlayUpdateCubit>().state;
    if (status == PlayUpdateStatus.required) {
      return _UpdateRequired(
        onUpdate: context.read<PlayUpdateCubit>().retryRequired,
      );
    }
    final ready = status == PlayUpdateStatus.readyToInstall;
    return Stack(
      children: [
        widget.child,
        if (ready && !_dismissed)
          Positioned(
            left: Space.md,
            right: Space.md,
            bottom: Space.md,
            child: SafeArea(
              top: false,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: maxContentWidth),
                  child: _ReadyCard(
                    onRestart: context.read<PlayUpdateCubit>().install,
                    onLater: () => setState(() => _dismissed = true),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Covers the app until a critical update is installed.
class _UpdateRequired extends StatelessWidget {
  const new({required this.onUpdate});

  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: Padding(
                padding: const EdgeInsets.all(Space.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: context.colors.primaryContainer,
                        borderRadius: Corners.lgBorder,
                      ),
                      child: Icon(
                        Icons.system_update_outlined,
                        size: 36,
                        color: context.colors.onPrimaryContainer,
                      ),
                    ),
                    Space.gapLg,
                    Semantics(
                      header: true,
                      child: Text(
                        l10n.playUpdateRequiredTitle,
                        textAlign: TextAlign.center,
                        style: context.text.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Space.gapSm,
                    Text(
                      l10n.playUpdateRequiredBody,
                      textAlign: TextAlign.center,
                      style: context.text.bodyLarge?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                    Space.gapXl,
                    AppButton(
                      label: l10n.playUpdateRequiredButton,
                      icon: Icons.download_outlined,
                      expand: true,
                      onPressed: onUpdate,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReadyCard extends StatelessWidget {
  const new({required this.onRestart, required this.onLater});

  final VoidCallback onRestart;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Material(
      color: context.colors.inverseSurface,
      borderRadius: Corners.lgBorder,
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.md,
          Space.sm,
          Space.sm,
          Space.sm,
        ),
        child: Semantics(
          liveRegion: true,
          child: Row(
            children: [
              Icon(
                Icons.system_update_outlined,
                color: context.colors.onInverseSurface,
              ),
              Space.gapSm,
              Expanded(
                child: Text(
                  l10n.playUpdateReady,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onInverseSurface,
                  ),
                ),
              ),
              TextButton(
                onPressed: onLater,
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.onInverseSurface,
                ),
                child: Text(l10n.playUpdateLater),
              ),
              FilledButton(
                onPressed: onRestart,
                child: Text(l10n.playUpdateRestart),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
