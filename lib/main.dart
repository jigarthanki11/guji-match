import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'services/audio_service.dart';
import 'services/progress_store.dart';
import 'services/purchases/app_store_backend.dart';
import 'services/purchases/preview_backend.dart';
import 'services/purchases/purchase_store.dart';
import 'services/purchases/store_backend.dart';
import 'services/settings_store.dart';

/// Apple and Google billing exist only in the iOS and Android apps; the web
/// preview and desktop builds use a stand-in that takes no payment.
StoreBackend _storeBackend() {
  final mobile = !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);
  return mobile ? AppStoreBackend() : PreviewBackend();
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  final audio = SettingsAwareAudio(DeviceAudioService(), settings);
  final purchases = PurchaseStore(prefs, _storeBackend());
  // The store can be slow to answer: don't hold up the first screen for it.
  unawaited(purchases.init());
  await audio.init();
  runApp(GujaratiMatchApp(
    progress: ProgressStore(prefs),
    settings: settings,
    purchases: purchases,
    audio: audio,
  ));
}
