import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/services/audio_service.dart';
import 'package:gujarati_match/services/settings_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('defaults, persistence and the last-category guard', () async {
    final prefs = await SharedPreferences.getInstance();
    final s = SettingsStore(prefs);
    expect(s.sfxOn, isTrue);
    expect(s.speechOn, isTrue);
    expect(s.difficulty, Difficulty.auto);
    expect(s.shownCategories, categories);

    s
      ..sfxOn = false
      ..difficulty = Difficulty.three;
    for (final c in categories.where((c) => c != fruits)) {
      expect(s.setShown(c, false), isTrue);
    }
    expect(s.setShown(fruits, false), isFalse, reason: 'last one stays on');

    final r = SettingsStore(prefs);
    expect(r.sfxOn, isFalse);
    expect(r.difficulty.pieces, 3);
    expect(r.shownCategories, [fruits]);
  });

  test('audio respects the sound switches', () async {
    final settings = SettingsStore(await SharedPreferences.getInstance());
    final inner = SilentAudioService();
    final audio = SettingsAwareAudio(inner, settings);
    await audio.play(Sfx.pop);
    await audio.speak(animals.words.first);
    settings
      ..sfxOn = false
      ..speechOn = false;
    await audio.play(Sfx.pop);
    await audio.speak(animals.words.first);
    expect(inner.log, [Sfx.pop, animals.words.first.id]);
  });

  test('learning Gujarati is the default; the choice is saved', () async {
    final prefs = await SharedPreferences.getInstance();
    final s = SettingsStore(prefs);
    expect(s.learning, LearnLanguage.gujarati);
    s.learning = LearnLanguage.english;
    expect(SettingsStore(prefs).learning, LearnLanguage.english);
  });

  test('words are said in the language being learned', () async {
    final settings = SettingsStore(await SharedPreferences.getInstance());
    final inner = SilentAudioService();
    final audio = SettingsAwareAudio(inner, settings);
    await audio.speak(animals.words.first);
    settings.learning = LearnLanguage.english;
    await audio.speak(animals.words.first);
    final id = animals.words.first.id;
    expect(inner.log, [id, 'en:$id']);
  });
}
