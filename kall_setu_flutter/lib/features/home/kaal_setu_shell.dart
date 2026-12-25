// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../challenges/challenges_screen.dart';
import '../collection/collection_screen.dart';
import '../explore/explore_screen.dart';
import '../profile/profile_screen.dart';
import '../shop/shop_screen.dart';

/// Main navigation shell hosting all KaalSetu destinations.
class KaalSetuShell extends StatefulWidget {
  const KaalSetuShell({super.key});

  @override
  State<KaalSetuShell> createState() => _KaalSetuShellState();
}

class _KaalSetuShellState extends State<KaalSetuShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? KaalSetuColors.midnight : KaalSetuColors.parchmentCard;
    final activeColor = isDark
        ? KaalSetuColors.goldLight
        : KaalSetuColors.sandstoneDeep;
    final inactiveColor = isDark
        ? KaalSetuColors.inkLightMuted
        : KaalSetuColors.inkMuted;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          ExploreScreen(),
          CollectionScreen(),
          ChallengesScreen(),
          ShopScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: bg,
          indicatorColor: KaalSetuColors.gold.withValues(
            alpha: isDark ? 0.22 : 0.28,
          ),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 10.6,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              color: selected ? activeColor : inactiveColor,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: selected ? activeColor : inactiveColor,
              size: 21,
            );
          }),
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: KaalSetuColors.gold.withValues(alpha: 0.25),
              ),
            ),
          ),
          child: NavigationBar(
            height: 66,
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore_rounded),
                label: 'Explore',
              ),
              NavigationDestination(
                icon: Icon(Icons.workspace_premium_outlined),
                selectedIcon: Icon(Icons.workspace_premium_rounded),
                label: 'Artifacts',
              ),
              NavigationDestination(
                icon: Icon(Icons.quiz_outlined),
                selectedIcon: Icon(Icons.quiz_rounded),
                label: 'Quizzes',
              ),
              NavigationDestination(
                icon: Icon(Icons.storefront_outlined),
                selectedIcon: Icon(Icons.storefront_rounded),
                label: 'Shop',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
