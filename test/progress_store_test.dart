import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/services/progress_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('tracks completion and persists it', () async {
    final prefs = await SharedPreferences.getInstance();
    final store = ProgressStore(prefs);
    expect(store.completedIn(animals), 0);

    await store.markCompleted(animals.words[0]);
    await store.markCompleted(animals.words[1]);
    expect(store.completedIn(animals), 2);
    expect(store.learnedIn(animals), 2);
    expect(store.completedIn(fruits), 0);
    expect(store.playOrder(animals), unorderedEquals(animals.words.skip(2)),
        reason: 'only the words not yet done this run');

    final reloaded = ProgressStore(prefs);
    expect(reloaded.completedIn(animals), 2);
    expect(reloaded.learnedIn(animals), 2);
  });

  test('finishing a category clears its stars and levels it up', () async {
    final prefs = await SharedPreferences.getInstance();
    final store = ProgressStore(prefs);
    for (var level = 0; level < 4; level++) {
      for (final w in fruits.words) {
        await store.markCompleted(w);
      }
      await store.finishCategory(fruits, levelUp: true);
      expect(store.completedIn(fruits), 0);
      expect(store.learnedIn(fruits), fruits.words.length);
    }
    expect(store.levelOf(fruits), ProgressStore.maxLevel);
    expect(store.levelOf(animals), 0);
    expect(ProgressStore(prefs).levelOf(fruits), ProgressStore.maxLevel);

    await store.finishCategory(animals, levelUp: false);
    expect(store.levelOf(animals), 0);
  });

  test('reset clears everything', () async {
    final store = ProgressStore(await SharedPreferences.getInstance());
    await store.markCompleted(fruits.words.first);
    await store.finishCategory(fruits, levelUp: true);
    await store.reset();
    expect(store.learnedIn(fruits), 0);
    expect(store.levelOf(fruits), 0);
  });

  test('keeps progress saved by v1', () async {
    SharedPreferences.setMockInitialValues({
      'completed_words': ['lion', 'tiger'],
    });
    final store = ProgressStore(await SharedPreferences.getInstance());
    expect(store.completedIn(animals), 2);
    expect(store.learnedIn(animals), 2);
  });

  test('plays the words in a fresh random order each time', () async {
    final store = ProgressStore(await SharedPreferences.getInstance());
    final orders = {
      for (var seed = 0; seed < 20; seed++)
        store.playOrder(vegetables, Random(seed)).map((w) => w.id).join(',')
    };
    expect(orders.length, greaterThan(15), reason: 'orders vary');
    for (final o in orders) {
      expect(o.split(',').toSet(), vegetables.words.map((w) => w.id).toSet());
    }
    expect(orders.map((o) => o.split(',').first).toSet().length, greaterThan(5),
        reason: 'the first word varies');
  });
}
