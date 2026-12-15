import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'speaker.dart';

Speaker createSpeaker() => DeviceSpeaker();

/// The phone or tablet's own text-to-speech.
class DeviceSpeaker implements Speaker {
  final FlutterTts _tts = FlutterTts();
  String? _language;
  bool _configured = false;

  Future<void> _configure() async {
    if (_configured) return;
    _configured = true;
    try {
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        // Speak even when the ringer switch is on silent.
        await _tts.setSharedInstance(true);
        await _tts.setIosAudioCategory(IosTextToSpeechAudioCategory.playback,
            [IosTextToSpeechAudioCategoryOptions.mixWithOthers]);
      }
      await _tts.setSpeechRate(0.4);
      await _tts.setPitch(1.1);
    } catch (e) {
      debugPrint('Speaker: setup failed: $e');
    }
  }

  @override
  Future<List<String>> languages() async {
    await _configure();
    final list = await _tts.getLanguages;
    return [
      if (list is List)
        for (final l in list) l.toString()
    ];
  }

  @override
  Future<void> speak(String text, String language) async {
    await _configure();
    if (_language != language) {
      await _tts.setLanguage(language);
      _language = language;
    }
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Future<void> stop() => _tts.stop();
}
