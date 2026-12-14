import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';

void main() {
  final all = [for (final c in categories) ...c.words];

  test('has 12 words across two categories with unique ids', () {
    expect(categories, hasLength(2));
    expect(all, hasLength(12));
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
