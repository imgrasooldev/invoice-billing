import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/l10n.dart';
import 'play_update_cubit.dart';

/// Checks for a store update at start and on return to the app; once a
/// background download is done, shows a small "Restart" card at the
/// bottom. Never blocks work in progress.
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
    final ready = context.select<PlayUpdateCubit, bool>(
      (c) => c.state == PlayUpdateStatus.readyToInstall,
    );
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
