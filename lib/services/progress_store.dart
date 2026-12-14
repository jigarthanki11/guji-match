import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/words.dart';

/// Remembers which words the child has completed, across app launches.
class ProgressStore extends ChangeNotifier {
  ProgressStore(this._prefs)
      : _completed = (_prefs.getStringList(_key) ?? const []).toSet();

  static const _key = 'completed_words';
  final SharedPreferences _prefs;
  final Set<String> _completed;

  bool isCompleted(Word word) => _completed.contains(word.id);

  int completedIn(WordCategory category) =>
      category.words.where(isCompleted).length;

  /// First word in [category] not yet completed, or the first word if all are.
  int resumeIndex(WordCategory category) {
    final i = category.words.indexWhere((w) => !isCompleted(w));
    return i == -1 ? 0 : i;
  }

  Future<void> markCompleted(Word word) async {
    if (_completed.add(word.id)) {
      notifyListeners();
      await _prefs.setStringList(_key, _completed.toList());
    }
  }

  Future<void> reset() async {
    _completed.clear();
    notifyListeners();
    await _prefs.remove(_key);
  }
}
