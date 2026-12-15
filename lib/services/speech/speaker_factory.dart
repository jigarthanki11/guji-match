import 'speaker.dart';
import 'speaker_device.dart' if (dart.library.js_interop) 'speaker_web.dart'
    as impl;

/// The speaker for the platform the app runs on.
Speaker createSpeaker() => impl.createSpeaker();
