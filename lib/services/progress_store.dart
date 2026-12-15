import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/words.dart';

/// Remembers the child's progress across app launches.
///
/// - *learned*: words completed at least once, at any level.
/// - *pass*: words completed in the current run through a category; these
///   are the stars on the home screen and reset when the category levels up.
/// - *level*: per-category difficulty level, 0 (2 pieces) to [maxLevel].
class ProgressStore extends ChangeNotifier {
  ProgressStore(this._prefs) {
    final legacy = _prefs.getStringList(_legacyKey);
    _learned.addAll(_prefs.getStringList(_learnedKey) ?? legacy ?? const []);
    _pass.addAll(_prefs.getStringList(_passKey) ?? legacy ?? const []);
    for (final c in categories) {
      _levels[c.id] = (_prefs.getInt(_levelKey(c)) ?? 0).clamp(0, maxLevel);
    }
  }

  static const maxLevel = 2;
  static const _legacyKey = 'completed_words';
  static const _learnedKey = 'learned_words';
  static const _passKey = 'pass_words';
  static String _levelKey(WordCategory c) => 'level_${c.id}';

  final SharedPreferences _prefs;
  final Set<String> _learned = {};
  final Set<String> _pass = {};
  final Map<String, int> _levels = {};

  bool isCompleted(Word word) => _pass.contains(word.id);
  bool isLearned(Word word) => _learned.contains(word.id);

  int completedIn(WordCategory category) =>
      category.words.where(isCompleted).length;
  int learnedIn(WordCategory category) =>
      category.words.where(isLearned).length;

  int levelOf(WordCategory category) => _levels[category.id] ?? 0;

  /// The words to play in [category], in a fresh random order each time:
  /// the ones not yet done in this run through the category.
  List<Word> playOrder(WordCategory category, [Random? random]) {
    final left = category.words.where((w) => !isCompleted(w)).toList();
    return (left.isEmpty ? [...category.words] : left)..shuffle(random);
  }

  Future<void> markCompleted(Word word) async {
    final changed = _pass.add(word.id) | _learned.add(word.id);
    if (!changed) return;
    notifyListeners();
    await _save();
  }

  /// Called when every word in [category] is done: clears the stars for a new
  /// run and, if [levelUp], makes the category's puzzles one level harder.
  Future<void> finishCategory(WordCategory category,
      {required bool levelUp}) async {
    _pass.removeAll(category.words.map((w) => w.id));
    if (levelUp) {
      _levels[category.id] = (levelOf(category) + 1).clamp(0, maxLevel);
    }
    notifyListeners();
    await _save();
  }

  Future<void> reset() async {
    _learned.clear();
    _pass.clear();
    _levels.updateAll((_, __) => 0);
    notifyListeners();
    await _prefs.remove(_legacyKey);
    await _save();
  }

  Future<void> _save() async {
    await _prefs.setStringList(_learnedKey, _learned.toList());
    await _prefs.setStringList(_passKey, _pass.toList());
    for (final c in categories) {
      await _prefs.setInt(_levelKey(c), levelOf(c));
    }
  }
}
