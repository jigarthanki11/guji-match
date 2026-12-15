import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/services/audio_service.dart';
import 'package:gujarati_match/services/speech/speaker.dart';
import 'package:gujarati_match/services/speech/voice_plan.dart';

class FakeSpeaker implements Speaker {
  FakeSpeaker(this.langs);
  List<String> langs;
  final said = <(String, String)>[];

  @override
  Future<List<String>> languages() async => langs;
  @override
  Future<void> speak(String text, String language) async =>
      said.add((text, language));
  @override
  Future<void> stop() async {}
}

void main() {
  group('planVoice', () {
    test('prefers a Gujarati voice', () {
      final plan =
          planVoice(LearnLanguage.gujarati, ['en-GB', 'hi-IN', 'gu-IN']);
      expect(plan!.language, 'gu-IN');
      expect(plan.kind, VoiceKind.native);
    });

    test('falls back to a Hindi voice, in any tag style', () {
      final plan = planVoice(LearnLanguage.gujarati, ['en_US', 'hi_IN']);
      expect(plan!.language, 'hi_IN');
      expect(plan.kind, VoiceKind.hindi);
    });

    test('finds nothing without Gujarati or Hindi', () {
      expect(planVoice(LearnLanguage.gujarati, ['en-GB', 'fr-FR']), isNull);
    });

    test('prefers British English when learning English', () {
      expect(planVoice(LearnLanguage.english, ['en-US', 'en-GB'])!.language,
          'en-GB');
      expect(planVoice(LearnLanguage.english, ['en-AU'])!.language, 'en-AU');
      expect(planVoice(LearnLanguage.english, ['gu-IN']), isNull);
    });
  });

  test('Gujarati letters map to the same Devanagari letters', () {
    expect(gujaratiToDevanagari('કૂતરો'), 'कूतरो');
    expect(gujaratiToDevanagari('હાથી'), 'हाथी');
    expect(gujaratiToDevanagari('ગિની પિગ'), 'गिनी पिग');
  });

  group('DeviceAudioService', () {
    const dog = Word(
        id: 'dog', gujarati: 'કૂતરો', transliteration: 'kutro', english: 'Dog');

    test('says Gujarati with a Gujarati voice', () async {
      final speaker = FakeSpeaker(['gu-IN', 'en-GB']);
      final audio = DeviceAudioService(speaker);
      await audio.speak(dog);
      await audio.speak(dog, learning: LearnLanguage.english);
      expect(speaker.said, [('કૂતરો', 'gu-IN'), ('Dog', 'en-GB')]);
    });

    test('uses a Hindi voice with Devanagari text when it must', () async {
      final speaker = FakeSpeaker(['hi-IN']);
      final audio = DeviceAudioService(speaker);
      expect(await audio.voiceFor(LearnLanguage.gujarati), VoiceKind.hindi);
      await audio.speak(dog);
      expect(speaker.said, [('कूतरो', 'hi-IN')]);
    });

    test('tries again when the voices arrive late, as in a browser', () async {
      final speaker = FakeSpeaker([]);
      final audio = DeviceAudioService(speaker);
      await audio.speak(dog);
      expect(speaker.said, isEmpty);
      expect(await audio.voiceFor(LearnLanguage.gujarati), VoiceKind.none);
      speaker.langs = ['gu-IN'];
      await audio.speak(dog);
      expect(speaker.said, [('કૂતરો', 'gu-IN')]);
    });
  });
}
