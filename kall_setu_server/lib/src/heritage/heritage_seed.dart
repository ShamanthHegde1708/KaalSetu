import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Verified UNESCO World Heritage sites seeded idempotently for KaalSetu.
///
/// Coordinates and official source references come from the UNESCO World
/// Heritage Centre (`whc.unesco.org`).
List<HeritagePlace> buildInitialHeritagePlaces() {
  final now = DateTime.now().toUtc();
  return [
    HeritagePlace(
      slug: 'taj-mahal-agra',
      title: 'Taj Mahal',
      description:
          'An ivory-white marble mausoleum on the south bank of the Yamuna '
          'River, celebrated as the pinnacle of Mughal architecture.',
      historicalStory:
          'Commissioned in 1631 by Mughal Emperor Shah Jahan in memory of his '
          'wife Mumtaz Mahal, the Taj Mahal complex was constructed between '
          '1631 and 1648 under imperial supervision. Set within a symmetrical '
          'charbagh garden divided by water channels, the mausoleum pairs '
          'Makrana white marble with inlaid semi-precious stones in floral '
          'and geometric patterns (pietra dura) and masterfully proportioned '
          'calligraphic bands. Its four corner minarets lean slightly outward '
          'by design, protecting the central dome in the event of an '
          'earthquake. Recognized as a UNESCO World Heritage Site in 1983, '
          'the complex integrates a red sandstone mosque, a jawab pavilion, '
          'and a monumental gateway.',
      latitude: 27.17417,
      longitude: 78.04222,
      discoveryRadiusMeters: 250,
      imageUrl: null,
      category: 'Tomb & Garden',
      region: 'North India',
      era: '17th Century CE',
      sourceTitle: 'UNESCO World Heritage Centre — Taj Mahal (List #252)',
      sourceUrl: 'https://whc.unesco.org/en/list/252/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'qutb-minar-delhi',
      title: 'Qutb Minar & Monuments',
      description:
          'A soaring 72.5-metre red sandstone victory tower surrounded by '
          'early Indo-Islamic monuments and the famed ancient Iron Pillar.',
      historicalStory:
          'Begun in the late 12th century under Qutb ud-Din Aibak and '
          'expanded by his successor Iltutmish, Qutb Minar rises five tapering '
          'storeys framed by intricate bands of inscriptions and fluted '
          'masonry. At its base stands the Quwwat-ul-Islam Mosque, incorporating '
          'carved pillars from earlier structures, alongside the remarkable '
          'Iron Pillar of Delhi—a metallurgy marvel standing over seven metres '
          'tall that has resisted severe rusting for over a millennium. The '
          'Alai Darwaza gateway nearby marks an early milestone of true arch '
          'and dome construction in India. UNESCO inscribed the Qutb Minar '
          'complex in 1993.',
      latitude: 28.52583,
      longitude: 77.18528,
      discoveryRadiusMeters: 250,
      imageUrl: null,
      category: 'Monument',
      region: 'North India',
      era: '12th–14th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Qutb Minar and its Monuments (List #233)',
      sourceUrl: 'https://whc.unesco.org/en/list/233/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'humayuns-tomb-delhi',
      title: "Humayun's Tomb",
      description:
          'The Indian subcontinent’s first monumental garden tomb, inspiring '
          'Mughal imperial mausoleums for generations to come.',
      historicalStory:
          'Built in the 1560s under the patronage of Empress Bega Begum, the '
          'widow of Emperor Humayun, this mausoleum introduced the Persian '
          'charbagh garden-tomb tradition to India at grand scale. Designed by '
          'architect Mirak Mirza Ghiyas, the structure rests on an arcaded red '
          'sandstone platform crowned by a double dome clad in white marble. '
          'Four axial water channels divide the walled garden into symmetrical '
          'quadrants reflecting the concept of paradise gardens. Its layout '
          'and material interplay directly influenced later monuments, '
          'culminating in the Taj Mahal nearly a century later. UNESCO listed '
          "Humayun's Tomb in 1993.",
      latitude: 28.59333,
      longitude: 77.25056,
      discoveryRadiusMeters: 250,
      imageUrl: null,
      category: 'Tomb & Garden',
      region: 'North India',
      era: '16th Century CE',
      sourceTitle: "UNESCO World Heritage Centre — Humayun's Tomb (List #232)",
      sourceUrl: 'https://whc.unesco.org/en/list/232/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'jantar-mantar-jaipur',
      title: 'Jantar Mantar, Jaipur',
      description:
          'An extraordinary open-air astronomical observatory crafted in '
          'marble and stone to measure time, eclipses, and celestial positions.',
      historicalStory:
          'Built in the early 18th century by the Rajput ruler Sawai Jai Singh '
          'II, the Jantar Mantar in Jaipur preserves the largest and most '
          'accurate set of masonry astronomical instruments from his five '
          'observatories. Designed to be read with the naked eye, its twenty '
          'sculptural instruments include the colossal Samrat Yantra sundial, '
          'capable of measuring local solar time with remarkable precision. '
          'The observatory blended Indian, Islamic, and European astronomical '
          'traditions of its age into monumental civic architecture, earning '
          'UNESCO World Heritage status in 2010.',
      latitude: 26.92472,
      longitude: 75.82500,
      discoveryRadiusMeters: 200,
      imageUrl: null,
      category: 'Observatory',
      region: 'West India',
      era: '18th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — The Jantar Mantar, Jaipur (List #1338)',
      sourceUrl: 'https://whc.unesco.org/en/list/1338/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'rani-ki-vav-patan',
      title: 'Rani-ki-Vav (Queen’s Stepwell)',
      description:
          'A seven-storey inverted temple carved beneath the earth to honour '
          'groundwater with hundreds of Maru-Gurjara sculptures.',
      historicalStory:
          'Constructed during the 11th century in Patan on the banks of the '
          'Saraswati River, Rani-ki-Vav was commissioned as a memorial to King '
          'Bhimdev I of the Chaulukya (Solanki) dynasty. Rather than building '
          'a monument soaring upward, its artisans carved downward through '
          'seven stepped levels of colonnaded pavilions toward a deep circular '
          'well. Over five hundred principal sculptures and more than a '
          'thousand minor figures depict deities, celestial beings, and '
          'everyday motifs in the ornate Maru-Gurjara style, celebrating water '
          'as sacred sustenance. Silted over for centuries, it was rediscovered '
          'and excavated in the 20th century and inscribed by UNESCO in 2014.',
      latitude: 23.85889,
      longitude: 72.10167,
      discoveryRadiusMeters: 200,
      imageUrl: null,
      category: 'Stepwell',
      region: 'West India',
      era: '11th Century CE',
      sourceTitle:
          "UNESCO World Heritage Centre — Rani-ki-Vav (the Queen's Stepwell) (List #922)",
      sourceUrl: 'https://whc.unesco.org/en/list/922/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'ellora-caves-maharashtra',
      title: 'Ellora Caves',
      description:
          'Thirty-four rock-cut Buddhist, Hindu, and Jain sanctuaries carved '
          'side by side into a dramatic basalt cliff face.',
      historicalStory:
          'Carved along a two-kilometre basalt escarpment between roughly 600 '
          'and 1000 CE, Ellora brings together Buddhist, Brahmanical (Hindu), '
          'and Jain monasteries and temples in an uninterrupted sequence that '
          'reflects centuries of religious coexistence and royal patronage. '
          'Its crowning achievement is Cave 16, the Kailasa Temple—the largest '
          'single monolithic rock excavation in the world—hewn top-down from '
          'the cliff by Rashtrakuta artisans without adding a single block of '
          'stone. UNESCO inscribed Ellora Caves in 1983.',
      latitude: 20.02639,
      longitude: 75.17917,
      discoveryRadiusMeters: 300,
      imageUrl: null,
      category: 'Rock-Cut Caves',
      region: 'West India',
      era: '6th–10th Century CE',
      sourceTitle: 'UNESCO World Heritage Centre — Ellora Caves (List #243)',
      sourceUrl: 'https://whc.unesco.org/en/list/243/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'hampi-monuments-karnataka',
      title: 'Group of Monuments at Hampi',
      description:
          'Dramatic granite-boulder ruins of the former Vijayanagara capital, '
          'renowned for its stone chariot, musical pillars, and river temples.',
      historicalStory:
          'Once the prosperous capital of the Vijayanagara Empire from the 14th '
          'to 16th centuries, Hampi occupies a surreal landscape of massive '
          'granite boulders along the Tungabhadra River. Foreign travellers of '
          'the era described bustling bazaars, aqueducts, fortified gates, and '
          'soaring Dravidian temple complexes such as Virupaksha and Vittala. '
          'At the Vittala Temple stand the iconic carved Stone Chariot and '
          'columns renowned for their acoustic resonance. Following the '
          "empire's defeat in 1565, the city was gradually abandoned, leaving "
          'an expansive open-air archaeological heritage inscribed by UNESCO '
          'in 1986.',
      latitude: 15.31444,
      longitude: 76.47167,
      discoveryRadiusMeters: 350,
      imageUrl: null,
      category: 'Ruins & City',
      region: 'South India',
      era: '14th–16th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Group of Monuments at Hampi (List #241)',
      sourceUrl: 'https://whc.unesco.org/en/list/241/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'konark-sun-temple-odisha',
      title: 'Sun Temple, Konark',
      description:
          'A monumental 13th-century Kalinga temple sculpted as the colossal '
          'chariot of Surya, the Sun God, with twelve pairs of carved wheels.',
      historicalStory:
          'Erected in the 13th century under King Narasimhadeva I of the '
          'Eastern Ganga dynasty, the Sun Temple at Konark sits close to the '
          'Bay of Bengal shoreline as a stone tribute to Surya. Its artisans '
          'conceived the entire sanctuary as a celestial chariot pulled by '
          'seven sculpted horses and resting on twenty-four intricately carved '
          'wheels—each acting as a sundial whose spokes cast precise shadows. '
          'Even after the partial collapse of its towering main sanctum, the '
          'surviving audience hall and wheel reliefs represent a supreme '
          'achievement of Kalinga architecture. Inscribed by UNESCO in 1984.',
      latitude: 19.88750,
      longitude: 86.09472,
      discoveryRadiusMeters: 250,
      imageUrl: null,
      category: 'Temple',
      region: 'East India',
      era: '13th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Sun Temple, Konârak (List #246)',
      sourceUrl: 'https://whc.unesco.org/en/list/246/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'brihadisvara-temple-thanjavur',
      title: 'Brihadisvara Temple, Thanjavur',
      description:
          'A towering 11th-century granite sanctuary crowned by a monumental '
          'vimana, anchoring the Great Living Chola Temples.',
      historicalStory:
          'Completed around 1010 CE during the reign of Chola Emperor Rajaraja '
          'I, the Brihadisvara Temple at Thanjavur showcases the engineering '
          'mastery and artistic brilliance of the Chola dynasty. Built of '
          'granite in a delta plain with no nearby quarries, its stepped '
          'pyramidal vimana rises over 60 metres above a spacious fortified '
          'courtyard covered in detailed Tamil inscriptions recording grants, '
          'dancers, musicians, and temple administration. Part of UNESCO’s '
          'Great Living Chola Temples—alongside Gangaikondacholapuram and '
          'Darasuram—the complex remains an active centre of living cultural '
          'heritage.',
      latitude: 10.78386,
      longitude: 79.13158,
      discoveryRadiusMeters: 250,
      imageUrl: null,
      category: 'Temple',
      region: 'South India',
      era: '11th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Great Living Chola Temples (List #250)',
      sourceUrl: 'https://whc.unesco.org/en/list/250/',
      isPublished: true,
      createdAt: now,
    ),
  ];
}

/// Inserts missing seed landmarks without overwriting existing rows.
Future<int> seedHeritagePlaces(Session session) async {
  final seeds = buildInitialHeritagePlaces();
  var inserted = 0;

  for (final place in seeds) {
    final existing = await HeritagePlace.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(place.slug),
    );
    if (existing == null) {
      await HeritagePlace.db.insertRow(session, place);
      inserted++;
    }
  }

  return inserted;
}
