import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Original Indian heritage-inspired cosmetic items seeded idempotently.
List<CosmeticItem> buildInitialCosmetics() {
  return [
    // Avatars
    CosmeticItem(
      slug: 'avatar-wanderer-compass',
      name: 'Wayfarer Compass',
      description: 'Default brass compass emblem carried by every explorer.',
      type: 'avatar',
      costPoints: 0,
      rarity: 'common',
      visualKey: 'compass',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'avatar-sun-traveler',
      name: 'Surya Traveler',
      description:
          'Radiant sun-crest avatar inspired by eastern stone temples.',
      type: 'avatar',
      costPoints: 80,
      rarity: 'rare',
      visualKey: 'surya',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'avatar-royal-peacock',
      name: 'Mayura Envoy',
      description:
          'Iridescent peacock medallion symbolizing classical artistry.',
      type: 'avatar',
      costPoints: 180,
      rarity: 'legendary',
      visualKey: 'peacock',
      isActive: true,
    ),
    // Frames
    CosmeticItem(
      slug: 'frame-plain-brass',
      name: 'Brass Ring',
      description: 'Clean antique brass ring framing your explorer emblem.',
      type: 'frame',
      costPoints: 0,
      rarity: 'common',
      visualKey: 'brass',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'frame-sandstone-arch',
      name: 'Sandstone Halo',
      description: 'Warm carved-sandstone glow around your avatar.',
      type: 'frame',
      costPoints: 60,
      rarity: 'rare',
      visualKey: 'sandstone',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'frame-gilded-jali',
      name: 'Gilded Jali Aura',
      description: 'Luminous gold filigree inspired by Mughal lattice screens.',
      type: 'frame',
      costPoints: 160,
      rarity: 'epic',
      visualKey: 'gilded',
      isActive: true,
    ),
    // Titles
    CosmeticItem(
      slug: 'title-explorer',
      name: 'Heritage Explorer',
      description: 'Your starting title across the KaalSetu realm.',
      type: 'title',
      costPoints: 0,
      rarity: 'common',
      visualKey: 'Heritage Explorer',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'title-stone-chronicler',
      name: 'Stone Chronicler',
      description: 'For curious minds piecing together carved history.',
      type: 'title',
      costPoints: 70,
      rarity: 'rare',
      visualKey: 'Stone Chronicler',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'title-keeper-of-eras',
      name: 'Keeper of Eras',
      description: 'Distinguished mark of dedicated heritage custodians.',
      type: 'title',
      costPoints: 190,
      rarity: 'legendary',
      visualKey: 'Keeper of Eras',
      isActive: true,
    ),
    // Map markers
    CosmeticItem(
      slug: 'marker-classic-beacon',
      name: 'Gold Beacon',
      description: 'Classic high-contrast explorer pin on the India map.',
      type: 'marker',
      costPoints: 0,
      rarity: 'common',
      visualKey: 'beacon',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'marker-emerald-lotus',
      name: 'Emerald Lotus',
      description: 'Crisp emerald lotus trail marker for your live position.',
      type: 'marker',
      costPoints: 90,
      rarity: 'rare',
      visualKey: 'emerald_lotus',
      isActive: true,
    ),
    CosmeticItem(
      slug: 'marker-saffron-star',
      name: 'Saffron Star',
      description:
          'Warm sandstone-gold compass star for 2D and 3D exploration.',
      type: 'marker',
      costPoints: 150,
      rarity: 'epic',
      visualKey: 'saffron_star',
      isActive: true,
    ),
  ];
}

/// Inserts missing cosmetic items idempotently matched by `slug`.
Future<int> seedCosmetics(Session session) async {
  var inserted = 0;
  for (final item in buildInitialCosmetics()) {
    final existing = await CosmeticItem.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(item.slug),
    );
    if (existing == null) {
      await CosmeticItem.db.insertRow(session, item);
      inserted++;
    }
  }
  return inserted;
}
