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
    expect(store.completedIn(fruits), 0);
    expect(store.resumeIndex(animals), 2);

    final reloaded = ProgressStore(prefs);
    expect(reloaded.completedIn(animals), 2);
  });

  test('resumes from the start once a category is finished', () async {
    final store = ProgressStore(await SharedPreferences.getInstance());
    for (final w in fruits.words) {
      await store.markCompleted(w);
    }
    expect(store.resumeIndex(fruits), 0);
    await store.reset();
    expect(store.completedIn(fruits), 0);
  });
}
