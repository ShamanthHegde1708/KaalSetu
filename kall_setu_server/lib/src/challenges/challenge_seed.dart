import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class _ChallengeSeedSpec {
  final String placeSlug;
  final String slug;
  final String title;
  final String description;
  final String question;
  final List<String> options;
  final String correctAnswer;
  final int pointsReward;

  const _ChallengeSeedSpec({
    required this.placeSlug,
    required this.slug,
    required this.title,
    required this.description,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.pointsReward,
  });
}

const List<_ChallengeSeedSpec> _challengeSpecs = [
  _ChallengeSeedSpec(
    placeSlug: 'taj-mahal-agra',
    slug: 'taj-mahal-pietra-dura',
    title: 'Craft of the Marble',
    description:
        'Recall the decorative stonework featured in the Taj Mahal’s unlocked story.',
    question:
        'Which semi-precious stone inlay technique adorns the Taj Mahal’s white marble?',
    options: ['Pietra dura', 'Fresco secco', 'Kintsugi', 'Cloisonné'],
    correctAnswer: 'Pietra dura',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'qutb-minar-delhi',
    slug: 'qutb-iron-pillar',
    title: 'Metallurgy Mystery',
    description:
        'Test your knowledge of the courtyard monuments around Qutb Minar.',
    question:
        'Which ancient structure beside Qutb Minar is renowned for resisting rust for over a millennium?',
    options: [
      'Iron Pillar of Delhi',
      'Bronze Sundial',
      'Copper Gate of Alai',
      'Silver Minaret',
    ],
    correctAnswer: 'Iron Pillar of Delhi',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'humayuns-tomb-delhi',
    slug: 'humayuns-charbagh',
    title: 'Paradise Garden Design',
    description:
        'Identify the symmetrical layout introduced at Humayun’s Tomb.',
    question:
        'What Persian-inspired four-quadrant garden design frames Humayun’s Tomb?',
    options: ['Charbagh', 'Step-terrace', 'Zen courtyard', 'Atrium peristyle'],
    correctAnswer: 'Charbagh',
    pointsReward: 50,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'jantar-mantar-jaipur',
    slug: 'jantar-samrat-yantra',
    title: 'Reading the Sun',
    description:
        'Check your memory of Jaipur’s 18th-century open-air observatory.',
    question:
        'Which colossal sundial instrument at Jantar Mantar measures local solar time?',
    options: [
      'Samrat Yantra',
      'Astrolabe Dome',
      'Shikhara Dial',
      'Meridian Tower',
    ],
    correctAnswer: 'Samrat Yantra',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'rani-ki-vav-patan',
    slug: 'rani-ki-vav-dynasty',
    title: 'Builders of the Stepwell',
    description:
        'Recall the patrons behind Patan’s seven-storey inverted temple.',
    question:
        'Under which dynasty was Rani-ki-Vav constructed in the 11th century?',
    options: [
      'Chaulukya (Solanki) dynasty',
      'Maurya Empire',
      'Vijayanagara Empire',
      'Gupta Empire',
    ],
    correctAnswer: 'Chaulukya (Solanki) dynasty',
    pointsReward: 50,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'ellora-caves-maharashtra',
    slug: 'ellora-kailasa-carving',
    title: 'Carved from One Cliff',
    description: 'Remember how Rashtrakuta artisans created Cave 16 at Ellora.',
    question: 'How was the Kailasa Temple (Cave 16) at Ellora constructed?',
    options: [
      'Excavated top-down from a single rock',
      'Assembled from imported marble blocks',
      'Cast from terracotta bricks',
      'Stacked from river granite boulders',
    ],
    correctAnswer: 'Excavated top-down from a single rock',
    pointsReward: 70,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'hampi-monuments-karnataka',
    slug: 'hampi-empire',
    title: 'Capital Among Boulders',
    description:
        'Identify the historic empire anchored along the Tungabhadra River.',
    question:
        'Which empire made Hampi its prosperous capital from the 14th to 16th centuries?',
    options: [
      'Vijayanagara Empire',
      'Chola dynasty',
      'Maratha Confederacy',
      'Kushan Empire',
    ],
    correctAnswer: 'Vijayanagara Empire',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'konark-sun-temple-odisha',
    slug: 'konark-chariot-wheels',
    title: 'Chariot of the Sun',
    description:
        'Count the carved sundial wheels supporting the temple at Konark.',
    question:
        'How many intricately carved stone wheels support the Sun Temple’s celestial chariot?',
    options: ['24 wheels', '12 wheels', '8 wheels', '36 wheels'],
    correctAnswer: '24 wheels',
    pointsReward: 70,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'brihadisvara-temple-thanjavur',
    slug: 'brihadisvara-ruler',
    title: 'Patron of the Great Vimana',
    description:
        'Recall the emperor who commissioned the granite temple at Thanjavur.',
    question:
        'During which Chola emperor’s reign was Brihadisvara Temple completed around 1010 CE?',
    options: ['Rajaraja I', 'Ashoka', 'Akbar', 'Narasimhadeva I'],
    correctAnswer: 'Rajaraja I',
    pointsReward: 60,
  ),
];

/// Seeds one historically verified challenge per published heritage landmark.
///
/// Safe to invoke repeatedly; skips existing challenges matched by `slug`.
Future<int> seedChallenges(Session session) async {
  var inserted = 0;

  for (final spec in _challengeSpecs) {
    final existing = await HeritageChallenge.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(spec.slug),
    );
    if (existing != null) continue;

    final place = await HeritagePlace.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(spec.placeSlug),
    );
    if (place == null || place.id == null) continue;

    await HeritageChallenge.db.insertRow(
      session,
      HeritageChallenge(
        slug: spec.slug,
        heritagePlaceId: place.id!,
        title: spec.title,
        description: spec.description,
        question: spec.question,
        options: spec.options,
        correctAnswer: spec.correctAnswer,
        pointsReward: spec.pointsReward,
        isActive: true,
      ),
    );
    inserted++;
  }

  return inserted;
}
