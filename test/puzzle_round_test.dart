import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/features/puzzle/puzzle_round.dart';

void main() {
  final word = animals.words.first;

  test('starts with both pieces in the tray', () {
    final round = PuzzleRound(word, random: Random(1));
    expect(round.trayPieces.toSet(), Half.values.toSet());
    expect(round.isComplete, isFalse);
  });

  test('a piece dropped on the wrong slot is rejected', () {
    final round = PuzzleRound(word);
    expect(round.drop(Half.left, Half.right), DropResult.wrongSlot);
    expect(round.isPlaced(Half.left), isFalse);
    expect(round.trayPieces, hasLength(2));
  });

  test('placing both halves completes the round', () {
    final round = PuzzleRound(word);
    expect(round.drop(Half.right, Half.right), DropResult.placed);
    expect(round.trayPieces, [Half.left]);
    expect(round.isComplete, isFalse);
    expect(round.drop(Half.left, Half.left), DropResult.placed);
    expect(round.isComplete, isTrue);
    expect(round.trayPieces, isEmpty);
  });

  test('dropping onto a filled slot is ignored', () {
    final round = PuzzleRound(word)..drop(Half.left, Half.left);
    expect(round.drop(Half.right, Half.left), DropResult.ignored);
  });

  test('tray order is shuffled', () {
    final orders = {
      for (var seed = 0; seed < 20; seed++)
        PuzzleRound(word, random: Random(seed)).trayOrder.first,
    };
    expect(orders, Half.values.toSet());
  });
}
