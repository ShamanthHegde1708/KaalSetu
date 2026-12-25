// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/client_provider.dart';
import '../../providers/shop_leaderboard_providers.dart';

/// Opens the TOTP two-factor authentication management modal sheet.
Future<void> showTwoFactorSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => const TwoFactorSheet(),
  );
}

class TwoFactorSheet extends ConsumerStatefulWidget {
  const TwoFactorSheet({super.key});

  @override
  ConsumerState<TwoFactorSheet> createState() => _TwoFactorSheetState();
}

class _TwoFactorSheetState extends ConsumerState<TwoFactorSheet> {
  final _codeController = TextEditingController();
  TwoFactorEnrollment? _enrollment;
  List<String>? _oneTimeRecoveryCodes;
  String? _message;
  bool _isError = false;
  bool _working = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _startEnrollment() async {
    setState(() {
      _working = true;
      _message = null;
      _oneTimeRecoveryCodes = null;
    });
    try {
      final client = ref.read(serverpodClientProvider);
      final enrollment = await client.twoFactor.beginEnrollment();
      if (mounted) {
        setState(() => _enrollment = enrollment);
      }
    } on HeritageAccessException catch (e) {
      _setMsg(e.message, isError: true);
    } catch (_) {
      _setMsg('Could not start 2FA setup right now.', isError: true);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _confirmEnrollment() async {
    setState(() {
      _working = true;
      _message = null;
    });
    try {
      final client = ref.read(serverpodClientProvider);
      final res = await client.twoFactor.confirmEnrollment(
        _codeController.text.trim(),
      );
      _codeController.clear();
      if (!mounted) return;
      if (res.success) {
        setState(() {
          _enrollment = null;
          _oneTimeRecoveryCodes = res.recoveryCodes;
        });
        ref.invalidate(twoFactorStatusProvider);
      }
      _setMsg(res.message, isError: !res.success);
    } on HeritageAccessException catch (e) {
      _setMsg(e.message, isError: true);
    } catch (_) {
      _setMsg('Verification failed. Please retry.', isError: true);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _disable() async {
    setState(() {
      _working = true;
      _message = null;
    });
    try {
      final client = ref.read(serverpodClientProvider);
      final res = await client.twoFactor.disable(_codeController.text.trim());
      _codeController.clear();
      if (res.success) {
        ref.invalidate(twoFactorStatusProvider);
      }
      _setMsg(res.message, isError: !res.success);
    } on HeritageAccessException catch (e) {
      _setMsg(e.message, isError: true);
    } catch (_) {
      _setMsg('Could not disable 2FA right now.', isError: true);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  void _setMsg(String msg, {bool isError = false}) {
    if (!mounted) return;
    setState(() {
      _message = msg;
      _isError = isError;
    });
  }

  @override
  Widget build(BuildContext context) {
    final statusAsync = ref.watch(twoFactorStatusProvider);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 680),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          border: Border.all(
            color: KaalSetuColors.gold.withValues(alpha: 0.35),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: KaalSetuColors.gold.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(
                    Icons.security_rounded,
                    color: KaalSetuColors.gold,
                    size: 26,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Two-Factor Security (TOTP)',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Protect your account with a 6-digit authenticator code. '
                'Secrets are encrypted at rest and recovery codes are hashed.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              statusAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => const Text('Could not load 2FA status.'),
                data: (status) {
                  final enabled = status?.isEnabled ?? false;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_oneTimeRecoveryCodes != null) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.discoveredEmerald.withValues(
                              alpha: 0.14,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: KaalSetuColors.discoveredEmerald,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'One-Time Recovery Codes (Save Now)',
                                style: TextStyle(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  for (final c in _oneTimeRecoveryCodes!)
                                    Chip(
                                      label: Text(
                                        c,
                                        style: const TextStyle(
                                          fontFamily: 'monospace',
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              TextButton.icon(
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(
                                      text: _oneTimeRecoveryCodes!.join('\n'),
                                    ),
                                  );
                                  _setMsg(
                                    'Recovery codes copied to clipboard.',
                                  );
                                },
                                icon: const Icon(Icons.copy_rounded, size: 16),
                                label: const Text('Copy All Codes'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                      if (!enabled && _enrollment == null) ...[
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _working ? null : _startEnrollment,
                            icon: const Icon(Icons.phonelink_lock_rounded),
                            label: const Text('Set Up Authenticator App'),
                          ),
                        ),
                      ],
                      if (!enabled && _enrollment != null) ...[
                        Text(
                          '1. Add this setup key to Google Authenticator, Authy, '
                          'or another TOTP app:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: KaalSetuColors.gold.withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: SelectableText(
                                  _enrollment!.base32Secret,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Copy setup key',
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(
                                      text: _enrollment!.base32Secret,
                                    ),
                                  );
                                  _setMsg('Setup key copied.');
                                },
                                icon: const Icon(Icons.copy_rounded, size: 18),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '2. Enter the 6-digit code shown in your app:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _codeController,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          decoration: const InputDecoration(
                            hintText: '123456',
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _working ? null : _confirmEnrollment,
                            child: const Text('Verify & Enable 2FA'),
                          ),
                        ),
                      ],
                      if (enabled) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: KaalSetuColors.discoveredEmerald.withValues(
                              alpha: 0.14,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: KaalSetuColors.discoveredEmerald,
                            ),
                          ),
                          child: Text(
                            '2FA is ENABLED • '
                            '${status?.remainingRecoveryCodes ?? 0} recovery codes remaining.',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _codeController,
                          decoration: const InputDecoration(
                            hintText:
                                'Enter 6-digit or recovery code to disable',
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: _working ? null : _disable,
                            child: const Text('Disable Two-Factor Security'),
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
              if (_message != null) ...[
                const SizedBox(height: 12),
                Text(
                  _message!,
                  style: TextStyle(
                    color: _isError
                        ? KaalSetuColors.errorCrimson
                        : KaalSetuColors.discoveredEmerald,
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
