/// Cultural Calendar Events Data
/// Provides 12 detailed heritage events spread across all months of the year
/// for testing and demonstration purposes.

import '../../models/heritage_event.dart';

/// Calendar events covering diverse cultural heritage dates throughout the year.
/// Events are strategically distributed across all 12 months for easy testing.
class CalendarEvents {
  /// Returns a list of 12 cultural calendar events, one for each month.
  ///
  /// Each event includes comprehensive details:
  /// - Unique identifier
  /// - Title and name
  /// - Date (spread across all months)
  /// - Geographic region/culture
  /// - Category classification
  /// - Brief summary
  /// - Historical context
  /// - Associated traditions
  static List<HeritageEvent> getAllEvents() {
    return [
      // January - New Year's Day (Global)
      HeritageEvent(
        id: 'jan-001',
        title: "Gregorian New Year",
        date: DateTime(2024, 1, 1),
        region: 'Global/International',
        category: 'New Year',
        summary:
            "Celebration of the beginning of a new year on the Gregorian calendar, "
            "observed in most countries worldwide with fireworks, parties, and personal "
            "resolutions for the year ahead.",
        history:
            "The Babylonians were the first to make recorded celebrations in honor of "
            "the new year, approximately 4,000 years ago. The Romans later designated "
            "January 1 as the start of the new year in 153 BCE, naming the month after "
            "Janus, the god of beginnings and transitions.",
        traditions: [
          'Fireworks displays at midnight',
          'Countdown celebrations in Times Square and worldwide',
          'Making New Year\'s resolutions',
          'Eating symbolic foods for good luck (black-eyed peas, grapes, noodles)',
          'First-footling (first visitor of the new year)'
        ],
      ),

      // February - Lantern Festival (China)
      HeritageEvent(
        id: 'feb-001',
        title: "Lantern Festival (Yuan Xiao Jie)",
        date: DateTime(2024, 2, 24),
        region: 'China/East Asia',
        category: 'Festival of Lights',
        summary:
            "Marks the final day of the Chinese New Year celebrations, featuring "
            "elaborate lantern displays, riddle-solving, and sweet rice balls "
            "symbolizing family reunion and spiritual enlightenment.",
        history:
            "The Lantern Festival dates back to the Han Dynasty (206 BCE - 220 CE) "
            "and has Taoist, Buddhist, and folk origins. It is celebrated on the 15th "
            "day of the first lunar month, when the first full moon appears. Historically, "
            "emperors would perform lion dances and people would carry lanterns to temples.",
        traditions: [
          'Displaying and parading decorated lanterns',
          'Solving riddles written on lanterns',
          'Eating tangyuan (sweet rice balls)',
          'Lion and dragon dances',
          'Releasing lanterns into rivers or skies'
        ],
      ),

      // March - Holi (India/Nepal)
      HeritageEvent(
        id: 'mar-001',
        title: "Holi - Festival of Colors",
        date: DateTime(2024, 3, 25),
        region: 'India/Nepal',
        category: 'Spring Festival',
        summary:
            "Vibrant spring festival celebrating the victory of good over evil, arrival "
            "of spring, and the power of love. Participants throw colored powders, water, "
            "and engage in festive community gatherings.",
        history:
            "Holi has ancient roots, possibly pre-Indo-Aryan, and is mentioned in "
            "scriptures dating to the 4th century CE. It celebrates the divine love of "
            "Krishna and Radha, as well as the legend of Prahlad and Holika, where "
            "bonfires are lit on the eve of Holi to commemorate good triumphing over evil.",
        traditions: [
          'Throwing colored powders (gulal) and water',
          'Bonfires on Holika Dahan (eve of Holi)',
          'Feasting on gujiya and other sweets',
          'Playing music and dancing in streets',
          'Visiting friends and family to apply colors'
        ],
      ),

      // April - Qingming Festival (China)
      HeritageEvent(
        id: 'apr-001',
        title: "Qingming Festival (Tomb-Sweeping Day)",
        date: DateTime(2024, 4, 4),
        region: 'China/East Asia',
        category: 'Ancestor Veneration',
        summary:
            "Traditional Chinese holiday for tomb sweeping and ancestor worship, "
            "observed by cleaning gravesites, making offerings, and spring outings. "
            "One of the most important festivals for honoring family ancestors.",
        history:
            "Qingming has been observed for over 2,500 years, originating during the "
            "Zhou Dynasty. It falls on the first day of the 5th solar term of the "
            "Chinese lunisolar calendar. The festival combines ancestor reverence with "
            "celebration of spring's arrival, as families tend graves and then enjoy "
            "outdoor activities.",
        traditions: [
          'Cleaning gravesites and removing weeds',
          'Offering food, tea, wine, and incense',
          'Paper money and spirit money burning',
          'Spring outings (tqing) - picnics in nature',
          'Flying kites',
          'Placing willow branches on gates to ward off evil'
        ],
      ),

      // May - Vesak (Sri Lanka/Global Buddhist)
      HeritageEvent(
        id: 'may-001',
        title: "Vesak - Buddha Purnima",
        date: DateTime(2024, 5, 23),
        region: 'Sri Lanka/Global Buddhist',
        category: 'Religious Festival',
        summary:
            "Commemorates the birth, enlightenment, and death (parinirvana) of "
            "Gautama Buddha. Observed by Buddhists worldwide with temple visits, "
            "meditation, offering flowers and candles, and acts of kindness.",
        history:
            "Vesak was formally recognized at the 1950 World Fellowship of Buddhists "
            "conference in Sri Lanka. The date is based on the lunar calendar, falling "
            "on the full moon day of the Vaisakha month (May). It is celebrated as a "
            "public holiday in Sri Lanka, India, Nepal, and other Buddhist nations.",
        traditions: [
          'Visiting temples and offering prayers',
          'Raising the Buddhist flag',
          'Offering flowers, candles, and incense',
          'Releasing captive birds and animals (symbolic liberation)',
          'Vegetarian meals and sharing food with the needy',
          'Meditation and Dharma talks'
        ],
      ),

      // June - Dragon Boat Festival (China)
      HeritageEvent(
        id: 'jun-001',
        title: "Dragon Boat Festival (Duanwu Jie)",
        date: DateTime(2024, 6, 10),
        region: 'China/East Asia',
        category: 'Dragon Boat',
        summary:
            "Commemorates the death of the ancient Chinese poet Qu Yuan, featuring "
            "zongzi (sticky rice dumplings), realgar wine, and elaborate dragon boat "
            "races on rivers and lakes to honor his memory and ward off evil.",
        history:
            "The festival dates to the Warring States period (c. 475-221 BCE) and "
            "honors Qu Yuan, a poet and minister who drowned himself in the Miluo River "
            "in 278 BCE as protest against corrupt rulers. Locals raced out in boats to "
            "save him or retrieve his body, and threw zongzi into the river so fish "
            "would eat them instead of his body.",
        traditions: [
          'Dragon boat races with drum-beating teams',
          'Eating zongzi (bamboo leaf-wrapped rice dumplings)',
          'Drinking realgar wine (xiong huang jiu)',
          'Hanging calamus and mugwort on doors',
          'Wearing perfume pouches (xiang bao)',
          'Balancing eggs at noon for good health'
        ],
      ),

      // July - Gion Matsuri (Kyoto, Japan)
      HeritageEvent(
        id: 'jul-001',
        title: "Gion Matsuri - Kyoto Festival",
        date: DateTime(2024, 7, 17),
        region: 'Japan/Kyoto',
        category: 'Seasonal Festival',
        summary:
            "One of Japan's most famous and oldest festivals, spanning the entire "
            "month of July with massive yamaboko floats, traditional music, and "
            "culminating in spectacular processions. Originates from a purification "
            "ritual to appease the gods during a plague.",
        history:
            "Gion Matsuri traces its origins to 869 CE, when a devastating plague "
            "struck Kyoto. The imperial court organized a festival to appease the gods, "
            "hanging up shields and halberds to purify the city. Over centuries, it "
            "evolved into the grand festival featuring elaborate floats (yamaboko) that "
            "can be over 25 meters tall and weigh several tons.",
        traditions: [
          'Yamaboko junko (float processions) on July 17 and 24',
          'Chigo procession (sacred child bearer)',
          'Traditional music (ayashi, bells, drums)',
          'Kimono-wearing participants and spectators',
          'Festival food: yakitori, takoyaki, okonomiyaki',
          'Mikoshi (portable shrine) processions'
        ],
      ),

      // August - Obon (Japan)
      HeritageEvent(
        id: 'aug-001',
        title: "Obon - Ancestor Festival",
        date: DateTime(2024, 8, 15),
        region: 'Japan/Global Japanese',
        category: 'Ancestor Veneration',
        summary:
            "Buddhist festival honoring the spirits of ancestors, observed by cleaning "
            "gravesites, performing Bon Odori (bon dance), hanging lanterns, and guiding "
            "spirits back to the spirit world. A time for family reunions and remembering "
            "family heritage.",
        history:
            "Obon originates from the Ullambana Sutra, a Buddhist scripture about "
            "Maudgalyayana's rescue of his mother from the realm of hungry ghosts. "
            "The festival was introduced to Japan in 538 CE and varies by region: "
            "some observe it in July (Shichigetsu Obon), others in August (Kyu Bon).",
        traditions: [
          'Bon Odori (circle dancing) in yukata',
          'Torōchōchin (paper lanterns) guiding spirits',
          'Family grave cleaning and offerings',
          'Shōryō-uma (cucumber and eggplant horses/spirits)',
          'Eitaikyo (eternal sutra recitation)',
          'Floating lanterns on rivers (toro nagashi)'
        ],
      ),

      // September - Mid-Autumn Festival (East Asia)
      HeritageEvent(
        id: 'sep-001',
        title: "Mid-Autumn Festival (Zhong Qiu Jie)",
        date: DateTime(2024, 9, 15),
        region: 'China/Vietnam/Global East Asian',
        category: 'Harvest Festival',
        summary:
            "Celebrates the harvest and the full moon, featuring mooncake sharing, "
            "lantern displays, and family reunions. Considered the second most important "
            "Chinese festival after Lunar New Year, symbolizing completeness and unity.",
        history:
            "The festival has roots in moon worship dating to the Shang Dynasty (1600-1046 BCE), "
            "with formal celebrations beginning in the Tang Dynasty (618-907 CE). The "
            "date is the 15th day of the 8th lunar month, when the moon is fullest and "
            "brightest. Associated with the legend of Chang'e, the moon goddess.",
        traditions: [
          'Sharing and eating mooncakes',
          'Moon gazing and appreciation',
          'Displaying lanterns (often decorative)',
          'Osmanthus flowers and wine',
          'Family reunions and gratitude',
          'Rabbit folklore (Jade Rabbit on the moon)'
        ],
      ),

      // October - Diwali (India/Global Hindu)
      HeritageEvent(
        id: 'oct-001',
        title: "Diwali - Festival of Lights",
        date: DateTime(2024, 11, 1),
        region: 'India/Global Hindu',
        category: 'Festival of Lights',
        summary:
            "Major Hindu festival celebrating the spiritual victory of light over darkness, "
            "good over evil, and knowledge over ignorance. Observed by lighting lamps (diyas), "
            "fireworks, worship of Lakshmi (goddess of wealth), and family gatherings.",
        history:
            "Diwali's origins are ancient and multifaceted, marking different events in "
            "various Indian traditions: Lord Rama's return to Ayodhya, Krishna's victory "
            "over Narakasura, and the worship of Lakshmi. The festival falls on the new "
            "moon day (Amavasya) of the Kartik month. It is celebrated by Hindus, Jains, "
            "and Sikhs worldwide, often over 5 days.",
        traditions: [
          'Lighting diyas (oil lamps) and candles',
          'Fireworks and firecrackers',
          'Worship of Lakshmi and Ganesha',
          'Rangoli (colorful floor designs)',
          'Sharing sweets and gifts',
          'New clothes and home decoration',
          'Exchanging gifts and cards'
        ],
      ),

      // November - Day of the Dead (Mexico)
      HeritageEvent(
        id: 'nov-001',
        title: "Día de los Muertos - Day of the Dead",
        date: DateTime(2024, 11, 2),
        region: 'Mexico/Global Latino',
        category: 'Ancestor Veneration',
        summary:
            "Vibrant Mexican holiday honoring deceased loved ones, featuring colorful "
            "altars (ofrendas), sugar skulls, marigold flowers, and visits to graves. "
            "A joyful celebration of life and memory rather than mournful observance.",
        history:
            "Día de los Muertos blends indigenous Aztec traditions with Spanish Catholic "
            "influence, observed on November 1-2 corresponding with All Saints' and All "
            "Souls' Days. The holiday recognizes death as a natural part of the human "
            "experience and maintains spiritual connections with ancestors.",
        traditions: [
          'Building ofrendas (altars) with photos and mementos',
          'Decorating with cempasúchil (marigold) flowers',
          'Creating calaveras (sugar skulls) and pan de muerto',
          'Visiting gravesites with offerings',
          'Cooking favorite foods of the deceased',
          'Wearing catrina/makeup and festive clothing',
          'Playing music and sharing stories'
        ],
      ),

      // December - Christmas (Global Christian)
      HeritageEvent(
        id: 'dec-001',
        title: "Christmas - Nativity Celebration",
        date: DateTime(2024, 12, 25),
        region: 'Global/Christian',
        category: 'Religious Festival',
        summary:
            "Commemorates the birth of Jesus Christ, observed by Christians worldwide "
            "with religious services, gift-giving, family gatherings, and diverse cultural "
            "traditions. A global holiday celebrated both religiously and secularly.",
        history:
            "Christmas was first celebrated in Rome in 336 CE, though the exact date was "
            "not fixed until the 4th century. The celebration incorporates pre-existing "
            "winter solstice festivals, Roman Saturnalia, and Germanic Yule traditions. "
            "December 25 was chosen to coincide with the Roman feast of Dies Natalis Solis "
            "Invicti (birthday of the unconquered sun).",
        traditions: [
          'Attending church services and nativity plays',
          'Exchanging gifts and cards',
          'Decorating Christmas trees and homes',
          'Sharing meals and special foods (turkey, ham, pudding)',
          'Hanging stockings and mistletoe',
          'Santa Claus and gift-bringer folklore',
          'Charitable giving and community service'
        ],
      ),
    ];
  }
}