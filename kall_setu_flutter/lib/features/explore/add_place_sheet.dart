// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../../core/theme/kaal_setu_theme.dart';
import '../../providers/auth_providers.dart';
import '../../providers/client_provider.dart';
import '../../providers/discovery_providers.dart';
import '../../providers/heritage_providers.dart';
import '../../providers/preferences_providers.dart';
import '../../widgets/glass_surface.dart';
import '../auth/auth_sheet.dart';

/// Opens a frosted-glass modal allowing explorers to add their own heritage
/// location inside India to the shared map.
Future<HeritagePlaceSummary?> showAddPlaceSheet(
  BuildContext context, {
  double? initialLat,
  double? initialLng,
}) {
  return showModalBottomSheet<HeritagePlaceSummary>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => AddPlaceSheet(
      initialLat: initialLat,
      initialLng: initialLng,
    ),
  );
}

class AddPlaceSheet extends ConsumerStatefulWidget {
  final double? initialLat;
  final double? initialLng;

  const AddPlaceSheet({
    super.key,
    this.initialLat,
    this.initialLng,
  });

  @override
  ConsumerState<AddPlaceSheet> createState() => _AddPlaceSheetState();
}

class _AddPlaceSheetState extends ConsumerState<AddPlaceSheet> {
  static const List<String> _categories = [
    'Cultural Site',
    'Temple',
    'Fort & Palace',
    'Monument',
    'Tomb & Garden',
    'Stepwell',
    'Rock-Cut Caves',
    'Ruins & City',
    'Observatory',
  ];

  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _eraCtrl = TextEditingController();
  final _latCtrl = TextEditingController();
  final _lngCtrl = TextEditingController();
  final _photoCtrl = TextEditingController();
  final _sourceCtrl = TextEditingController();

  String _category = 'Cultural Site';
  bool _submitting = false;
  bool _readingGps = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _latCtrl.text = (widget.initialLat ?? 20.5937).toStringAsFixed(5);
    _lngCtrl.text = (widget.initialLng ?? 78.9629).toStringAsFixed(5);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _eraCtrl.dispose();
    _latCtrl.dispose();
    _lngCtrl.dispose();
    _photoCtrl.dispose();
    _sourceCtrl.dispose();
    super.dispose();
  }

  Future<void> _useCurrentGps() async {
    setState(() {
      _readingGps = true;
      _error = null;
    });
    final loc = await readCurrentDeviceLocation();
    if (!mounted) return;
    setState(() {
      _readingGps = false;
      if (loc.hasCoordinates) {
        _latCtrl.text = loc.latitude!.toStringAsFixed(5);
        _lngCtrl.text = loc.longitude!.toStringAsFixed(5);
      } else {
        _error =
            loc.errorMessage ??
            'Could not read GPS. Enter coordinates inside India manually.';
      }
    });
  }

  Future<void> _submit() async {
    if (_submitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (!ref.read(isSignedInProvider)) {
      final ok = await showKaalSetuAuthSheet(
        context,
        reason:
            'Sign in to contribute your heritage location to the India map.',
      );
      if (!ok || !mounted) return;
    }

    final lat = double.tryParse(_latCtrl.text.trim());
    final lng = double.tryParse(_lngCtrl.text.trim());
    if (lat == null || lng == null) {
      setState(() => _error = 'Enter valid numeric latitude and longitude.');
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      final client = ref.read(serverpodClientProvider);
      final created = await client.heritage.submitHeritagePlace(
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        latitude: lat,
        longitude: lng,
        category: _category,
        region: 'North India',
        era: _eraCtrl.text.trim().isEmpty ? null : _eraCtrl.text.trim(),
        imageUrl: _photoCtrl.text.trim().isEmpty
            ? null
            : _photoCtrl.text.trim(),
        sourceUrl: _sourceCtrl.text.trim().isEmpty
            ? null
            : _sourceCtrl.text.trim(),
      );
      ref.invalidate(allHeritagePlacesProvider);
      ref.invalidate(filteredHeritagePlacesProvider);
      if (!mounted) return;
      Navigator.of(context).pop(created);
    } on HeritageAccessException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = 'Could not save this location. Check your connection.',
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lowPower = ref.watch(lowPowerModeProvider);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: GlassSurface(
        lowPower: lowPower,
        blurSigma: 18,
        opacity: 0.9,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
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
                      Icons.add_location_alt_rounded,
                      color: KaalSetuColors.goldLight,
                      size: 24,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Add Heritage Location',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Pin a historical or cultural site inside India. '
                  'Community entries are labelled clearly and can be removed by you anytime.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _titleCtrl,
                  maxLength: 80,
                  decoration: const InputDecoration(
                    labelText: 'Location Name *',
                    hintText: 'e.g., Gol Gumbaz, Vijayapura',
                    prefixIcon: Icon(Icons.temple_hindu_rounded),
                  ),
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    if (s.length < 3) return 'Enter at least 3 characters.';
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    prefixIcon: Icon(Icons.category_rounded),
                  ),
                  items: [
                    for (final c in _categories)
                      DropdownMenuItem(value: c, child: Text(c)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _category = v);
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _descCtrl,
                  minLines: 2,
                  maxLines: 4,
                  maxLength: 800,
                  decoration: const InputDecoration(
                    labelText: 'Description / Local Story *',
                    hintText: 'Share why this place matters historically…',
                  ),
                  validator: (v) {
                    final s = v?.trim() ?? '';
                    if (s.length < 10) {
                      return 'Write at least 10 characters describing this site.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _latCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Latitude (6.5–37.5)',
                        ),
                        validator: (v) {
                          final n = double.tryParse(v?.trim() ?? '');
                          if (n == null || n < 6.5 || n > 37.5) {
                            return 'Inside India';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _lngCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Longitude (68–97.5)',
                        ),
                        validator: (v) {
                          final n = double.tryParse(v?.trim() ?? '');
                          if (n == null || n < 68.0 || n > 97.5) {
                            return 'Inside India';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _readingGps ? null : _useCurrentGps,
                    icon: _readingGps
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.my_location_rounded, size: 17),
                    label: const Text('Use My GPS Position'),
                  ),
                ),
                TextFormField(
                  controller: _eraCtrl,
                  maxLength: 48,
                  decoration: const InputDecoration(
                    labelText: 'Era (optional)',
                    hintText: 'e.g., 17th Century CE',
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _photoCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Photo URL (optional, https://)',
                    hintText: 'https://...',
                    prefixIcon: Icon(Icons.image_outlined),
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _sourceCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Reference Link (optional, https://)',
                    hintText: 'https://...',
                    prefixIcon: Icon(Icons.link_rounded),
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: KaalSetuColors.errorCrimson.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: KaalSetuColors.errorCrimson.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                    child: Text(
                      _error!,
                      style: const TextStyle(
                        color: Color(0xFFFFC1BD),
                        fontSize: 12.2,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitting ? null : _submit,
                    icon: _submitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: KaalSetuColors.midnight,
                            ),
                          )
                        : const Icon(Icons.publish_rounded),
                    label: Text(
                      _submitting ? 'Saving…' : 'Add Location to India Map',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
