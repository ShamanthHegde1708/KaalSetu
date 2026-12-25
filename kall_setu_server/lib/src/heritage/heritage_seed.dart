import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Verified Indian heritage landmarks seeded idempotently for KaalSetu.
///
/// Modern photographs come from verified Wikimedia Commons / Wikipedia entries;
/// historical archival photographs are verified 19th- and early-20th-century
/// public-domain prints on Wikimedia Commons (`Special:FilePath`).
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1d/Taj_Mahal_%28Edited%29.jpeg/330px-Taj_Mahal_%28Edited%29.jpeg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Tajfromriver1860bourne2.JPG?width=640',
      historicalImageCaption:
          'View from the Yamuna River in the 1860s (Samuel Bourne albumen print)',
      historicalImageSource:
          'Wikimedia Commons — Tajfromriver1860bourne2.JPG (Public Domain)',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3c/Qutb_Minar_2022.jpg/330px-Qutb_Minar_2022.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Iron_pillar_at_the_Qutb_Minar_complex%2C_Delhi_in_1858.jpg?width=640',
      historicalImageCaption:
          'Iron Pillar & Qutb complex courtyard photographed in 1858',
      historicalImageSource:
          'Wikimedia Commons — Iron pillar at the Qutb Minar complex, 1858 (Public Domain)',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d2/Tomb_of_Humayun%2C_Delhi.jpg/330px-Tomb_of_Humayun%2C_Delhi.jpg',
      historicalImageUrl:
          "https://commons.wikimedia.org/wiki/Special:FilePath/Humayun's_Tomb%2C_with_the_Barber's_Tomb_in_the_foreground%2C_Delhi%2C_1858_photograph.jpg?width=640",
      historicalImageCaption:
          "Humayun's Tomb & Barber's Tomb photographed in 1858 (John Murray)",
      historicalImageSource:
          "Wikimedia Commons — Humayun's Tomb 1858 photograph (Public Domain)",
      category: 'Tomb & Garden',
      region: 'North India',
      era: '16th Century CE',
      sourceTitle: "UNESCO World Heritage Centre — Humayun's Tomb (List #232)",
      sourceUrl: 'https://whc.unesco.org/en/list/232/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'red-fort-delhi',
      title: 'Red Fort Complex',
      description:
          'The monumental sandstone palace fortress built by Emperor Shah '
          'Jahan as the ceremonial heart of Shahjahanabad.',
      historicalStory:
          'Constructed between 1639 and 1648 as the royal residence of '
          'Shahjahanabad, the Red Fort (Lal Qila) takes its name from its '
          'massive red sandstone enclosing walls. Inside lie marble pavilions '
          'including Diwan-i-Am (Hall of Public Audience) and Diwan-i-Khas '
          '(Hall of Private Audience), linked by the Stream of Paradise water '
          'channel. Inscribed by UNESCO in 2007, its Lahori Gate remains a '
          'defining symbol of India’s independence celebrations.',
      latitude: 28.65556,
      longitude: 77.24083,
      discoveryRadiusMeters: 300,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/2a/Delhi_fort.jpg/330px-Delhi_fort.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/The_Lahore_Gate_(Western-Gate)_of_the_Red_Fort_in_1858.jpg?width=640',
      historicalImageCaption:
          'Lahori Gate (Western Gate) of the Red Fort in 1858',
      historicalImageSource:
          'Wikimedia Commons — The Lahore Gate of the Red Fort, 1858 (Public Domain)',
      category: 'Fort & Palace',
      region: 'North India',
      era: '17th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Red Fort Complex (List #231)',
      sourceUrl: 'https://whc.unesco.org/en/list/231/',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3f/Jantar_Mantar_at_Jaipur.jpg/330px-Jantar_Mantar_at_Jaipur.jpg',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a5/Rani_ki_vav_02.jpg/330px-Rani_ki_vav_02.jpg',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/en/thumb/f/fc/Kailash_temple_%28Ellora_cave_no_15%29_at_Verul.png/330px-Kailash_temple_%28Ellora_cave_no_15%29_at_Verul.png',
      category: 'Rock-Cut Caves',
      region: 'West India',
      era: '6th–10th Century CE',
      sourceTitle: 'UNESCO World Heritage Centre — Ellora Caves (List #243)',
      sourceUrl: 'https://whc.unesco.org/en/list/243/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'ajanta-caves-maharashtra',
      title: 'Ajanta Caves',
      description:
          'Horseshoe-shaped canyon sanctuaries preserving masterpieces of '
          'ancient Buddhist mural painting and rock-cut sculpture.',
      historicalStory:
          'Excavated into a curved basalt cliff above the Waghora River in two '
          'major phases—around the 2nd–1st centuries BCE and again during the '
          '5th–6th centuries CE under Vakataka patronage—Ajanta’s thirty caves '
          'served as monasteries and prayer halls. Their frescoes depict Jataka '
          'tales with expressive brushwork that influenced Asian art for '
          'centuries. UNESCO inscribed Ajanta Caves in 1983.',
      latitude: 20.55311,
      longitude: 75.70025,
      discoveryRadiusMeters: 300,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c3/Ajanta_%2863%29.jpg/330px-Ajanta_%2863%29.jpg',
      category: 'Rock-Cut Caves',
      region: 'West India',
      era: '2nd BCE – 6th CE',
      sourceTitle: 'UNESCO World Heritage Centre — Ajanta Caves (List #242)',
      sourceUrl: 'https://whc.unesco.org/en/list/242/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'gateway-of-india-mumbai',
      title: 'Gateway of India',
      description:
          'A towering Indo-Saracenic basalt arch overlooking Mumbai harbour, '
          'built to commemorate the 1911 royal landing.',
      historicalStory:
          'Designed by architect George Wittet in the Indo-Saracenic style '
          'combining elements of 16th-century Gujarati architecture, the '
          'Gateway of India stands at Apollo Bunder on the Arabian Sea '
          'waterfront. Completed and inaugurated in 1924, it served as the '
          'ceremonial entry point to Mumbai for decades and later marked the '
          'departure of the last British troops from India in February 1948.',
      latitude: 18.9219,
      longitude: 72.8347,
      discoveryRadiusMeters: 220,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3a/Mumbai_03-2016_30_Gateway_of_India.jpg/330px-Mumbai_03-2016_30_Gateway_of_India.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Historical_Gateway_Of_India.jpg?width=640',
      historicalImageCaption:
          'Early 20th-century archival view of the Gateway of India waterfront',
      historicalImageSource:
          'Wikimedia Commons — Historical Gateway Of India.jpg (Public Domain)',
      category: 'Monument',
      region: 'West India',
      era: 'Early 20th Century CE',
      sourceTitle: 'Maharashtra Tourism — Gateway of India',
      sourceUrl: 'https://maharashtratourism.gov.in',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'khajuraho-monuments-mp',
      title: 'Khajuraho Group of Monuments',
      description:
          'Soaring Nagara-style sandstone temples celebrated for intricate '
          'Chandela sculptural friezes and harmonious architectural balance.',
      historicalStory:
          'Built predominantly between 950 and 1050 CE during the zenith of '
          'the Chandela dynasty, Khajuraho’s surviving Hindu and Jain temples '
          'blend architectural soaring spires (shikharas) with extraordinary '
          'carved reliefs depicting music, dance, mythology, and daily life. '
          'UNESCO inscribed the complex in 1986 as a masterwork of medieval '
          'Indian temple art.',
      latitude: 24.8525,
      longitude: 79.9208,
      discoveryRadiusMeters: 300,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e7/1_Khajuraho.jpg/330px-1_Khajuraho.jpg',
      category: 'Temple',
      region: 'Central India',
      era: '10th–11th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Khajuraho Group of Monuments (List #240)',
      sourceUrl: 'https://whc.unesco.org/en/list/240/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'sanchi-stupa-mp',
      title: 'Buddhist Monuments at Sanchi',
      description:
          'One of the oldest surviving stone Buddhist sanctuaries in India, '
          'crowned by the Great Stupa and richly carved stone gateways.',
      historicalStory:
          'First commissioned by Mauryan Emperor Ashoka in the 3rd century BCE '
          'to house sacred relics, the Great Stupa at Sanchi was later '
          'expanded in stone and framed by four elaborately carved gateways '
          '(toranas) depicting scenes from the life of the Buddha. Overlooking '
          'the Malwa plateau, the hilltop complex preserves pillars, temples, '
          'and monasteries spanning over a millennium. Inscribed by UNESCO in '
          '1989.',
      latitude: 23.4794,
      longitude: 77.7397,
      discoveryRadiusMeters: 280,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/12/East_Gateway_-_Stupa_1_-_Sanchi_Hill_2013-02-21_4398.JPG/330px-East_Gateway_-_Stupa_1_-_Sanchi_Hill_2013-02-21_4398.JPG',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Sanchi_Ashoka_pillar_capital_1880.jpg?width=640',
      historicalImageCaption:
          'Ashoka pillar capital photographed at Sanchi in 1880',
      historicalImageSource:
          'Wikimedia Commons — Sanchi Ashoka pillar capital 1880.jpg (Public Domain)',
      category: 'Monument',
      region: 'Central India',
      era: '3rd BCE – 12th CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Buddhist Monuments at Sanchi (List #524)',
      sourceUrl: 'https://whc.unesco.org/en/list/524/',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/dd/Wide_angle_of_Galigopuram_of_Virupaksha_Temple%2C_Hampi_%2804%29_%28cropped%29.jpg/330px-Wide_angle_of_Galigopuram_of_Virupaksha_Temple%2C_Hampi_%2804%29_%28cropped%29.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Garuda_Temple%2C_Maha_Mandapa_and_Eastern_Gopura%2C_Vitthala_Temple_Complex_1856_photo.jpg?width=640',
      historicalImageCaption:
          'Vitthala Temple Complex photographed in 1856 (Alexander Greenlaw)',
      historicalImageSource:
          'Wikimedia Commons — Vitthala Temple Complex 1856 photo.jpg (Public Domain)',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/47/Konarka_Temple.jpg/330px-Konarka_Temple.jpg',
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
      slug: 'victoria-memorial-kolkata',
      title: 'Victoria Memorial, Kolkata',
      description:
          'A grand white Makrana marble museum and landscaped garden blending '
          'Indo-Saracenic revival and classical European architecture.',
      historicalStory:
          'Built between 1906 and 1921 on the Maidan in Kolkata, the Victoria '
          'Memorial was clad in white Makrana marble from Rajasthan—the same '
          'stone used for the Taj Mahal—and surrounded by expansive reflecting '
          'pools and gardens. Today it operates as a major national museum and '
          'archive housing paintings, manuscripts, and historical collections.',
      latitude: 22.5448,
      longitude: 88.3425,
      discoveryRadiusMeters: 250,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/72/Victoria_Memorial_situated_in_Kolkata.jpg/330px-Victoria_Memorial_situated_in_Kolkata.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Victoria_Memorial_(1920s).jpg?width=640',
      historicalImageCaption:
          'Victoria Memorial in the 1920s shortly after completion',
      historicalImageSource:
          'Wikimedia Commons — Victoria Memorial (1920s).jpg (Public Domain)',
      category: 'Monument',
      region: 'East India',
      era: 'Early 20th Century CE',
      sourceTitle: 'Incredible India — Victoria Memorial Hall',
      sourceUrl: 'https://www.incredibleindia.gov.in',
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
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/dd/Brihadisvara_Temple_during_Maha_Shivaratri-WUS03611_%28edit%29.jpg/330px-Brihadisvara_Temple_during_Maha_Shivaratri-WUS03611_%28edit%29.jpg',
      category: 'Temple',
      region: 'South India',
      era: '11th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Great Living Chola Temples (List #250)',
      sourceUrl: 'https://whc.unesco.org/en/list/250/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'mysore-palace-karnataka',
      title: 'Mysore Palace',
      description:
          'The grand Indo-Saracenic royal residence of the Wadiyar dynasty, '
          'famous for its gilded Durbar Hall and stained-glass ceilings.',
      historicalStory:
          'Rebuilt between 1897 and 1912 after fire damaged the earlier wooden '
          'palace, Amba Vilas (Mysore Palace) blends Hindu, Mughal, Rajput, and '
          'Gothic architectural styles into a luminous granite-and-marble '
          'landmark in Mysuru. Designed by British architect Henry Irwin, its '
          'soaring domes, ornate arches, and carved rosewood doors remain a '
          'centrepiece of Karnataka’s living cultural heritage.',
      latitude: 12.30389,
      longitude: 76.65444,
      discoveryRadiusMeters: 260,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a4/Mysore_Palace_Morning.jpg/330px-Mysore_Palace_Morning.jpg',
      category: 'Fort & Palace',
      region: 'South India',
      era: 'Early 20th Century CE',
      sourceTitle: 'Karnataka Tourism — Mysuru Palace',
      sourceUrl: 'https://karnatakatourism.org',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'charminar-hyderabad',
      title: 'Charminar, Hyderabad',
      description:
          'Four soaring granite minarets rising above the bustling Old City '
          'of Hyderabad, built in 1591 to anchor the Qutb Shahi capital.',
      historicalStory:
          'Constructed in 1591 CE by Muhammad Quli Qutb Shah, the fifth ruler '
          'of the Qutb Shahi dynasty, Charminar sits at the crossroads of '
          'historic trade routes in Hyderabad. Built of granite, limestone, '
          'mortar, and pulverized marble, each of its four minarets rises '
          '48.7 metres high and encloses a stucco-decorated upper mosque.',
      latitude: 17.36163,
      longitude: 78.47467,
      discoveryRadiusMeters: 220,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/71/Charminar_Hyderabad_1.jpg/330px-Charminar_Hyderabad_1.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/The_Char_Minar_gate,_Hyderabad,_in_1880.jpg?width=640',
      historicalImageCaption:
          'Charminar photographed in 1880 (Lala Deen Dayal albumen print)',
      historicalImageSource:
          'Wikimedia Commons — The Char Minar gate, Hyderabad, in 1880.jpg (Public Domain)',
      category: 'Monument',
      region: 'South India',
      era: '16th Century CE',
      sourceTitle: 'Telangana Tourism — Charminar',
      sourceUrl: 'https://tourism.telangana.gov.in',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'hawa-mahal-jaipur',
      title: 'Hawa Mahal, Jaipur',
      description:
          'Jaipur’s iconic red-and-pink sandstone "Palace of the Winds," '
          'pierced by 953 carved lattice windows to catch cooling breezes.',
      historicalStory:
          'Built in 1799 by Maharaja Sawai Pratap Singh and designed by Lal '
          'Chand Ustad, Hawa Mahal rises five slender storeys high like the '
          'crown of Krishna. Its honeycomb of tiny jharokha windows harnessed '
          'the Venturi effect to draw cool air across the royal chambers during '
          'Rajasthan’s scorching summers.',
      latitude: 26.9239,
      longitude: 75.8267,
      discoveryRadiusMeters: 200,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/41/East_facade_Hawa_Mahal_Jaipur_from_ground_level_%28July_2022%29_-_img_01.jpg/330px-East_facade_Hawa_Mahal_Jaipur_from_ground_level_%28July_2022%29_-_img_01.jpg',
      category: 'Fort & Palace',
      region: 'West India',
      era: '18th Century CE',
      sourceTitle: 'Rajasthan Tourism — Hawa Mahal, Jaipur',
      sourceUrl: 'https://www.tourism.rajasthan.gov.in',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'amber-fort-jaipur',
      title: 'Amer (Amber) Fort',
      description:
          'A commanding Rajput citadel rising over Maota Lake, renowned for '
          'its intricate mirror-work Sheesh Mahal and sandstone courtyards.',
      historicalStory:
          'Set on a rocky ridge outside Jaipur, Amer Fort expanded dramatically '
          'under Raja Man Singh I in the late 16th century. Its four tiered '
          'courtyards combine Rajput defensive architecture with delicate '
          'Mughal-inspired marble inlays and the glittering glass mosaics of '
          'the Sheesh Mahal. It forms part of UNESCO’s Hill Forts of Rajasthan '
          'inscribed in 2013.',
      latitude: 26.9859,
      longitude: 75.8507,
      discoveryRadiusMeters: 300,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fb/20191219_Fort_Amber%2C_Amer%2C_Jaipur_0955_9481.jpg/330px-20191219_Fort_Amber%2C_Amer%2C_Jaipur_0955_9481.jpg',
      category: 'Fort & Palace',
      region: 'West India',
      era: '16th–17th Century CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Hill Forts of Rajasthan (List #247)',
      sourceUrl: 'https://whc.unesco.org/en/list/247/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'fatehpur-sikri-up',
      title: 'Fatehpur Sikri',
      description:
          'Emperor Akbar’s short-lived red sandstone capital, crowned by the '
          'towering Buland Darwaza victory gateway.',
      historicalStory:
          'Founded in 1571 by Mughal Emperor Akbar as his imperial capital, '
          'Fatehpur Sikri ("City of Victory") showcases a remarkable synthesis '
          'of Timurid, Persian, and Gujarati architectural craftsmanship. '
          'Although largely abandoned after 1585 due to water constraints, its '
          'palaces, Diwan-i-Khas, Panch Mahal, and colossal Buland Darwaza '
          'survive remarkably intact. Inscribed by UNESCO in 1986.',
      latitude: 27.091,
      longitude: 77.661,
      discoveryRadiusMeters: 320,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b5/Fatehput_Sikiri_Buland_Darwaza_gate_2010.jpg/330px-Fatehput_Sikiri_Buland_Darwaza_gate_2010.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Exterieur_van_de_poort_%27Buland_Darwaza%27_van_het_paleis_van_Fatehpur_Sikri%2C_RP-F-AA3187-G.jpg?width=640',
      historicalImageCaption:
          'Buland Darwaza photographed in the 19th century (Shepherd & Robertson)',
      historicalImageSource:
          'Wikimedia Commons — Buland Darwaza, RP-F-AA3187-G (Public Domain)',
      category: 'Ruins & City',
      region: 'North India',
      era: '16th Century CE',
      sourceTitle: 'UNESCO World Heritage Centre — Fatehpur Sikri (List #255)',
      sourceUrl: 'https://whc.unesco.org/en/list/255/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'meenakshi-temple-madurai',
      title: 'Meenakshi Amman Temple',
      description:
          'An iconic historic temple city on the Vaigai River famed for its '
          'kaleidoscopic multi-storey Dravidian gopuram towers.',
      historicalStory:
          'Anchoring the ancient Tamil city of Madurai on the south bank of '
          'the Vaigai River, the Meenakshi Amman Temple complex took its '
          'present monumental form largely during the Nayak dynasty in the '
          '16th and 17th centuries. Fourteen sculpted gopuram gateway towers '
          'and the Thousand Pillar Hall make it one of India’s most vibrant '
          'living centres of classical architecture, music, and ritual.',
      latitude: 9.9197,
      longitude: 78.1194,
      discoveryRadiusMeters: 260,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e9/An_aerial_view_of_Madurai_city_from_atop_of_Meenakshi_Amman_temple.jpg/330px-An_aerial_view_of_Madurai_city_from_atop_of_Meenakshi_Amman_temple.jpg',
      category: 'Temple',
      region: 'South India',
      era: '16th–17th Century CE',
      sourceTitle: 'Tamil Nadu Tourism — Meenakshi Amman Temple',
      sourceUrl: 'https://www.tamilnadutourism.tn.gov.in',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'golden-temple-amritsar',
      title: 'Sri Harmandir Sahib (Golden Temple)',
      description:
          'The radiant gilded Sikh sanctum floating amid the serene reflective '
          'waters of the Amrit Sarovar in Amritsar.',
      historicalStory:
          'Founded in the late 16th century under the fourth and fifth Sikh '
          'Gurus, Sri Harmandir Sahib is designed with four open doorways to '
          'symbolize openness to people from all directions and backgrounds. '
          'Clad in gleaming gold leaf during the 19th century under Maharaja '
          'Ranjit Singh, the sanctum rises above the sacred Amrit Sarovar '
          'pool and hosts the world’s largest continuous community kitchen '
          '(langar).',
      latitude: 31.62,
      longitude: 74.87639,
      discoveryRadiusMeters: 260,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/94/The_Golden_Temple_of_Amrithsar_7.jpg/330px-The_Golden_Temple_of_Amrithsar_7.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/1880_photograph_of_the_Golden_Temple,_Darbar_Sahib,_sacred_pool_and_nearby_buildings,_Amritsar.jpg?width=640',
      historicalImageCaption:
          'Harmandir Sahib & sacred pool photographed in 1880 (George Craddock)',
      historicalImageSource:
          'Wikimedia Commons — 1880 photograph of the Golden Temple (Public Domain)',
      category: 'Temple',
      region: 'North India',
      era: '16th–19th Century CE',
      sourceTitle: 'Punjab Tourism — Sri Harmandir Sahib, Amritsar',
      sourceUrl: 'https://punjabtourism.punjab.gov.in',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'mahabodhi-temple-bodh-gaya',
      title: 'Mahabodhi Temple Complex',
      description:
          'One of the earliest surviving brick temples in India, marking the '
          'sacred precinct where the Buddha attained enlightenment.',
      historicalStory:
          'Originally established by Mauryan Emperor Ashoka in the 3rd century '
          'BCE beside the Bodhi Tree in Bodh Gaya, the present 50-metre '
          'pyramidal brick sanctuary dates mainly from the 5th–6th centuries CE '
          'during the late Gupta period. Carved stone railings from the Shunga '
          'era still encircle parts of the sacred ground. Inscribed by UNESCO '
          'in 2002.',
      latitude: 24.696,
      longitude: 84.9913,
      discoveryRadiusMeters: 260,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4e/Mahabodhitemple.jpg/330px-Mahabodhitemple.jpg',
      historicalImageUrl:
          'https://commons.wikimedia.org/wiki/Special:FilePath/Bodh_Gaya_Sunga_railings_4.jpg?width=640',
      historicalImageCaption:
          'Shunga-era carved railings at Bodh Gaya photographed in 1880 (H.B.W. Garrick)',
      historicalImageSource:
          'Wikimedia Commons — Bodh Gaya Sunga railings 4.jpg (Public Domain)',
      category: 'Temple',
      region: 'East India',
      era: '3rd BCE – 6th CE',
      sourceTitle:
          'UNESCO World Heritage Centre — Mahabodhi Temple Complex (List #1056)',
      sourceUrl: 'https://whc.unesco.org/en/list/1056/',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'india-gate-delhi',
      title: 'India Gate, New Delhi',
      description:
          'A soaring 42-metre sandstone memorial arch anchoring Kartavya Path '
          'in the ceremonial heart of New Delhi.',
      historicalStory:
          'Designed by Sir Edwin Lutyens and completed in 1931, India Gate '
          'stands as a solemn war memorial inscribed with the names of over '
          '13,000 soldiers of the British Indian Army who died in the First '
          'World War. Surrounded by expansive lawns and reflecting pools, it '
          'remains one of the capital’s most recognizable civic landmarks.',
      latitude: 28.61286,
      longitude: 77.22931,
      discoveryRadiusMeters: 240,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/75/India_Gate_%28All_India_War_Memorial%29.jpg/330px-India_Gate_%28All_India_War_Memorial%29.jpg',
      category: 'Monument',
      region: 'North India',
      era: 'Early 20th Century CE',
      sourceTitle: 'Incredible India — India Gate, New Delhi',
      sourceUrl: 'https://www.incredibleindia.gov.in',
      isPublished: true,
      createdAt: now,
    ),
    HeritagePlace(
      slug: 'elephanta-caves-mumbai',
      title: 'Elephanta Caves',
      description:
          'Island rock-cut basalt sanctuaries in Mumbai Harbour celebrated for '
          'the monumental three-headed Trimurti sculpture.',
      historicalStory:
          'Carved primarily in the 5th to 6th centuries CE on Gharapuri Island '
          'across Mumbai Harbour, the Elephanta Caves preserve sweeping '
          'pillared halls dedicated to Shiva. The centerpiece is the towering '
          'six-metre Trimurti relief depicting creator, preserver, and '
          'destroyer aspects emerging from living stone. Inscribed by UNESCO '
          'in 1987.',
      latitude: 18.96333,
      longitude: 72.93139,
      discoveryRadiusMeters: 280,
      imageUrl:
          'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d9/Elephanta_Caves_Trimurti.jpg/330px-Elephanta_Caves_Trimurti.jpg',
      category: 'Rock-Cut Caves',
      region: 'West India',
      era: '5th–6th Century CE',
      sourceTitle: 'UNESCO World Heritage Centre — Elephanta Caves (List #244)',
      sourceUrl: 'https://whc.unesco.org/en/list/244/',
      isPublished: true,
      createdAt: now,
    ),
  ];
}

/// Inserts missing seed landmarks and backfills photo metadata on existing rows.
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
    } else if (existing.imageUrl == null ||
        (existing.historicalImageUrl == null &&
            place.historicalImageUrl != null)) {
      await HeritagePlace.db.updateRow(
        session,
        existing.copyWith(
          imageUrl: existing.imageUrl ?? place.imageUrl,
          historicalImageUrl:
              existing.historicalImageUrl ?? place.historicalImageUrl,
          historicalImageCaption:
              existing.historicalImageCaption ?? place.historicalImageCaption,
          historicalImageSource:
              existing.historicalImageSource ?? place.historicalImageSource,
        ),
      );
    }
  }

  return inserted;
}
