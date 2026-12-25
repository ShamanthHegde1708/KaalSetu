// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/preferences_providers.dart';
import '../../widgets/glass_surface.dart';
import '../challenges/challenges_screen.dart';
import '../collection/collection_screen.dart';
import '../explore/explore_screen.dart';
import '../profile/profile_screen.dart';
import '../shop/shop_screen.dart';

/// Main navigation shell hosting all KaalSetu destinations with smooth
/// transitions and a translucent frosted-glass navigation bar.
class KaalSetuShell extends ConsumerStatefulWidget {
  const KaalSetuShell({super.key});

  @override
  ConsumerState<KaalSetuShell> createState() => _KaalSetuShellState();
}

class _KaalSetuShellState extends ConsumerState<KaalSetuShell> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    ExploreScreen(key: ValueKey('tab_explore')),
    CollectionScreen(key: ValueKey('tab_collection')),
    ChallengesScreen(key: ValueKey('tab_challenges')),
    ShopScreen(key: ValueKey('tab_shop')),
    ProfileScreen(key: ValueKey('tab_profile')),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lowPower = ref.watch(lowPowerModeProvider);
    final activeColor = isDark
        ? KaalSetuColors.goldLight
        : KaalSetuColors.sandstoneDeep;
    final inactiveColor = isDark
        ? KaalSetuColors.inkLightMuted
        : KaalSetuColors.inkMuted;

    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: lowPower ? Duration.zero : const Duration(milliseconds: 240),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.015),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(12, 0, 12, 8),
        child: GlassSurface(
          lowPower: lowPower,
          blurSigma: 18,
          opacity: isDark ? 0.68 : 0.78,
          borderRadius: BorderRadius.circular(26),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              backgroundColor: Colors.transparent,
              elevation: 0,
              surfaceTintColor: Colors.transparent,
              indicatorColor: KaalSetuColors.gold.withValues(
                alpha: isDark ? 0.24 : 0.3,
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
            child: NavigationBar(
              height: 62,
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
      ),
    );
  }
}
