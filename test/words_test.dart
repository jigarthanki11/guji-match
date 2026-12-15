import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';

void main() {
  final all = [for (final c in categories) ...c.words];

  test('has 2 free and 13 paid categories with unique ids', () {
    expect(categories.where((c) => !c.premium), [animals, fruits]);
    expect(categories.where((c) => c.premium), hasLength(13));
    expect(categories.map((c) => c.id).toSet(), hasLength(15));
    for (final c in categories.where((c) => c.premium)) {
      expect(c.words.length, greaterThanOrEqualTo(15), reason: c.id);
    }
    expect(all, hasLength(207));
    expect(all.map((w) => w.id).toSet(), hasLength(all.length));
  });

  test('every word has an illustration', () {
    for (final w in all) {
      expect(File(w.imageAsset).existsSync(), isTrue, reason: w.imageAsset);
    }
  });

  test('every word has Gujarati text', () {
    final gujarati = RegExp(r'^[઀-૿]+( [઀-૿]+)*$');
    for (final w in all) {
      expect(gujarati.hasMatch(w.gujarati), isTrue, reason: w.id);
    }
  });

  test('every word and category has English text', () {
    for (final w in all) {
      expect(w.english.trim(), isNotEmpty, reason: w.id);
    }
    for (final c in categories) {
      expect(c.english.trim(), isNotEmpty, reason: c.id);
      expect(c.gujarati.trim(), isNotEmpty, reason: c.id);
    }
  });

  test('Animals and Pets do not overlap', () {
    final pet = pets.words.map((w) => w.id).toSet();
    final wild = animals.words.map((w) => w.id).toSet();
    expect(wild.intersection(pet), isEmpty);
    // Household animals belong in Pets only, under any name.
    expect(
        wild.intersection({'dog', 'cat', 'fish', 'rabbit', 'parrot'}), isEmpty);
    expect(
        animals.words
            .map((w) => w.gujarati)
            .toSet()
            .intersection(pets.words.map((w) => w.gujarati).toSet()),
        isEmpty);
  });

  test('cover words belong to their category', () {
    for (final c in categories) {
      expect(c.words, contains(c.cover));
    }
  });
}
