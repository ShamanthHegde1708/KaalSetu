// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'core/theme/kaal_setu_theme.dart';
import 'features/home/kaal_setu_shell.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'providers/preferences_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: KaalSetuApp()));
}

class KaalSetuApp extends ConsumerWidget {
  const KaalSetuApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'KaalSetu',
      debugShowCheckedModeBanner: false,
      theme: KaalSetuTheme.buildLightTheme(),
      darkTheme: KaalSetuTheme.buildTheme(),
      themeMode: themeMode,
      home: const _KaalSetuRoot(),
    );
  }
}

class _KaalSetuRoot extends StatefulWidget {
  const _KaalSetuRoot();

  @override
  State<_KaalSetuRoot> createState() => _KaalSetuRootState();
}

class _KaalSetuRootState extends State<_KaalSetuRoot> {
  bool _showOnboarding = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 360),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      child: _showOnboarding
          ? OnboardingScreen(
              key: const ValueKey('onboarding'),
              onBeginExploration: () => setState(() => _showOnboarding = false),
            )
          : const KaalSetuShell(key: ValueKey('shell')),
    );
  }
}
