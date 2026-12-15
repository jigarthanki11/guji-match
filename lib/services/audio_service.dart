import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../data/words.dart';
import 'settings_store.dart';
import 'speech/speaker.dart';
import 'speech/speaker_factory.dart';
import 'speech/voice_plan.dart';

export 'speech/voice_plan.dart' show VoiceKind;

enum Sfx { pop, oops, success }

/// Everything the game needs to make sound. Tests use [SilentAudioService].
abstract class AudioService {
  Future<void> init();
  Future<void> play(Sfx sfx);

  /// Says [word] in the language being learned: a bundled recording if one
  /// exists, otherwise the device's text-to-speech.
  Future<void> speak(Word word,
      {LearnLanguage learning = LearnLanguage.gujarati});

  /// Which voice will say words in [learning], for the parent area.
  Future<VoiceKind> voiceFor(LearnLanguage learning);

  void dispose();
}

class SilentAudioService implements AudioService {
  final List<Object> log = [];
  VoiceKind voice = VoiceKind.native;

  @override
  Future<void> init() async {}
  @override
  Future<void> play(Sfx sfx) async => log.add(sfx);
  @override
  Future<void> speak(Word word,
          {LearnLanguage learning = LearnLanguage.gujarati}) async =>
      log.add(learning == LearnLanguage.gujarati ? word.id : 'en:${word.id}');
  @override
  Future<VoiceKind> voiceFor(LearnLanguage learning) async => voice;
  @override
  void dispose() {}
}

class DeviceAudioService implements AudioService {
  DeviceAudioService([Speaker? speaker])
      : _speaker = speaker ?? createSpeaker();

  final Speaker _speaker;
  late final AudioPlayer _sfxPlayer = AudioPlayer();
  late final AudioPlayer _wordPlayer = AudioPlayer();
  final Map<LearnLanguage, VoicePlan> _plans = {};
  Set<String> _assets = const {};

  @override
  Future<void> init() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      _assets = manifest.listAssets().toSet();
    } catch (e) {
      debugPrint('AudioService: could not read asset manifest: $e');
    }
  }

  /// Finds a voice the first time it is needed. A browser may only list its
  /// voices a moment after the page loads, so a miss is retried next time.
  Future<VoicePlan?> _plan(LearnLanguage learning) async {
    final known = _plans[learning];
    if (known != null) return known;
    try {
      final plan = planVoice(learning, await _speaker.languages());
      if (plan != null) _plans[learning] = plan;
      return plan;
    } catch (e) {
      debugPrint('AudioService: no voices: $e');
      return null;
    }
  }

  @override
  Future<VoiceKind> voiceFor(LearnLanguage learning) async =>
      (await _plan(learning))?.kind ?? VoiceKind.none;

  @override
  Future<void> play(Sfx sfx) async {
    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.play(AssetSource('audio/sfx/${sfx.name}.wav'));
    } catch (e) {
      debugPrint('AudioService: sfx failed: $e');
    }
  }

  @override
  Future<void> speak(Word word,
      {LearnLanguage learning = LearnLanguage.gujarati}) async {
    try {
      final recording = word.recordingFor(learning);
      if (_assets.contains(recording)) {
        await _wordPlayer.stop();
        await _wordPlayer
            .play(AssetSource(recording.replaceFirst('assets/', '')));
        return;
      }
      final plan = await _plan(learning);
      if (plan == null) return;
      await _speaker.speak(
          plan.textFor(word.gujarati, word.english, learning), plan.language);
    } catch (e) {
      debugPrint('AudioService: speak failed: $e');
    }
  }

  @override
  void dispose() {
    _sfxPlayer.dispose();
    _wordPlayer.dispose();
    _speaker.stop();
  }
}

/// Passes sound through to [inner] only when the parent settings allow it,
/// in the language the parent chose.
class SettingsAwareAudio implements AudioService {
  SettingsAwareAudio(this.inner, this.settings);

  final AudioService inner;
  final SettingsStore settings;

  @override
  Future<void> init() => inner.init();

  @override
  Future<void> play(Sfx sfx) async {
    if (settings.sfxOn) await inner.play(sfx);
  }

  /// Ignores [learning]: the parent's setting decides.
  @override
  Future<void> speak(Word word, {LearnLanguage? learning}) async {
    if (settings.speechOn) await inner.speak(word, learning: settings.learning);
  }

  @override
  Future<VoiceKind> voiceFor(LearnLanguage learning) =>
      inner.voiceFor(learning);

  @override
  void dispose() => inner.dispose();
}
