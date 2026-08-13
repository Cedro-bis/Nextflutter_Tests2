import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdaptiveScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  const AdaptiveScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.floatingActionButton,
  });

  static const _destinations = <_Destination>[
    _Destination(label: 'Accueil', icon: Icons.home, route: '/'),
    _Destination(
      label: 'Historique',
      icon: Icons.history,
      route: '/historique',
    ),
    _Destination(label: 'Ajouter', icon: Icons.add, route: '/form'),
    _Destination(label: 'Recherche', icon: Icons.search, route: '/search'),
  ];

  int _selectedIndex(String location) {
    if (location.startsWith('/historique')) return 1;
    if (location.startsWith('/form')) return 2;
    if (location.startsWith('/search')) return 3;
    return 0;
  }

  void _navigate(BuildContext context, int index) {
    final destination = _destinations[index];
    final currentLocation =
        Router.of(context).routeInformationProvider?.value.location ?? '/';
    if (currentLocation != destination.route) {
      context.go(destination.route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _selectedIndex(
      Router.of(context).routeInformationProvider?.value.location ?? '/',
    );
    final isWide = MediaQuery.of(context).size.width >= 800;

    final navigationRail = NavigationRail(
      selectedIndex: currentIndex,
      onDestinationSelected: (index) => _navigate(context, index),
      labelType: NavigationRailLabelType.all,
      destinations: _destinations
          .map(
            (destination) => NavigationRailDestination(
              icon: Icon(destination.icon),
              label: Text(destination.label),
            ),
          )
          .toList(),
    );

    final bottomNavigation = NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: (index) => _navigate(context, index),
      destinations: _destinations
          .map(
            (destination) => NavigationDestination(
              icon: Icon(destination.icon),
              label: destination.label,
            ),
          )
          .toList(),
    );

    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: isWide
          ? Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: navigationRail,
                ),
                const VerticalDivider(width: 1, thickness: 1),
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: isWide ? null : bottomNavigation,
      floatingActionButton: floatingActionButton,
    );
  }
}

class _Destination {
  final String label;
  final IconData icon;
  final String route;

  const _Destination({
    required this.label,
    required this.icon,
    required this.route,
  });
}
