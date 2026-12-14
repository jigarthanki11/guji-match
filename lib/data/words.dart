import 'package:flutter/painting.dart';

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

const animals = WordCategory(
  id: 'animals',
  gujarati: 'પ્રાણીઓ',
  english: 'Animals',
  color: Color(0xFF7CC6A4),
  coverWordId: 'lion',
  words: [
    Word(
        id: 'dog', gujarati: 'કૂતરો', transliteration: 'kutro', english: 'Dog'),
    Word(
        id: 'cat',
        gujarati: 'બિલાડી',
        transliteration: 'biladi',
        english: 'Cat'),
    Word(id: 'cow', gujarati: 'ગાય', transliteration: 'gaay', english: 'Cow'),
    Word(
        id: 'elephant',
        gujarati: 'હાથી',
        transliteration: 'haathi',
        english: 'Elephant'),
    Word(
        id: 'lion', gujarati: 'સિંહ', transliteration: 'sinh', english: 'Lion'),
    Word(
        id: 'fish',
        gujarati: 'માછલી',
        transliteration: 'maachhli',
        english: 'Fish'),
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

const categories = [animals, fruits, verbs, buildings, body];
