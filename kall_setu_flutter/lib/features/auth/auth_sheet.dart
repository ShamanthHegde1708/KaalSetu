// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/theme/kaal_setu_theme.dart';

/// Opens a styled modal sign-in sheet backed by Serverpod's Email OTP auth.
///
/// Returns `true` when the user authenticates successfully.
Future<bool> showKaalSetuAuthSheet(
  BuildContext context, {
  String reason =
      'Sign in to save discovered landmarks, unlock stories, and track points.',
}) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => _KaalSetuAuthSheet(reason: reason),
  );
  return result ?? false;
}

class _KaalSetuAuthSheet extends StatelessWidget {
  final String reason;

  const _KaalSetuAuthSheet({required this.reason});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 680),
        decoration: BoxDecoration(
          color: KaalSetuColors.midnight,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border.all(
            color: KaalSetuColors.gold.withValues(alpha: 0.35),
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: KaalSetuColors.gold.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 16),
              const Icon(
                Icons.temple_hindu_rounded,
                color: KaalSetuColors.goldLight,
                size: 32,
              ),
              const SizedBox(height: 10),
              Text(
                'Explorer Sign-In',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: KaalSetuColors.goldLight,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                reason,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: KaalSetuColors.midnightSurface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: KaalSetuColors.gold.withValues(alpha: 0.25),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 16,
                      color: KaalSetuColors.goldLight,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'In local development, verification codes are printed '
                        'in Serverpod App Studio server logs.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: KaalSetuColors.inkLightMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Theme(
                data: ThemeData(
                  useMaterial3: true,
                  brightness: Brightness.dark,
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: KaalSetuColors.gold,
                    brightness: Brightness.dark,
                    primary: KaalSetuColors.gold,
                    onPrimary: KaalSetuColors.midnight,
                    surface: KaalSetuColors.midnightSurface,
                  ),
                ),
                child: SignInWidget(
                  client: client,
                  onAuthenticated: () {
                    if (context.mounted) {
                      Navigator.of(context).pop(true);
                    }
                  },
                  onError: (_) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Sign-in failed. Please verify your email or code '
                            'and try again.',
                          ),
                          backgroundColor: KaalSetuColors.errorCrimson,
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
