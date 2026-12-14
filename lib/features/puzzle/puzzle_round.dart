import 'dart:math';

import '../../data/words.dart';
import 'puzzle_layout.dart';

/// Result of dropping a piece onto a slot.
enum DropResult { placed, wrongSlot, ignored }

/// Pure game state for assembling one word's picture. Pieces and slots are
/// identified by their index in [layout].
class PuzzleRound {
  PuzzleRound(this.word, {this.layout = PuzzleLayout.halves, Random? random})
      : trayOrder = List.unmodifiable(_shuffled(layout.count, random));

  final Word word;
  final PuzzleLayout layout;

  /// Order the pieces appear in the tray.
  final List<int> trayOrder;
  final Set<int> _placed = {};

  static List<int> _shuffled(int n, Random? random) {
    final ids = List.generate(n, (i) => i);
    final sorted = List.of(ids);
    ids.shuffle(random);
    // With 3+ pieces, never hand over the pieces already in order.
    while (n >= 3 && _same(ids, sorted)) {
      ids.shuffle(random);
    }
    return ids;
  }

  static bool _same(List<int> a, List<int> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  bool isPlaced(int piece) => _placed.contains(piece);

  List<int> get trayPieces =>
      trayOrder.where((p) => !_placed.contains(p)).toList();

  bool get isComplete => _placed.length == layout.count;

  DropResult drop(int piece, int slot) {
    if (_placed.contains(piece) || _placed.contains(slot)) {
      return DropResult.ignored;
    }
    if (piece != slot) return DropResult.wrongSlot;
    _placed.add(piece);
    return DropResult.placed;
  }
}
