import 'dart:math';

import '../../data/words.dart';

/// Which half of the picture a piece (or a slot) is.
enum Half { left, right }

/// Result of dropping a piece onto a slot.
enum DropResult { placed, wrongSlot, ignored }

/// Pure game state for assembling one word's two-piece picture.
class PuzzleRound {
  PuzzleRound(this.word, {Random? random})
      : trayOrder = List.unmodifiable([...Half.values]..shuffle(random));

  final Word word;

  /// Order the pieces appear in the tray.
  final List<Half> trayOrder;
  final Set<Half> _placed = {};

  bool isPlaced(Half half) => _placed.contains(half);

  List<Half> get trayPieces =>
      trayOrder.where((h) => !_placed.contains(h)).toList();

  bool get isComplete => _placed.length == Half.values.length;

  DropResult drop(Half piece, Half slot) {
    if (_placed.contains(piece) || _placed.contains(slot)) {
      return DropResult.ignored;
    }
    if (piece != slot) return DropResult.wrongSlot;
    _placed.add(piece);
    return DropResult.placed;
  }
}
