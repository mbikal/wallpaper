import 'package:flutter/material.dart';
import 'package:wally/routes.dart';
import 'package:wally/widgets/background.dart';
import 'package:wally/widgets/responsive.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.child,
    this.actions = const [],
  });

  final Widget child;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final currentPath = ModalRoute.of(context)?.settings.name ?? WallyRoutes.home;
    final compact = Responsive.isCompact(context);

    return Scaffold(
      drawer: compact ? _WallyDrawer(currentPath: currentPath) : null,
      appBar: AppBar(
        title: Text(
          'Wally Paper',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: compact
            ? [
                ...actions,
                const SizedBox(width: 8),
              ]
            : [
                ...actions,
                _NavBar(currentPath: currentPath),
                const SizedBox(width: 24),
              ],
      ),
      body: MonoBackground(
        child: SafeArea(
          child: child,
        ),
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.currentPath});

  final String currentPath;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _navItems
          .map(
            (item) => _NavButton(
              label: item.label,
              route: item.route,
              isActive: currentPath == item.route,
            ),
          )
          .toList(),
    );
  }
}

class _WallyDrawer extends StatelessWidget {
  const _WallyDrawer({required this.currentPath});

  final String currentPath;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Navigate',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ..._navItems.map(
            (item) => ListTile(
              title: Text(item.label),
              selected: currentPath == item.route,
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamed(item.route);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.route,
    required this.isActive,
  });

  final String label;
  final String route;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextButton(
        onPressed: () => Navigator.of(context).pushNamed(route),
        style: TextButton.styleFrom(
          foregroundColor:
              isActive ? const Color(0xFF111111) : const Color(0xFF5E5E5E),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 2,
              width: isActive ? 24 : 0,
              decoration: const BoxDecoration(
                color: Color(0xFF111111),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.label, this.route);

  final String label;
  final String route;
}

const _navItems = [
  _NavItem('Home', WallyRoutes.home),
  _NavItem('Devices', WallyRoutes.devices),
  _NavItem('Computers', WallyRoutes.computers),
  _NavItem('Tablets', WallyRoutes.tablets),
  _NavItem('Mobile', WallyRoutes.mobile),
  _NavItem('About', WallyRoutes.about),
  _NavItem('Admin', WallyRoutes.admin),
];
