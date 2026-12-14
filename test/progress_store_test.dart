import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/services/progress_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('tracks completion and resume position, and persists it', () async {
    final prefs = await SharedPreferences.getInstance();
    final store = ProgressStore(prefs);
    expect(store.completedIn(animals), 0);
    expect(store.resumeIndex(animals), 0);

    await store.markCompleted(animals.words[0]);
    await store.markCompleted(animals.words[1]);
    expect(store.completedIn(animals), 2);
    expect(store.learnedIn(animals), 2);
    expect(store.completedIn(fruits), 0);
    expect(store.resumeIndex(animals), 2);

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
      'completed_words': ['dog', 'cat'],
    });
    final store = ProgressStore(await SharedPreferences.getInstance());
    expect(store.completedIn(animals), 2);
    expect(store.learnedIn(animals), 2);
  });
}
