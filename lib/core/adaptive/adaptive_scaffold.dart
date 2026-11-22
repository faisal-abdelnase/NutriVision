import 'package:flutter/material.dart';

import '../extensions/context_extensions.dart';
import 'adaptive_navigation.dart';


class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.body,
    this.appBar,
    this.floatingActionButton,
  });

  final List<AdaptiveNavItem> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final navType = AdaptiveNavigation.of(context);
    return switch (navType) {
      AdaptiveNavType.bottomBar => _BottomBarShell(scaffold: this),
      AdaptiveNavType.rail => _RailShell(scaffold: this),
      AdaptiveNavType.drawer => _DrawerShell(scaffold: this),
    };
  }
}

class _BottomBarShell extends StatelessWidget {
  const _BottomBarShell({required this.scaffold});
  final AdaptiveScaffold scaffold;

  @override
  Widget build(BuildContext context) {
    final destinations = scaffold.destinations;
    const visibleDestinationCount = 4;
    final hasOverflow = destinations.length > 5;
    final visibleDestinations = hasOverflow
        ? destinations.take(visibleDestinationCount).toList()
        : destinations;
    final overflowSelected =
        hasOverflow && scaffold.selectedIndex >= visibleDestinationCount;

    return Scaffold(
      appBar: scaffold.appBar,
      floatingActionButton: scaffold.floatingActionButton,
      body: scaffold.body,
      bottomNavigationBar: SafeArea(
        top: false,
        child: NavigationBar(
          selectedIndex: overflowSelected
              ? visibleDestinationCount
              : scaffold.selectedIndex,
          onDestinationSelected: (index) {
            if (hasOverflow && index == visibleDestinationCount) {
              _showMoreDestinations(
                context,
                destinations.skip(visibleDestinationCount),
              );
              return;
            }
            scaffold.onDestinationSelected(index);
          },
          destinations: [
            ...visibleDestinations.map(
              (d) => NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: d.label,
              ),
            ),
            if (hasOverflow)
              NavigationDestination(
                icon: const Icon(Icons.more_horiz),
                selectedIcon: const Icon(Icons.more_horiz),
                label: context.tr('navMore'),
              ),
          ],
        ),
      ),
    );
  }

  void _showMoreDestinations(
    BuildContext context,
    Iterable<AdaptiveNavItem> destinations,
  ) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final (offset, destination) in destinations.toList().indexed)
              ListTile(
                leading: Icon(destination.icon),
                title: Text(destination.label),
                selected: scaffold.selectedIndex == 4 + offset,
                onTap: () {
                  Navigator.of(context).pop();
                  scaffold.onDestinationSelected(4 + offset);
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _RailShell extends StatelessWidget {
  const _RailShell({required this.scaffold});
  final AdaptiveScaffold scaffold;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: scaffold.appBar,
      floatingActionButton: scaffold.floatingActionButton,
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: scaffold.selectedIndex,
            onDestinationSelected: scaffold.onDestinationSelected,
            labelType: NavigationRailLabelType.all,
            destinations: scaffold.destinations
                .map(
                  (d) => NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                  ),
                )
                .toList(),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: scaffold.body),
        ],
      ),
    );
  }
}

class _DrawerShell extends StatelessWidget {
  const _DrawerShell({required this.scaffold});
  final AdaptiveScaffold scaffold;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: scaffold.appBar,
      floatingActionButton: scaffold.floatingActionButton,
      body: Row(
        children: [
          SizedBox(
            width: 260,
            child: NavigationDrawer(
              selectedIndex: scaffold.selectedIndex,
              onDestinationSelected: scaffold.onDestinationSelected,
              children: scaffold.destinations
                  .map(
                    (d) => NavigationDrawerDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                  )
                  .toList(),
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: scaffold.body),
        ],
      ),
    );
  }
}
