import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/words.dart';

/// Puzzle difficulty chosen in the parent area.
enum Difficulty {
  auto('Auto'),
  two('2 pieces'),
  three('3 pieces'),
  four('4 pieces');

  const Difficulty(this.label);
  final String label;

  /// Fixed piece count, or null for auto.
  int? get pieces => switch (this) {
        Difficulty.auto => null,
        Difficulty.two => 2,
        Difficulty.three => 3,
        Difficulty.four => 4,
      };
}

/// Parent-controlled settings, saved across launches.
class SettingsStore extends ChangeNotifier {
  SettingsStore(this._prefs)
      : _sfxOn = _prefs.getBool(_sfxKey) ?? true,
        _speechOn = _prefs.getBool(_speechKey) ?? true,
        _difficulty =
            Difficulty.values.asNameMap()[_prefs.getString(_difficultyKey)] ??
                Difficulty.auto,
        _hidden = (_prefs.getStringList(_hiddenKey) ?? const []).toSet(),
        _learning =
            LearnLanguage.values.asNameMap()[_prefs.getString(_learningKey)] ??
                LearnLanguage.gujarati;

  static const _sfxKey = 'settings_sfx';
  static const _speechKey = 'settings_speech';
  static const _difficultyKey = 'settings_difficulty';
  static const _hiddenKey = 'settings_hidden_categories';
  static const _learningKey = 'settings_learning';

  final SharedPreferences _prefs;
  bool _sfxOn, _speechOn;
  Difficulty _difficulty;
  final Set<String> _hidden;
  LearnLanguage _learning;

  /// The language being learned. English speakers learning Gujarati is the
  /// default.
  LearnLanguage get learning => _learning;

  set learning(LearnLanguage v) {
    _learning = v;
    notifyListeners();
    _prefs.setString(_learningKey, v.name);
  }

  bool get sfxOn => _sfxOn;
  bool get speechOn => _speechOn;
  Difficulty get difficulty => _difficulty;

  bool isShown(WordCategory c) => !_hidden.contains(c.id);

  List<WordCategory> get shownCategories => categories.where(isShown).toList();

  set sfxOn(bool v) {
    _sfxOn = v;
    notifyListeners();
    _prefs.setBool(_sfxKey, v);
  }

  set speechOn(bool v) {
    _speechOn = v;
    notifyListeners();
    _prefs.setBool(_speechKey, v);
  }

  set difficulty(Difficulty v) {
    _difficulty = v;
    notifyListeners();
    _prefs.setString(_difficultyKey, v.name);
  }

  /// Shows or hides [c]. The last shown category cannot be hidden.
  bool setShown(WordCategory c, bool shown) {
    if (!shown && shownCategories.length <= 1 && isShown(c)) return false;
    shown ? _hidden.remove(c.id) : _hidden.add(c.id);
    notifyListeners();
    _prefs.setStringList(_hiddenKey, _hidden.toList());
    return true;
  }
}
