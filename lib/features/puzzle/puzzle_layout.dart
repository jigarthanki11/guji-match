import 'dart:ui';

/// How a picture is cut into pieces. Each piece is a rectangle in the unit
/// square (0..1 on both axes); its index is its id.
enum PuzzleLayout {
  halves([
    Rect.fromLTWH(0, 0, 0.5, 1),
    Rect.fromLTWH(0.5, 0, 0.5, 1),
  ]),
  strips([
    Rect.fromLTWH(0, 0, 1 / 3, 1),
    Rect.fromLTWH(1 / 3, 0, 1 / 3, 1),
    Rect.fromLTWH(2 / 3, 0, 1 / 3, 1),
  ]),
  quarters([
    Rect.fromLTWH(0, 0, 0.5, 0.5),
    Rect.fromLTWH(0.5, 0, 0.5, 0.5),
    Rect.fromLTWH(0, 0.5, 0.5, 0.5),
    Rect.fromLTWH(0.5, 0.5, 0.5, 0.5),
  ]);

  const PuzzleLayout(this.pieces);

  final List<Rect> pieces;

  int get count => pieces.length;

  /// Layout for a difficulty level: 0 → 2 pieces, 1 → 3, 2 → 4.
  static PuzzleLayout forLevel(int level) =>
      values[level.clamp(0, values.length - 1)];

  /// Layout with exactly [count] pieces.
  static PuzzleLayout forCount(int count) =>
      values.firstWhere((l) => l.count == count);
}
