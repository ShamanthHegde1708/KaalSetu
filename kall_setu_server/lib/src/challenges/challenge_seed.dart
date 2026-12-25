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
    placeSlug: 'red-fort-delhi',
    slug: 'red-fort-shahjahanabad',
    title: 'Heart of Shahjahanabad',
    description: 'Recall the iconic gate of Delhi’s Red Fort.',
    question:
        'Which monumental western entrance of the Red Fort is a symbol of India’s Independence Day?',
    options: ['Lahori Gate', 'Ajmeri Gate', 'Kashmiri Gate', 'Buland Darwaza'],
    correctAnswer: 'Lahori Gate',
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
    placeSlug: 'ajanta-caves-maharashtra',
    slug: 'ajanta-fresco-river',
    title: 'Canyon of Murals',
    description: 'Remember the setting of Ajanta’s painted cave sanctuaries.',
    question: 'Above which river do the curved cliffs of Ajanta Caves rise?',
    options: [
      'Waghora River',
      'Kaveri River',
      'Yamuna River',
      'Mahanadi River',
    ],
    correctAnswer: 'Waghora River',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'gateway-of-india-mumbai',
    slug: 'gateway-architect',
    title: 'Arch by the Sea',
    description: 'Identify the architectural style and date of the Gateway.',
    question: 'In which year was the Gateway of India completed in Mumbai?',
    options: ['1924', '1857', '1947', '1901'],
    correctAnswer: '1924',
    pointsReward: 40,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'khajuraho-monuments-mp',
    slug: 'khajuraho-chandela',
    title: 'Spire Artisans',
    description: 'Identify the dynasty that built Khajuraho’s temples.',
    question:
        'Which dynasty built Khajuraho’s Nagara-style sandstone temples between 950 and 1050 CE?',
    options: [
      'Chandela dynasty',
      'Chola dynasty',
      'Pallava dynasty',
      'Hoysala dynasty',
    ],
    correctAnswer: 'Chandela dynasty',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'sanchi-stupa-mp',
    slug: 'sanchi-ashoka',
    title: 'Hilltop Sanctuary',
    description: 'Recall the emperor who first commissioned the Great Stupa.',
    question:
        'Which Mauryan ruler first commissioned the Great Stupa at Sanchi in the 3rd century BCE?',
    options: ['Emperor Ashoka', 'Samudragupta', 'Harshavardhana', 'Akbar'],
    correctAnswer: 'Emperor Ashoka',
    pointsReward: 50,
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
    placeSlug: 'victoria-memorial-kolkata',
    slug: 'victoria-marble',
    title: 'Stone of Two Monuments',
    description: 'Notice the connection between Kolkata and Agra.',
    question:
        'Which famous white marble used in the Taj Mahal also clads the Victoria Memorial?',
    options: [
      'Makrana marble',
      'Carrara granite',
      'Deccan basalt',
      'Kota sandstone',
    ],
    correctAnswer: 'Makrana marble',
    pointsReward: 40,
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
  _ChallengeSeedSpec(
    placeSlug: 'mysore-palace-karnataka',
    slug: 'mysore-palace-architect',
    title: 'Royal City of Palaces',
    description: 'Identify the style of the current Mysore Palace.',
    question:
        'Which architectural style blends Hindu, Mughal, Rajput, and Gothic forms in Mysore Palace?',
    options: [
      'Indo-Saracenic',
      'Brutalist',
      'Art Deco',
      'Neoclassical Greek',
    ],
    correctAnswer: 'Indo-Saracenic',
    pointsReward: 50,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'charminar-hyderabad',
    slug: 'charminar-founder',
    title: 'Four Towers of Hyderabad',
    description: 'Remember who built the 1591 landmark of Hyderabad.',
    question: 'Which Qutb Shahi ruler built the Charminar in 1591 CE?',
    options: [
      'Muhammad Quli Qutb Shah',
      'Tipu Sultan',
      'Babur',
      'Krishnadevaraya',
    ],
    correctAnswer: 'Muhammad Quli Qutb Shah',
    pointsReward: 50,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'hawa-mahal-jaipur',
    slug: 'hawa-mahal-windows',
    title: 'Palace of the Winds',
    description: 'Count the famed carved lattice openings of Hawa Mahal.',
    question:
        'Approximately how many small windows (jharokhas) honeycomb the facade of Hawa Mahal?',
    options: ['953', '120', '365', '2000'],
    correctAnswer: '953',
    pointsReward: 50,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'amber-fort-jaipur',
    slug: 'amber-fort-lake',
    title: 'Hilltop Reflection',
    description:
        'Recall the lake resting below Amer Fort’s sandstone ramparts.',
    question: 'Which lake mirrors the fortified walls of Amer (Amber) Fort?',
    options: ['Maota Lake', 'Dal Lake', 'Chilika Lake', 'Vembanad Lake'],
    correctAnswer: 'Maota Lake',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'fatehpur-sikri-up',
    slug: 'fatehpur-akbar-gate',
    title: 'City of Victory',
    description: 'Identify the monumental gateway at Fatehpur Sikri.',
    question:
        'What is the name of the towering victory gateway at Fatehpur Sikri built by Akbar?',
    options: ['Buland Darwaza', 'India Gate', 'Alai Darwaza', 'Tin Darwaza'],
    correctAnswer: 'Buland Darwaza',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'meenakshi-temple-madurai',
    slug: 'meenakshi-river',
    title: 'City of Gopurams',
    description: 'Remember the historic river beside Madurai’s temple city.',
    question:
        'Along the southern bank of which river does the historic city of Madurai lie?',
    options: ['Vaigai River', 'Narmada River', 'Ganga River', 'Sutlej River'],
    correctAnswer: 'Vaigai River',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'golden-temple-amritsar',
    slug: 'golden-temple-pool',
    title: 'Sanctuary of Reflection',
    description: 'Recall the sacred pool surrounding Harmandir Sahib.',
    question:
        'What is the name of the sacred reservoir surrounding the Golden Temple in Amritsar?',
    options: ['Amrit Sarovar', 'Pushkar Lake', 'Surya Kund', 'Hauz Khas'],
    correctAnswer: 'Amrit Sarovar',
    pointsReward: 60,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'mahabodhi-temple-bodh-gaya',
    slug: 'mahabodhi-tree',
    title: 'Place of Awakening',
    description: 'Identify the sacred site honoured at Mahabodhi Temple.',
    question:
        'Which historic figure is associated with enlightenment beneath the Bodhi Tree at Bodh Gaya?',
    options: ['Gautama Buddha', 'Mahavira', 'Aryabhata', 'Kalidasa'],
    correctAnswer: 'Gautama Buddha',
    pointsReward: 50,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'india-gate-delhi',
    slug: 'india-gate-architect',
    title: 'Memorial on Kartavya Path',
    description: 'Identify the architect who designed New Delhi’s India Gate.',
    question: 'Which architect designed the India Gate memorial in New Delhi?',
    options: [
      'Edwin Lutyens',
      'George Wittet',
      'Mirak Mirza Ghiyas',
      'Le Corbusier',
    ],
    correctAnswer: 'Edwin Lutyens',
    pointsReward: 40,
  ),
  _ChallengeSeedSpec(
    placeSlug: 'elephanta-caves-mumbai',
    slug: 'elephanta-island',
    title: 'Caves Across the Harbour',
    description: 'Recall the local name of the island housing Elephanta Caves.',
    question:
        'What is the traditional name of the island in Mumbai Harbour where Elephanta Caves lie?',
    options: ['Gharapuri', 'Majuli', 'Divar', 'Rameswaram'],
    correctAnswer: 'Gharapuri',
    pointsReward: 50,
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
