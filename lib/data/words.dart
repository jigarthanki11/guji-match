import 'package:flutter/painting.dart';

export 'language.dart';

/// A single word the child learns by completing its picture puzzle.
class Word {
  const Word({
    required this.id,
    required this.gujarati,
    required this.transliteration,
    required this.english,
  });

  /// Stable id; also the name of the image (`assets/images/<id>.svg`) and the
  /// optional recording (`assets/audio/words/<id>.mp3`).
  final String id;
  final String gujarati;
  final String transliteration;
  final String english;

  String get imageAsset => 'assets/images/$id.svg';
  String get recordingAsset => 'assets/audio/words/$id.mp3';
}

/// A themed group of words played in order.
class WordCategory {
  const WordCategory({
    required this.id,
    required this.gujarati,
    required this.english,
    required this.color,
    required this.coverWordId,
    required this.words,
    this.premium = false,
  });

  final String id;
  final String gujarati;
  final String english;
  final Color color;
  final String coverWordId;
  final List<Word> words;

  /// Paid categories are locked until the one-time unlock is bought.
  final bool premium;

  Word get cover => words.firstWhere((w) => w.id == coverWordId);
}

/// Wild and farm animals. Household animals are in [pets], with no overlap.
const animals = WordCategory(
  id: 'animals',
  gujarati: 'પ્રાણીઓ',
  english: 'Animals',
  color: Color(0xFF7CC6A4),
  coverWordId: 'lion',
  words: [
    Word(
        id: 'lion', gujarati: 'સિંહ', transliteration: 'sinh', english: 'Lion'),
    Word(
        id: 'elephant',
        gujarati: 'હાથી',
        transliteration: 'haathi',
        english: 'Elephant'),
    Word(
        id: 'tiger',
        gujarati: 'વાઘ',
        transliteration: 'vaagh',
        english: 'Tiger'),
    Word(
        id: 'monkey',
        gujarati: 'વાંદરો',
        transliteration: 'vaandro',
        english: 'Monkey'),
    Word(id: 'cow', gujarati: 'ગાય', transliteration: 'gaay', english: 'Cow'),
    Word(
        id: 'camel',
        gujarati: 'ઊંટ',
        transliteration: 'oont',
        english: 'Camel'),
  ],
);

const fruits = WordCategory(
  id: 'fruits',
  gujarati: 'ફળો',
  english: 'Fruits',
  color: Color(0xFFFFB74D),
  coverWordId: 'mango',
  words: [
    Word(
        id: 'mango',
        gujarati: 'કેરી',
        transliteration: 'keri',
        english: 'Mango'),
    Word(
        id: 'banana',
        gujarati: 'કેળું',
        transliteration: 'kelu',
        english: 'Banana'),
    Word(
        id: 'apple',
        gujarati: 'સફરજન',
        transliteration: 'safarjan',
        english: 'Apple'),
    Word(
        id: 'grapes',
        gujarati: 'દ્રાક્ષ',
        transliteration: 'draksh',
        english: 'Grapes'),
    Word(
        id: 'orange',
        gujarati: 'નારંગી',
        transliteration: 'narangi',
        english: 'Orange'),
    Word(
        id: 'watermelon',
        gujarati: 'તરબૂચ',
        transliteration: 'tarbuch',
        english: 'Watermelon'),
  ],
);

const verbs = WordCategory(
  id: 'verbs',
  gujarati: 'ક્રિયાઓ',
  english: 'Actions',
  color: Color(0xFF9575CD),
  coverWordId: 'jump',
  premium: true,
  words: [
    Word(
        id: 'run',
        gujarati: 'દોડવું',
        transliteration: 'dodvu',
        english: 'Run'),
    Word(
        id: 'walk',
        gujarati: 'ચાલવું',
        transliteration: 'chaalvu',
        english: 'Walk'),
    Word(
        id: 'eat',
        gujarati: 'ખાવું',
        transliteration: 'khaavu',
        english: 'Eat'),
    Word(
        id: 'drink',
        gujarati: 'પીવું',
        transliteration: 'peevu',
        english: 'Drink'),
    Word(
        id: 'sleep',
        gujarati: 'સૂવું',
        transliteration: 'suvu',
        english: 'Sleep'),
    Word(
        id: 'play',
        gujarati: 'રમવું',
        transliteration: 'ramvu',
        english: 'Play'),
    Word(
        id: 'dance',
        gujarati: 'નાચવું',
        transliteration: 'naachvu',
        english: 'Dance'),
    Word(
        id: 'sing',
        gujarati: 'ગાવું',
        transliteration: 'gaavu',
        english: 'Sing'),
    Word(
        id: 'read',
        gujarati: 'વાંચવું',
        transliteration: 'vaanchvu',
        english: 'Read'),
    Word(
        id: 'write',
        gujarati: 'લખવું',
        transliteration: 'lakhvu',
        english: 'Write'),
    Word(
        id: 'jump',
        gujarati: 'કૂદવું',
        transliteration: 'kudvu',
        english: 'Jump'),
    Word(
        id: 'swim',
        gujarati: 'તરવું',
        transliteration: 'tarvu',
        english: 'Swim'),
    Word(
        id: 'laugh',
        gujarati: 'હસવું',
        transliteration: 'hasvu',
        english: 'Laugh'),
    Word(
        id: 'cry', gujarati: 'રડવું', transliteration: 'radvu', english: 'Cry'),
    Word(
        id: 'bathe',
        gujarati: 'નહાવું',
        transliteration: 'nahaavu',
        english: 'Bathe'),
  ],
);

const buildings = WordCategory(
  id: 'buildings',
  gujarati: 'ઇમારતો',
  english: 'Buildings',
  color: Color(0xFF64B5F6),
  coverWordId: 'house',
  premium: true,
  words: [
    Word(
        id: 'house', gujarati: 'ઘર', transliteration: 'ghar', english: 'House'),
    Word(
        id: 'hut',
        gujarati: 'ઝૂંપડી',
        transliteration: 'jhumpdi',
        english: 'Hut'),
    Word(
        id: 'school',
        gujarati: 'શાળા',
        transliteration: 'shaala',
        english: 'School'),
    Word(
        id: 'hospital',
        gujarati: 'દવાખાનું',
        transliteration: 'davaakhaanu',
        english: 'Hospital'),
    Word(
        id: 'temple',
        gujarati: 'મંદિર',
        transliteration: 'mandir',
        english: 'Temple'),
    Word(
        id: 'shop',
        gujarati: 'દુકાન',
        transliteration: 'dukaan',
        english: 'Shop'),
    Word(
        id: 'palace',
        gujarati: 'મહેલ',
        transliteration: 'mahel',
        english: 'Palace'),
    Word(
        id: 'castle',
        gujarati: 'કિલ્લો',
        transliteration: 'killo',
        english: 'Castle'),
    Word(
        id: 'tent',
        gujarati: 'તંબુ',
        transliteration: 'tambu',
        english: 'Tent'),
    Word(
        id: 'lighthouse',
        gujarati: 'દીવાદાંડી',
        transliteration: 'deevaadaandi',
        english: 'Lighthouse'),
    Word(
        id: 'bridge',
        gujarati: 'પુલ',
        transliteration: 'pul',
        english: 'Bridge'),
    Word(
        id: 'barn',
        gujarati: 'કોઠાર',
        transliteration: 'kothaar',
        english: 'Barn'),
    Word(
        id: 'library',
        gujarati: 'પુસ્તકાલય',
        transliteration: 'pustakaalay',
        english: 'Library'),
    Word(
        id: 'station',
        gujarati: 'સ્ટેશન',
        transliteration: 'station',
        english: 'Station'),
    Word(
        id: 'windmill',
        gujarati: 'પવનચક્કી',
        transliteration: 'pavanchakki',
        english: 'Windmill'),
  ],
);

const body = WordCategory(
  id: 'body',
  gujarati: 'શરીર',
  english: 'Body',
  color: Color(0xFFF48FB1),
  coverWordId: 'hand',
  premium: true,
  words: [
    Word(id: 'eye', gujarati: 'આંખ', transliteration: 'aankh', english: 'Eye'),
    Word(id: 'ear', gujarati: 'કાન', transliteration: 'kaan', english: 'Ear'),
    Word(id: 'nose', gujarati: 'નાક', transliteration: 'naak', english: 'Nose'),
    Word(
        id: 'mouth',
        gujarati: 'મોઢું',
        transliteration: 'modhu',
        english: 'Mouth'),
    Word(
        id: 'teeth',
        gujarati: 'દાંત',
        transliteration: 'daant',
        english: 'Teeth'),
    Word(
        id: 'tongue',
        gujarati: 'જીભ',
        transliteration: 'jeebh',
        english: 'Tongue'),
    Word(
        id: 'hand', gujarati: 'હાથ', transliteration: 'haath', english: 'Hand'),
    Word(
        id: 'finger',
        gujarati: 'આંગળી',
        transliteration: 'aangli',
        english: 'Finger'),
    Word(id: 'foot', gujarati: 'પગ', transliteration: 'pag', english: 'Foot'),
    Word(id: 'hair', gujarati: 'વાળ', transliteration: 'vaal', english: 'Hair'),
    Word(
        id: 'head',
        gujarati: 'માથું',
        transliteration: 'maathu',
        english: 'Head'),
    Word(
        id: 'neck',
        gujarati: 'ગરદન',
        transliteration: 'gardan',
        english: 'Neck'),
    Word(
        id: 'shoulder',
        gujarati: 'ખભો',
        transliteration: 'khabho',
        english: 'Shoulder'),
    Word(
        id: 'tummy', gujarati: 'પેટ', transliteration: 'pet', english: 'Tummy'),
    Word(
        id: 'knee',
        gujarati: 'ઘૂંટણ',
        transliteration: 'ghuntan',
        english: 'Knee'),
  ],
);

const pets = WordCategory(
  id: 'pets',
  gujarati: 'પાળેલાં પ્રાણી',
  english: 'Pets',
  color: Color(0xFFFFAB91),
  coverWordId: 'puppy',
  premium: true,
  words: [
    Word(
        id: 'puppy',
        gujarati: 'ગલુડિયું',
        transliteration: 'galudiyu',
        english: 'Puppy'),
    Word(
        id: 'kitten',
        gujarati: 'બિલાડીનું બચ્ચું',
        transliteration: 'biladinu bachchu',
        english: 'Kitten'),
    Word(
        id: 'rabbit',
        gujarati: 'સસલું',
        transliteration: 'saslu',
        english: 'Rabbit'),
    Word(
        id: 'parrot',
        gujarati: 'પોપટ',
        transliteration: 'popat',
        english: 'Parrot'),
    Word(
        id: 'goldfish',
        gujarati: 'સોનેરી માછલી',
        transliteration: 'soneri maachhli',
        english: 'Goldfish'),
    Word(
        id: 'hamster',
        gujarati: 'હેમ્સ્ટર',
        transliteration: 'hemstar',
        english: 'Hamster'),
    Word(
        id: 'tortoise',
        gujarati: 'કાચબો',
        transliteration: 'kaachbo',
        english: 'Tortoise'),
    Word(
        id: 'guinea_pig',
        gujarati: 'ગિની પિગ',
        transliteration: 'gini pig',
        english: 'Guinea pig'),
    Word(
        id: 'mouse',
        gujarati: 'ઉંદર',
        transliteration: 'undar',
        english: 'Mouse'),
    Word(
        id: 'pigeon',
        gujarati: 'કબૂતર',
        transliteration: 'kabutar',
        english: 'Pigeon'),
    Word(
        id: 'duck', gujarati: 'બતક', transliteration: 'batak', english: 'Duck'),
    Word(
        id: 'hen', gujarati: 'મરઘી', transliteration: 'marghi', english: 'Hen'),
    Word(
        id: 'goat',
        gujarati: 'બકરી',
        transliteration: 'bakri',
        english: 'Goat'),
    Word(
        id: 'lamb',
        gujarati: 'ઘેટું',
        transliteration: 'ghetu',
        english: 'Lamb'),
    Word(
        id: 'pony',
        gujarati: 'ટટ્ટુ',
        transliteration: 'tattu',
        english: 'Pony'),
  ],
);

const vegetables = WordCategory(
  id: 'vegetables',
  gujarati: 'શાકભાજી',
  english: 'Vegetables',
  color: Color(0xFFAED581),
  coverWordId: 'carrot',
  premium: true,
  words: [
    Word(
        id: 'potato',
        gujarati: 'બટાકું',
        transliteration: 'bataku',
        english: 'Potato'),
    Word(
        id: 'onion',
        gujarati: 'ડુંગળી',
        transliteration: 'dungli',
        english: 'Onion'),
    Word(
        id: 'tomato',
        gujarati: 'ટામેટું',
        transliteration: 'taametu',
        english: 'Tomato'),
    Word(
        id: 'carrot',
        gujarati: 'ગાજર',
        transliteration: 'gaajar',
        english: 'Carrot'),
    Word(
        id: 'cabbage',
        gujarati: 'કોબીજ',
        transliteration: 'kobij',
        english: 'Cabbage'),
    Word(
        id: 'cauliflower',
        gujarati: 'ફુલાવર',
        transliteration: 'fulaavar',
        english: 'Cauliflower'),
    Word(
        id: 'peas',
        gujarati: 'વટાણા',
        transliteration: 'vataana',
        english: 'Peas'),
    Word(
        id: 'aubergine',
        gujarati: 'રીંગણ',
        transliteration: 'ringan',
        english: 'Aubergine'),
    Word(
        id: 'okra',
        gujarati: 'ભીંડો',
        transliteration: 'bhindo',
        english: 'Okra'),
    Word(
        id: 'cucumber',
        gujarati: 'કાકડી',
        transliteration: 'kaakdi',
        english: 'Cucumber'),
    Word(
        id: 'chilli',
        gujarati: 'મરચું',
        transliteration: 'marchu',
        english: 'Chilli'),
    Word(
        id: 'pumpkin',
        gujarati: 'કોળું',
        transliteration: 'kolu',
        english: 'Pumpkin'),
    Word(
        id: 'corn',
        gujarati: 'મકાઈ',
        transliteration: 'makaai',
        english: 'Corn'),
    Word(
        id: 'garlic',
        gujarati: 'લસણ',
        transliteration: 'lasan',
        english: 'Garlic'),
    Word(
        id: 'radish',
        gujarati: 'મૂળો',
        transliteration: 'mulo',
        english: 'Radish'),
  ],
);

const food = WordCategory(
  id: 'food',
  gujarati: 'ખાવાનું',
  english: 'Food',
  color: Color(0xFFFFCC80),
  coverWordId: 'ice_cream',
  premium: true,
  words: [
    Word(
        id: 'roti',
        gujarati: 'રોટલી',
        transliteration: 'rotli',
        english: 'Roti'),
    Word(
        id: 'rice', gujarati: 'ભાત', transliteration: 'bhaat', english: 'Rice'),
    Word(id: 'dal', gujarati: 'દાળ', transliteration: 'daal', english: 'Dal'),
    Word(
        id: 'khichdi',
        gujarati: 'ખીચડી',
        transliteration: 'khichdi',
        english: 'Khichdi'),
    Word(
        id: 'dhokla',
        gujarati: 'ઢોકળાં',
        transliteration: 'dhoklaan',
        english: 'Dhokla'),
    Word(
        id: 'puri', gujarati: 'પૂરી', transliteration: 'puri', english: 'Puri'),
    Word(
        id: 'milk', gujarati: 'દૂધ', transliteration: 'doodh', english: 'Milk'),
    Word(
        id: 'water',
        gujarati: 'પાણી',
        transliteration: 'paani',
        english: 'Water'),
    Word(
        id: 'yoghurt',
        gujarati: 'દહીં',
        transliteration: 'dahin',
        english: 'Yoghurt'),
    Word(
        id: 'butter',
        gujarati: 'માખણ',
        transliteration: 'maakhan',
        english: 'Butter'),
    Word(
        id: 'honey', gujarati: 'મધ', transliteration: 'madh', english: 'Honey'),
    Word(
        id: 'ladoo',
        gujarati: 'લાડુ',
        transliteration: 'laadu',
        english: 'Ladoo'),
    Word(
        id: 'jalebi',
        gujarati: 'જલેબી',
        transliteration: 'jalebi',
        english: 'Jalebi'),
    Word(
        id: 'ice_cream',
        gujarati: 'આઈસ્ક્રીમ',
        transliteration: 'aaiskrim',
        english: 'Ice cream'),
    Word(
        id: 'biscuit',
        gujarati: 'બિસ્કિટ',
        transliteration: 'biskit',
        english: 'Biscuit'),
  ],
);

const colours = WordCategory(
  id: 'colours',
  gujarati: 'રંગો',
  english: 'Colours',
  color: Color(0xFFE57373),
  coverWordId: 'red',
  premium: true,
  words: [
    Word(id: 'red', gujarati: 'લાલ', transliteration: 'laal', english: 'Red'),
    Word(
        id: 'blue',
        gujarati: 'વાદળી',
        transliteration: 'vaadli',
        english: 'Blue'),
    Word(
        id: 'green',
        gujarati: 'લીલો',
        transliteration: 'lilo',
        english: 'Green'),
    Word(
        id: 'yellow',
        gujarati: 'પીળો',
        transliteration: 'pilo',
        english: 'Yellow'),
    Word(
        id: 'orange_colour',
        gujarati: 'નારંગી',
        transliteration: 'naarangi',
        english: 'Orange'),
    Word(
        id: 'purple',
        gujarati: 'જાંબલી',
        transliteration: 'jaambli',
        english: 'Purple'),
    Word(
        id: 'pink',
        gujarati: 'ગુલાબી',
        transliteration: 'gulaabi',
        english: 'Pink'),
    Word(
        id: 'brown',
        gujarati: 'કથ્થઈ',
        transliteration: 'katthai',
        english: 'Brown'),
    Word(
        id: 'black',
        gujarati: 'કાળો',
        transliteration: 'kaalo',
        english: 'Black'),
    Word(
        id: 'white',
        gujarati: 'સફેદ',
        transliteration: 'safed',
        english: 'White'),
    Word(
        id: 'grey',
        gujarati: 'રાખોડી',
        transliteration: 'raakhodi',
        english: 'Grey'),
    Word(
        id: 'gold',
        gujarati: 'સોનેરી',
        transliteration: 'soneri',
        english: 'Gold'),
    Word(
        id: 'silver',
        gujarati: 'રૂપેરી',
        transliteration: 'ruperi',
        english: 'Silver'),
    Word(
        id: 'sky_blue',
        gujarati: 'આસમાની',
        transliteration: 'aasmaani',
        english: 'Sky blue'),
    Word(
        id: 'saffron',
        gujarati: 'કેસરી',
        transliteration: 'kesri',
        english: 'Saffron'),
  ],
);

const shapes = WordCategory(
  id: 'shapes',
  gujarati: 'આકારો',
  english: 'Shapes',
  color: Color(0xFF4DD0E1),
  coverWordId: 'star',
  premium: true,
  words: [
    Word(
        id: 'circle',
        gujarati: 'વર્તુળ',
        transliteration: 'vartul',
        english: 'Circle'),
    Word(
        id: 'square',
        gujarati: 'ચોરસ',
        transliteration: 'choras',
        english: 'Square'),
    Word(
        id: 'triangle',
        gujarati: 'ત્રિકોણ',
        transliteration: 'trikon',
        english: 'Triangle'),
    Word(
        id: 'rectangle',
        gujarati: 'લંબચોરસ',
        transliteration: 'lambchoras',
        english: 'Rectangle'),
    Word(
        id: 'oval',
        gujarati: 'અંડાકાર',
        transliteration: 'andaakaar',
        english: 'Oval'),
    Word(
        id: 'star',
        gujarati: 'તારો',
        transliteration: 'taaro',
        english: 'Star'),
    Word(
        id: 'heart', gujarati: 'દિલ', transliteration: 'dil', english: 'Heart'),
    Word(
        id: 'diamond',
        gujarati: 'હીરો',
        transliteration: 'hiro',
        english: 'Diamond'),
    Word(
        id: 'crescent',
        gujarati: 'અર્ધચંદ્ર',
        transliteration: 'ardhchandra',
        english: 'Crescent'),
    Word(
        id: 'pentagon',
        gujarati: 'પંચકોણ',
        transliteration: 'panchkon',
        english: 'Pentagon'),
    Word(
        id: 'hexagon',
        gujarati: 'ષટ્કોણ',
        transliteration: 'shatkon',
        english: 'Hexagon'),
    Word(
        id: 'octagon',
        gujarati: 'અષ્ટકોણ',
        transliteration: 'ashtkon',
        english: 'Octagon'),
    Word(
        id: 'arrow',
        gujarati: 'તીર',
        transliteration: 'teer',
        english: 'Arrow'),
    Word(id: 'cube', gujarati: 'ઘન', transliteration: 'ghan', english: 'Cube'),
    Word(
        id: 'cone',
        gujarati: 'શંકુ',
        transliteration: 'shanku',
        english: 'Cone'),
  ],
);

const transport = WordCategory(
  id: 'transport',
  gujarati: 'વાહનો',
  english: 'Transport',
  color: Color(0xFF90A4AE),
  coverWordId: 'bus',
  premium: true,
  words: [
    Word(id: 'car', gujarati: 'ગાડી', transliteration: 'gaadi', english: 'Car'),
    Word(id: 'bus', gujarati: 'બસ', transliteration: 'bas', english: 'Bus'),
    Word(
        id: 'train',
        gujarati: 'ટ્રેન',
        transliteration: 'tren',
        english: 'Train'),
    Word(
        id: 'aeroplane',
        gujarati: 'વિમાન',
        transliteration: 'vimaan',
        english: 'Aeroplane'),
    Word(
        id: 'bicycle',
        gujarati: 'સાઇકલ',
        transliteration: 'saaikal',
        english: 'Bicycle'),
    Word(
        id: 'scooter',
        gujarati: 'સ્કૂટર',
        transliteration: 'skutar',
        english: 'Scooter'),
    Word(
        id: 'rickshaw',
        gujarati: 'રિક્ષા',
        transliteration: 'riksha',
        english: 'Rickshaw'),
    Word(
        id: 'boat', gujarati: 'હોડી', transliteration: 'hodi', english: 'Boat'),
    Word(
        id: 'ship',
        gujarati: 'વહાણ',
        transliteration: 'vahaan',
        english: 'Ship'),
    Word(
        id: 'truck',
        gujarati: 'ટ્રક',
        transliteration: 'trak',
        english: 'Truck'),
    Word(
        id: 'tractor',
        gujarati: 'ટ્રેક્ટર',
        transliteration: 'trektar',
        english: 'Tractor'),
    Word(
        id: 'helicopter',
        gujarati: 'હેલિકોપ્ટર',
        transliteration: 'helikoptar',
        english: 'Helicopter'),
    Word(
        id: 'bullock_cart',
        gujarati: 'બળદગાડું',
        transliteration: 'baladgaadu',
        english: 'Bullock cart'),
    Word(
        id: 'fire_engine',
        gujarati: 'બંબો',
        transliteration: 'bambo',
        english: 'Fire engine'),
    Word(
        id: 'rocket',
        gujarati: 'રોકેટ',
        transliteration: 'roket',
        english: 'Rocket'),
  ],
);

const weather = WordCategory(
  id: 'weather',
  gujarati: 'હવામાન',
  english: 'Weather',
  color: Color(0xFF81D4FA),
  coverWordId: 'rainbow',
  premium: true,
  words: [
    Word(id: 'sun', gujarati: 'સૂરજ', transliteration: 'suraj', english: 'Sun'),
    Word(
        id: 'cloud',
        gujarati: 'વાદળ',
        transliteration: 'vaadal',
        english: 'Cloud'),
    Word(
        id: 'rain',
        gujarati: 'વરસાદ',
        transliteration: 'varsaad',
        english: 'Rain'),
    Word(
        id: 'wind', gujarati: 'પવન', transliteration: 'pavan', english: 'Wind'),
    Word(
        id: 'snow', gujarati: 'બરફ', transliteration: 'baraf', english: 'Snow'),
    Word(
        id: 'lightning',
        gujarati: 'વીજળી',
        transliteration: 'vijli',
        english: 'Lightning'),
    Word(
        id: 'rainbow',
        gujarati: 'મેઘધનુષ',
        transliteration: 'meghdhanush',
        english: 'Rainbow'),
    Word(
        id: 'fog',
        gujarati: 'ધુમ્મસ',
        transliteration: 'dhummas',
        english: 'Fog'),
    Word(
        id: 'hail', gujarati: 'કરા', transliteration: 'karaa', english: 'Hail'),
    Word(
        id: 'storm',
        gujarati: 'વાવાઝોડું',
        transliteration: 'vaavaajhodu',
        english: 'Storm'),
    Word(id: 'hot', gujarati: 'ગરમી', transliteration: 'garmi', english: 'Hot'),
    Word(
        id: 'cold',
        gujarati: 'ઠંડી',
        transliteration: 'thandi',
        english: 'Cold'),
    Word(
        id: 'umbrella',
        gujarati: 'છત્રી',
        transliteration: 'chhatri',
        english: 'Umbrella'),
    Word(
        id: 'puddle',
        gujarati: 'ખાબોચિયું',
        transliteration: 'khaabochiyu',
        english: 'Puddle'),
    Word(
        id: 'snowman',
        gujarati: 'બરફનો માણસ',
        transliteration: 'barafno maanas',
        english: 'Snowman'),
  ],
);

const home = WordCategory(
  id: 'home',
  gujarati: 'ઘરની વસ્તુઓ',
  english: 'Around the house',
  color: Color(0xFFBCAAA4),
  coverWordId: 'chair',
  premium: true,
  words: [
    Word(
        id: 'chair',
        gujarati: 'ખુરશી',
        transliteration: 'khurshi',
        english: 'Chair'),
    Word(
        id: 'table',
        gujarati: 'ટેબલ',
        transliteration: 'tebal',
        english: 'Table'),
    Word(
        id: 'door',
        gujarati: 'દરવાજો',
        transliteration: 'darvaajo',
        english: 'Door'),
    Word(
        id: 'window',
        gujarati: 'બારી',
        transliteration: 'baari',
        english: 'Window'),
    Word(
        id: 'clock',
        gujarati: 'ઘડિયાળ',
        transliteration: 'ghadiyaal',
        english: 'Clock'),
    Word(
        id: 'fan', gujarati: 'પંખો', transliteration: 'pankho', english: 'Fan'),
    Word(
        id: 'television',
        gujarati: 'ટીવી',
        transliteration: 'tivi',
        english: 'Television'),
    Word(
        id: 'telephone',
        gujarati: 'ફોન',
        transliteration: 'fon',
        english: 'Telephone'),
    Word(
        id: 'key', gujarati: 'ચાવી', transliteration: 'chaavi', english: 'Key'),
    Word(
        id: 'sofa', gujarati: 'સોફા', transliteration: 'sofa', english: 'Sofa'),
    Word(id: 'cup', gujarati: 'કપ', transliteration: 'kap', english: 'Cup'),
    Word(
        id: 'plate',
        gujarati: 'થાળી',
        transliteration: 'thaali',
        english: 'Plate'),
    Word(
        id: 'spoon',
        gujarati: 'ચમચી',
        transliteration: 'chamchi',
        english: 'Spoon'),
    Word(
        id: 'broom',
        gujarati: 'સાવરણી',
        transliteration: 'saavarni',
        english: 'Broom'),
    Word(
        id: 'lamp', gujarati: 'દીવો', transliteration: 'divo', english: 'Lamp'),
  ],
);

const bedroom = WordCategory(
  id: 'bedroom',
  gujarati: 'સૂવાનો ઓરડો',
  english: 'Bedroom',
  color: Color(0xFF9FA8DA),
  coverWordId: 'teddy',
  premium: true,
  words: [
    Word(
        id: 'bed', gujarati: 'પલંગ', transliteration: 'palang', english: 'Bed'),
    Word(
        id: 'pillow',
        gujarati: 'ઓશીકું',
        transliteration: 'oshiku',
        english: 'Pillow'),
    Word(
        id: 'blanket',
        gujarati: 'ધાબળો',
        transliteration: 'dhaablo',
        english: 'Blanket'),
    Word(
        id: 'mattress',
        gujarati: 'ગાદલું',
        transliteration: 'gaadlu',
        english: 'Mattress'),
    Word(
        id: 'cupboard',
        gujarati: 'કબાટ',
        transliteration: 'kabaat',
        english: 'Cupboard'),
    Word(
        id: 'cradle',
        gujarati: 'પારણું',
        transliteration: 'paaranu',
        english: 'Cradle'),
    Word(
        id: 'curtain',
        gujarati: 'પડદો',
        transliteration: 'paddo',
        english: 'Curtain'),
    Word(
        id: 'teddy',
        gujarati: 'ટેડી રીંછ',
        transliteration: 'tedi reenchh',
        english: 'Teddy bear'),
    Word(
        id: 'doll',
        gujarati: 'ઢીંગલી',
        transliteration: 'dhingli',
        english: 'Doll'),
    Word(id: 'ball', gujarati: 'દડો', transliteration: 'dado', english: 'Ball'),
    Word(
        id: 'book',
        gujarati: 'ચોપડી',
        transliteration: 'chopdi',
        english: 'Book'),
    Word(
        id: 'slippers',
        gujarati: 'ચંપલ',
        transliteration: 'champal',
        english: 'Slippers'),
    Word(
        id: 'pyjamas',
        gujarati: 'પાયજામો',
        transliteration: 'paayjaamo',
        english: 'Pyjamas'),
    Word(
        id: 'rug',
        gujarati: 'ગાલીચો',
        transliteration: 'gaalicho',
        english: 'Rug'),
    Word(
        id: 'toy_box',
        gujarati: 'રમકડાંની પેટી',
        transliteration: 'ramakdaanni peti',
        english: 'Toy box'),
  ],
);

const bathroom = WordCategory(
  id: 'bathroom',
  gujarati: 'નહાવાની ઓરડી',
  english: 'Bathroom',
  color: Color(0xFF80CBC4),
  coverWordId: 'toothbrush',
  premium: true,
  words: [
    Word(
        id: 'toothbrush',
        gujarati: 'ટૂથબ્રશ',
        transliteration: 'tuthbrash',
        english: 'Toothbrush'),
    Word(
        id: 'toothpaste',
        gujarati: 'ટૂથપેસ્ટ',
        transliteration: 'tuthpest',
        english: 'Toothpaste'),
    Word(
        id: 'soap',
        gujarati: 'સાબુ',
        transliteration: 'saabu',
        english: 'Soap'),
    Word(
        id: 'towel',
        gujarati: 'ટુવાલ',
        transliteration: 'tuvaal',
        english: 'Towel'),
    Word(
        id: 'bucket',
        gujarati: 'ડોલ',
        transliteration: 'dol',
        english: 'Bucket'),
    Word(
        id: 'mug', gujarati: 'ડબલું', transliteration: 'dablu', english: 'Mug'),
    Word(id: 'tap', gujarati: 'નળ', transliteration: 'nal', english: 'Tap'),
    Word(
        id: 'shower',
        gujarati: 'શાવર',
        transliteration: 'shaavar',
        english: 'Shower'),
    Word(
        id: 'bathtub',
        gujarati: 'બાથટબ',
        transliteration: 'baathtab',
        english: 'Bathtub'),
    Word(
        id: 'toilet',
        gujarati: 'સંડાસ',
        transliteration: 'sandaas',
        english: 'Toilet'),
    Word(
        id: 'comb',
        gujarati: 'કાંસકો',
        transliteration: 'kaansko',
        english: 'Comb'),
    Word(
        id: 'mirror',
        gujarati: 'અરીસો',
        transliteration: 'ariso',
        english: 'Mirror'),
    Word(
        id: 'shampoo',
        gujarati: 'શેમ્પૂ',
        transliteration: 'shempu',
        english: 'Shampoo'),
    Word(
        id: 'sponge',
        gujarati: 'સ્પોન્જ',
        transliteration: 'sponj',
        english: 'Sponge'),
    Word(
        id: 'bubbles',
        gujarati: 'પરપોટા',
        transliteration: 'parpota',
        english: 'Bubbles'),
  ],
);

/// Free categories come first; the rest unlock with the one-time purchase.
const categories = [
  animals,
  fruits,
  pets,
  vegetables,
  food,
  colours,
  shapes,
  transport,
  verbs,
  body,
  home,
  bedroom,
  bathroom,
  buildings,
  weather,
];
