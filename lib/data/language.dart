import 'words.dart';

/// Which language the child is learning. The other one is shown as a hint.
enum LearnLanguage {
  gujarati('Learn Gujarati', 'For English speakers learning Gujarati'),
  english('Learn English', 'For Gujarati speakers learning English');

  const LearnLanguage(this.label, this.description);
  final String label;
  final String description;
}

extension WordText on Word {
  /// The word in the language being learned: shown large and spoken.
  String inLanguage(LearnLanguage l) =>
      l == LearnLanguage.gujarati ? gujarati : english;

  /// The smaller line under it, in the language the child already knows.
  String hintFor(LearnLanguage l) =>
      l == LearnLanguage.gujarati ? '$transliteration  ·  $english' : gujarati;

  /// Where a recording of [inLanguage] goes, if one is added.
  String recordingFor(LearnLanguage l) => l == LearnLanguage.gujarati
      ? 'assets/audio/words/$id.mp3'
      : 'assets/audio/words/en/$id.mp3';
}

extension CategoryText on WordCategory {
  String titleFor(LearnLanguage l) =>
      l == LearnLanguage.gujarati ? gujarati : english;
  String subtitleFor(LearnLanguage l) =>
      l == LearnLanguage.gujarati ? english : gujarati;
}
