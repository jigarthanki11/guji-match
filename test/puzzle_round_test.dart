import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/features/puzzle/puzzle_layout.dart';
import 'package:gujarati_match/features/puzzle/puzzle_round.dart';

void main() {
  final word = animals.words.first;

  test('layouts cover the whole picture with 2, 3 and 4 pieces', () {
    expect(PuzzleLayout.values.map((l) => l.count), [2, 3, 4]);
    for (final layout in PuzzleLayout.values) {
      final area = layout.pieces.fold(0.0, (a, r) => a + r.width * r.height);
      expect(area, closeTo(1, 1e-9), reason: layout.name);
    }
    expect(PuzzleLayout.forLevel(0), PuzzleLayout.halves);
    expect(PuzzleLayout.forLevel(9), PuzzleLayout.quarters);
    expect(PuzzleLayout.forCount(3), PuzzleLayout.strips);
  });

  test('starts with every piece in the tray', () {
    for (final layout in PuzzleLayout.values) {
      final round = PuzzleRound(word, layout: layout, random: Random(1));
      expect(
          round.trayPieces.toSet(), {for (var i = 0; i < layout.count; i++) i});
      expect(round.isComplete, isFalse);
    }
  });

  test('a piece dropped on the wrong slot is rejected', () {
    final round = PuzzleRound(word);
    expect(round.drop(0, 1), DropResult.wrongSlot);
    expect(round.isPlaced(0), isFalse);
    expect(round.trayPieces, hasLength(2));
  });

  test('placing every piece completes the round', () {
    final round = PuzzleRound(word, layout: PuzzleLayout.quarters);
    for (final i in [3, 0, 2]) {
      expect(round.drop(i, i), DropResult.placed);
      expect(round.isComplete, isFalse);
    }
    expect(round.drop(1, 1), DropResult.placed);
    expect(round.isComplete, isTrue);
    expect(round.trayPieces, isEmpty);
  });

  test('dropping onto a filled slot is ignored', () {
    final round = PuzzleRound(word)..drop(0, 0);
    expect(round.drop(1, 0), DropResult.ignored);
  });

  test('tray order is shuffled, and never in order for 3+ pieces', () {
    final firsts = {
      for (var seed = 0; seed < 20; seed++)
        PuzzleRound(word, random: Random(seed)).trayOrder.first,
    };
    expect(firsts, {0, 1});
    for (var seed = 0; seed < 50; seed++) {
      for (final layout in [PuzzleLayout.strips, PuzzleLayout.quarters]) {
        final order =
            PuzzleRound(word, layout: layout, random: Random(seed)).trayOrder;
        expect(order, isNot(List.generate(layout.count, (i) => i)));
      }
    }
  });
}
