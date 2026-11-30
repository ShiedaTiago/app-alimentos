import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'content_width.dart';

/// A partir desta largura (tablet) a navegação vai para a lateral.
const double _tabletBreakpoint = 720;

const _destinations = [
  (icon: Icons.dashboard, label: 'Início'),
  (icon: Icons.kitchen, label: 'Alimentos'),
  (icon: Icons.restaurant, label: 'Receitas'),
  (icon: Icons.person, label: 'Perfil'),
];

/// Moldura das 4 abas principais. No celular usa a barra inferior; no tablet,
/// uma barra lateral (`NavigationRail`) e o conteúdo centralizado.
/// O `StatefulNavigationShell` guarda o estado de cada aba (ex.: filtros da
/// lista continuam lá ao voltar para Alimentos).
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  // Tocar na aba atual volta para a raiz dela.
  void _select(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.sizeOf(context).width >= _tabletBreakpoint;
    if (isTablet) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _select,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final d in _destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    label: Text(d.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: ContentWidth(child: shell)),
          ],
        ),
      );
    }
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _select,
        destinations: [
          for (final d in _destinations)
            NavigationDestination(icon: Icon(d.icon), label: d.label),
        ],
      ),
    );
  }
}
