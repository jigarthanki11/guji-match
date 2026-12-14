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
  });

  final String id;
  final String gujarati;
  final String english;
  final Color color;
  final String coverWordId;
  final List<Word> words;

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

const categories = [animals, fruits];
