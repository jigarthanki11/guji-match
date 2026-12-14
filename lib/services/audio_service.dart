import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../data/words.dart';
import 'settings_store.dart';

enum Sfx { pop, oops, success }

/// Everything the game needs to make sound. Tests use [SilentAudioService].
abstract class AudioService {
  Future<void> init();
  Future<void> play(Sfx sfx);

  /// Says [word] in Gujarati: a bundled recording if one exists, otherwise
  /// device text-to-speech when a Gujarati voice is available.
  Future<void> speak(Word word);
  void dispose();
}

class SilentAudioService implements AudioService {
  final List<Object> log = [];

  @override
  Future<void> init() async {}
  @override
  Future<void> play(Sfx sfx) async => log.add(sfx);
  @override
  Future<void> speak(Word word) async => log.add(word.id);
  @override
  void dispose() {}
}

class DeviceAudioService implements AudioService {
  final AudioPlayer _sfxPlayer = AudioPlayer();
  final AudioPlayer _wordPlayer = AudioPlayer();
  final FlutterTts _tts = FlutterTts();
  Set<String> _assets = const {};
  bool _ttsReady = false;

  @override
  Future<void> init() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      _assets = manifest.listAssets().toSet();
    } catch (e) {
      debugPrint('AudioService: could not read asset manifest: $e');
    }
    try {
      final available = await _tts.isLanguageAvailable('gu-IN');
      if (available == true) {
        await _tts.setLanguage('gu-IN');
        await _tts.setSpeechRate(kIsWeb ? 0.8 : 0.4);
        await _tts.setPitch(1.1);
        _ttsReady = true;
      } else {
        debugPrint('AudioService: no Gujarati TTS voice on this device');
      }
    } catch (e) {
      debugPrint('AudioService: TTS unavailable: $e');
    }
  }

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
  Future<void> speak(Word word) async {
    try {
      if (_assets.contains(word.recordingAsset)) {
        await _wordPlayer.stop();
        await _wordPlayer.play(
          AssetSource(word.recordingAsset.replaceFirst('assets/', '')),
        );
      } else if (_ttsReady) {
        await _tts.stop();
        await _tts.speak(word.gujarati);
      }
    } catch (e) {
      debugPrint('AudioService: speak failed: $e');
    }
  }

  @override
  void dispose() {
    _sfxPlayer.dispose();
    _wordPlayer.dispose();
    _tts.stop();
  }
}

/// Passes sound through to [inner] only when the parent settings allow it.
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

  @override
  Future<void> speak(Word word) async {
    if (settings.speechOn) await inner.speak(word);
  }

  @override
  void dispose() => inner.dispose();
}
