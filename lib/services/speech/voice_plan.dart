import '../../data/language.dart';

/// What kind of voice will say the words.
enum VoiceKind {
  /// A voice for the language being learned.
  native,

  /// No Gujarati voice: a Hindi voice reads the word, rewritten in the
  /// Devanagari script, which sounds close.
  hindi,

  /// No usable voice on this device.
  none,
}

class VoicePlan {
  const VoicePlan(this.language, this.kind);

  /// The tag to pass to the speaker, exactly as the speaker gave it.
  final String language;
  final VoiceKind kind;

  /// The text to give the speaker for [gujarati] or [english].
  String textFor(String gujarati, String english, LearnLanguage learning) {
    if (learning == LearnLanguage.english) return english;
    return kind == VoiceKind.hindi ? gujaratiToDevanagari(gujarati) : gujarati;
  }
}

String _norm(String tag) => tag.toLowerCase().replaceAll('_', '-');

String? _find(Iterable<String> tags, String lang, List<String> preferred) {
  final list = tags.toList();
  for (final p in preferred) {
    for (final t in list) {
      if (_norm(t) == p) return t;
    }
  }
  for (final t in list) {
    final n = _norm(t);
    if (n == lang || n.startsWith('$lang-')) return t;
  }
  return null;
}

/// Picks the best voice among [languages] for [learning], or null.
VoicePlan? planVoice(LearnLanguage learning, Iterable<String> languages) {
  if (learning == LearnLanguage.english) {
    final en = _find(languages, 'en', ['en-gb', 'en-us', 'en-in']);
    return en == null ? null : VoicePlan(en, VoiceKind.native);
  }
  final gu = _find(languages, 'gu', ['gu-in']);
  if (gu != null) return VoicePlan(gu, VoiceKind.native);
  final hi = _find(languages, 'hi', ['hi-in']);
  if (hi != null) return VoicePlan(hi, VoiceKind.hindi);
  return null;
}

/// Rewrites Gujarati script as Devanagari. The two Unicode blocks are laid
/// out in the same order, 0x180 apart, so each letter maps across directly.
String gujaratiToDevanagari(String s) => String.fromCharCodes(
    s.runes.map((c) => c >= 0x0A80 && c <= 0x0AFF ? c - 0x180 : c));
