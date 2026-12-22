import 'package:go_router/go_router.dart';
import 'package:kit_app/kit_app.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

/// The app frame: bottom navigation on phones, a side rail on tablets and
/// desktop. Destinations come from the modules, so this file never changes
/// when features are added.
class HomeShell extends StatelessWidget {
  const new({required this.shell, required this.destinations, super.key});

  final StatefulNavigationShell shell;
  final List<ShellDestination> destinations;

  void _select(int index) =>
      shell.goBranch(index, initialLocation: index == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    if (context.windowSize.isCompact) {
      return Scaffold(
        body: shell,
        // Five labels share a phone's width: with very large system text
        // they would run into each other and the screen edge, so the bar
        // caps its own text size (each label also shows as a tooltip).
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: context.colors.outlineVariant),
            ),
          ),
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.15,
            child: NavigationBar(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _select,
              destinations: [
                for (final d in destinations)
                  NavigationDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: d.label(context),
                  ),
              ],
            ),
          ),
        ),
      );
    }

    // Wide enough (desktop, big tablets in landscape): the rail opens up
    // with its labels beside the icons.
    final extended = MediaQuery.sizeOf(context).width >= 1200;
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: shell.currentIndex,
            onDestinationSelected: _select,
            extended: extended,
            labelType: extended
                ? NavigationRailLabelType.none
                : NavigationRailLabelType.all,
            destinations: [
              for (final d in destinations)
                NavigationRailDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.selectedIcon),
                  label: Text(d.label(context)),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: shell),
        ],
      ),
    );
  }
}
