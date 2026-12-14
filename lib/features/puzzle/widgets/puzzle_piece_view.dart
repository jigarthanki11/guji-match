import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// One piece of a word's picture, drawn on a tinted card.
///
/// [size] is the size of the *whole* picture; [piece] is the piece's
/// rectangle in the unit square, so the widget is piece.size * size.
class PuzzlePieceView extends StatelessWidget {
  const PuzzlePieceView({
    super.key,
    required this.imageAsset,
    required this.piece,
    required this.size,
    required this.color,
    this.elevated = false,
    this.joined = false,
  });

  final String imageAsset;
  final Rect piece;
  final double size;
  final Color color;
  final bool elevated;

  /// When true, inner edges are square so placed pieces read as one picture.
  final bool joined;

  static const _eps = 0.001;

  /// Rounded outer corners of the whole picture; [joined] squares the rest.
  static BorderRadius radiusFor(Rect piece, double size,
      {bool joined = false}) {
    final outer = Radius.circular(size * 0.12);
    final inner = joined ? Radius.zero : Radius.circular(size * 0.04);
    final left = piece.left < _eps, top = piece.top < _eps;
    final right = piece.right > 1 - _eps, bottom = piece.bottom > 1 - _eps;
    return BorderRadius.only(
      topLeft: left && top ? outer : inner,
      topRight: right && top ? outer : inner,
      bottomLeft: left && bottom ? outer : inner,
      bottomRight: right && bottom ? outer : inner,
    );
  }

  @override
  Widget build(BuildContext context) {
    final radius = radiusFor(piece, size, joined: joined);
    return Container(
      width: piece.width * size,
      height: piece.height * size,
      decoration: BoxDecoration(
        color: Color.lerp(color, Colors.white, 0.75),
        borderRadius: radius,
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: -piece.left * size,
              top: -piece.top * size,
              width: size,
              height: size,
              child: Padding(
                padding: EdgeInsets.all(size * 0.08),
                child: SvgPicture.asset(imageAsset),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
