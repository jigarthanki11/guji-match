import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'services/audio_service.dart';
import 'services/progress_store.dart';
import 'services/settings_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  final audio = SettingsAwareAudio(DeviceAudioService(), settings);
  await audio.init();
  runApp(GujaratiMatchApp(
    progress: ProgressStore(prefs),
    settings: settings,
    audio: audio,
  ));
}
