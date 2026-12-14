import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';

void main() {
  final all = [for (final c in categories) ...c.words];

  test('has 2 free and 3 paid categories with unique ids', () {
    expect(categories.where((c) => !c.premium), [animals, fruits]);
    expect(categories.where((c) => c.premium), [verbs, buildings, body]);
    for (final c in categories.where((c) => c.premium)) {
      expect(c.words.length, greaterThanOrEqualTo(15), reason: c.id);
    }
    expect(all, hasLength(57));
    expect(all.map((w) => w.id).toSet(), hasLength(all.length));
  });

  test('every word has an illustration', () {
    for (final w in all) {
      expect(File(w.imageAsset).existsSync(), isTrue, reason: w.imageAsset);
    }
  });

  test('every word has Gujarati text', () {
    final gujarati = RegExp(r'^[઀-૿]+$');
    for (final w in all) {
      expect(gujarati.hasMatch(w.gujarati), isTrue, reason: w.id);
    }
  });

  test('cover words belong to their category', () {
    for (final c in categories) {
      expect(c.words, contains(c.cover));
    }
  });
}
