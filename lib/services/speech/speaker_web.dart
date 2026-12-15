import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'speaker.dart';

Speaker createSpeaker() => WebSpeaker();

/// The browser's speech synthesis. Browsers load their voice list a moment
/// after the page starts, so it is read when needed, not once at start.
class WebSpeaker implements Speaker {
  web.SpeechSynthesis get _synth => web.window.speechSynthesis;

  Future<List<web.SpeechSynthesisVoice>> _voices() async {
    final now = _synth.getVoices().toDart;
    if (now.isNotEmpty) return now;
    final loaded = Completer<void>();
    final onChange = ((web.Event _) {
      if (!loaded.isCompleted) loaded.complete();
    }).toJS;
    _synth.addEventListener('voiceschanged', onChange);
    await loaded.future.timeout(const Duration(seconds: 2), onTimeout: () {});
    _synth.removeEventListener('voiceschanged', onChange);
    return _synth.getVoices().toDart;
  }

  @override
  Future<List<String>> languages() async =>
      [for (final v in await _voices()) v.lang];

  @override
  Future<void> speak(String text, String language) async {
    final voices = (await _voices()).where((v) => v.lang == language).toList()
      // Prefer the browser's natural-sounding online voices.
      ..sort((a, b) => (a.localService ? 1 : 0) - (b.localService ? 1 : 0));
    final utterance = web.SpeechSynthesisUtterance(text)
      ..lang = language
      ..rate = 0.8
      ..pitch = 1.1;
    if (voices.isNotEmpty) utterance.voice = voices.first;
    _synth.cancel();
    _synth.speak(utterance);
  }

  @override
  Future<void> stop() async => _synth.cancel();
}
