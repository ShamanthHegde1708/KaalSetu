import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class _ArtifactSeedSpec {
  final String placeSlug;
  final String slug;
  final String name;
  final String description;
  final String rarity;
  final int pointsReward;
  final String symbolKey;

  const _ArtifactSeedSpec({
    required this.placeSlug,
    required this.slug,
    required this.name,
    required this.description,
    required this.rarity,
    required this.pointsReward,
    required this.symbolKey,
  });
}

/// 25 collectible heritage artifacts across all 4 rarity tiers:
/// - Common (40–50 pts): 7 artifacts
/// - Rare (80 pts): 7 artifacts
/// - Epic (120 pts): 6 artifacts
/// - Legendary (150 pts): 5 artifacts
const List<_ArtifactSeedSpec> _artifactSpecs = [
  _ArtifactSeedSpec(
    placeSlug: 'taj-mahal-agra',
    slug: 'pietra-dura-lotus-seal',
    name: 'Pietra Dura Lotus Seal',
    description:
        'Inspired by the inlaid semi-precious stone floral craftsmanship '
        'adorning the white Makrana marble surfaces of the Taj Mahal.',
    rarity: 'legendary',
    pointsReward: 150,
    symbolKey: 'lotus_dome',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'qutb-minar-delhi',
    slug: 'iron-pillar-medallion',
    name: 'Iron Pillar Medallion',
    description:
        'A commemorative emblem celebrating the ancient corrosion-resistant '
        'metallurgy standing in the courtyard beside Qutb Minar.',
    rarity: 'epic',
    pointsReward: 120,
    symbolKey: 'tower_pillar',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'humayuns-tomb-delhi',
    slug: 'charbagh-compass-emblem',
    name: 'Charbagh Compass Emblem',
    description:
        'A four-quadrant geometric seal mirroring the symmetrical Persian '
        'water-channel garden introduced on a grand scale at Humayun’s Tomb.',
    rarity: 'rare',
    pointsReward: 80,
    symbolKey: 'garden_arch',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'red-fort-delhi',
    slug: 'lahori-gate-standard',
    name: 'Lahori Gate Standard',
    description:
        'Red sandstone crest referencing the monumental ceremonial entrance '
        'to Shahjahanabad’s imperial fortress.',
    rarity: 'epic',
    pointsReward: 120,
    symbolKey: 'tower_pillar',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'jantar-mantar-jaipur',
    slug: 'samrat-sundial-astrolabe',
    name: 'Samrat Sundial Astrolabe',
    description:
        'Modelled after the monumental masonry instruments crafted in Jaipur '
        'to measure local solar time and celestial coordinates.',
    rarity: 'epic',
    pointsReward: 120,
    symbolKey: 'astrolabe',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'rani-ki-vav-patan',
    slug: 'stepwell-lotus-crest',
    name: 'Stepwell Lotus Crest',
    description:
        'A terraced crest echoing the seven colonnaded underground levels '
        'and sacred water iconography of Patan’s Queen’s Stepwell.',
    rarity: 'rare',
    pointsReward: 80,
    symbolKey: 'stepwell',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'ellora-caves-maharashtra',
    slug: 'kailasa-monolith-badge',
    name: 'Kailasa Monolith Badge',
    description:
        'Honours the extraordinary top-down excavation of Cave 16, carved '
        'from a single basalt cliff alongside Buddhist and Jain sanctuaries.',
    rarity: 'legendary',
    pointsReward: 150,
    symbolKey: 'monolith_cave',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'ajanta-caves-maharashtra',
    slug: 'waghora-fresco-tablet',
    name: 'Waghora Fresco Tablet',
    description:
        'Inspired by the expressive ancient Buddhist mural palettes inside '
        'the horseshoe-shaped cliff sanctuary above the Waghora River.',
    rarity: 'rare',
    pointsReward: 80,
    symbolKey: 'monolith_cave',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'gateway-of-india-mumbai',
    slug: 'harbour-arch-token',
    name: 'Harbour Arch Token',
    description:
        'Brass keepsake styled after the basalt waterfront gateway welcoming '
        'travellers to Mumbai harbour since 1924.',
    rarity: 'common',
    pointsReward: 50,
    symbolKey: 'garden_arch',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'khajuraho-monuments-mp',
    slug: 'chandela-shikhara-badge',
    name: 'Chandela Shikhara Badge',
    description:
        'Echoes the soaring Nagara sandstone spires and intricate frieze '
        'reliefs crafted by Chandela artisans in Madhya Pradesh.',
    rarity: 'epic',
    pointsReward: 120,
    symbolKey: 'temple_spire',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'sanchi-stupa-mp',
    slug: 'sanchi-torana-seal',
    name: 'Sanchi Torana Seal',
    description:
        'Carved sandstone motif inspired by the four storied stone gateways '
        'encircling the Great Stupa on Sanchi Hill.',
    rarity: 'common',
    pointsReward: 50,
    symbolKey: 'sun_wheel',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'hampi-monuments-karnataka',
    slug: 'stone-chariot-wheel-token',
    name: 'Stone Chariot Wheel Token',
    description:
        'A carved stone token referencing the iconic temple chariot and '
        'acoustic pillared halls of the Vijayanagara capital at Hampi.',
    rarity: 'rare',
    pointsReward: 80,
    symbolKey: 'chariot_ruin',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'konark-sun-temple-odisha',
    slug: 'surya-chariot-wheel-seal',
    name: 'Surya Chariot Wheel Seal',
    description:
        'Draws on the twenty-four sculpted sundial wheels supporting the '
        'celestial stone chariot of the Sun Temple at Konark.',
    rarity: 'legendary',
    pointsReward: 150,
    symbolKey: 'sun_wheel',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'victoria-memorial-kolkata',
    slug: 'marble-cupola-medal',
    name: 'Marble Cupola Medal',
    description:
        'Commemorates the white Makrana marble domes and landscaped Maidan '
        'gardens of Kolkata’s historic museum hall.',
    rarity: 'common',
    pointsReward: 40,
    symbolKey: 'lotus_dome',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'brihadisvara-temple-thanjavur',
    slug: 'chola-vimana-crest',
    name: 'Chola Vimana Crest',
    description:
        'A granite crest inspired by the towering stepped pyramidal vimana '
        'and living temple traditions of Brihadisvara at Thanjavur.',
    rarity: 'common',
    pointsReward: 50,
    symbolKey: 'temple_spire',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'mysore-palace-karnataka',
    slug: 'wodeyar-durbar-crest',
    name: 'Wodeyar Durbar Crest',
    description:
        'Gilded Indo-Saracenic palace emblem honouring Mysuru’s famed ceremonial halls.',
    rarity: 'rare',
    pointsReward: 80,
    symbolKey: 'lotus_dome',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'charminar-hyderabad',
    slug: 'four-minaret-sigil',
    name: 'Four-Minaret Sigil',
    description:
        'Granite and stucco medallion modelled on Hyderabad’s iconic 1591 landmark.',
    rarity: 'common',
    pointsReward: 50,
    symbolKey: 'tower_pillar',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'hawa-mahal-jaipur',
    slug: 'jharokha-breeze-seal',
    name: 'Jharokha Breeze Seal',
    description:
        'Honeycomb sandstone token echoing the 953 latticed windows of Hawa Mahal.',
    rarity: 'rare',
    pointsReward: 80,
    symbolKey: 'garden_arch',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'amber-fort-jaipur',
    slug: 'sheesh-mahal-prism',
    name: 'Sheesh Mahal Prism',
    description:
        'Mirror-mosaic emblem inspired by the hilltop Rajput citadel overlooking Maota Lake.',
    rarity: 'epic',
    pointsReward: 120,
    symbolKey: 'astrolabe',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'fatehpur-sikri-up',
    slug: 'buland-darwaza-seal',
    name: 'Buland Darwaza Seal',
    description:
        'Red sandstone seal commemorating Emperor Akbar’s towering imperial victory gate.',
    rarity: 'epic',
    pointsReward: 120,
    symbolKey: 'garden_arch',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'meenakshi-temple-madurai',
    slug: 'pandya-gopuram-crest',
    name: 'Pandya Gopuram Crest',
    description:
        'Sculpted gateway emblem inspired by Madurai’s vibrant multi-tiered temple towers.',
    rarity: 'legendary',
    pointsReward: 150,
    symbolKey: 'temple_spire',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'golden-temple-amritsar',
    slug: 'amrit-sarovar-lotus',
    name: 'Amrit Sarovar Lotus',
    description:
        'Golden reflection seal celebrating Amritsar’s serene lakeside sanctum.',
    rarity: 'legendary',
    pointsReward: 150,
    symbolKey: 'lotus_dome',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'mahabodhi-temple-bodh-gaya',
    slug: 'bodhi-leaf-medallion',
    name: 'Bodhi Leaf Medallion',
    description:
        'Timeless sandstone leaf badge inspired by the sacred precinct at Bodh Gaya.',
    rarity: 'rare',
    pointsReward: 80,
    symbolKey: 'sun_wheel',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'india-gate-delhi',
    slug: 'kartavya-arch-token',
    name: 'Kartavya Arch Token',
    description:
        'Minimal sandstone token honouring New Delhi’s 42-metre ceremonial memorial arch.',
    rarity: 'common',
    pointsReward: 40,
    symbolKey: 'tower_pillar',
  ),
  _ArtifactSeedSpec(
    placeSlug: 'elephanta-caves-mumbai',
    slug: 'trimurti-basalt-badge',
    name: 'Trimurti Basalt Badge',
    description:
        'Island-cave emblem referencing the monumental rock-cut reliefs on Gharapuri Island.',
    rarity: 'common',
    pointsReward: 50,
    symbolKey: 'monolith_cave',
  ),
];

/// Seeds one collectible artifact per published Indian heritage landmark.
///
/// Safe to invoke repeatedly; skips existing artifacts matched by `slug`.
Future<int> seedArtifacts(Session session) async {
  var inserted = 0;

  for (final spec in _artifactSpecs) {
    final existing = await Artifact.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(spec.slug),
    );
    if (existing != null) continue;

    final place = await HeritagePlace.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(spec.placeSlug),
    );
    if (place == null || place.id == null) continue;

    await Artifact.db.insertRow(
      session,
      Artifact(
        slug: spec.slug,
        name: spec.name,
        description: spec.description,
        heritagePlaceId: place.id!,
        rarity: spec.rarity,
        pointsReward: spec.pointsReward,
        symbolKey: spec.symbolKey,
        isActive: true,
      ),
    );
    inserted++;
  }

  return inserted;
}
