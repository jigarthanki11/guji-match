import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../puzzle_round.dart';

/// One half of a word's picture, drawn on a tinted card.
///
/// [size] is the size of the *whole* picture; the widget is size/2 wide.
class PuzzleHalf extends StatelessWidget {
  const PuzzleHalf({
    super.key,
    required this.imageAsset,
    required this.half,
    required this.size,
    required this.color,
    this.elevated = false,
    this.joined = false,
  });

  final String imageAsset;
  final Half half;
  final double size;
  final Color color;
  final bool elevated;

  /// When true the inner edge is square so two halves read as one picture.
  final bool joined;

  @override
  Widget build(BuildContext context) {
    final r = Radius.circular(size * 0.12);
    final inner = joined ? Radius.zero : Radius.circular(size * 0.04);
    final radius = half == Half.left
        ? BorderRadius.horizontal(left: r, right: inner)
        : BorderRadius.horizontal(left: inner, right: r);
    return Container(
      width: size / 2,
      height: size,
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
        child: OverflowBox(
          alignment:
              half == Half.left ? Alignment.centerLeft : Alignment.centerRight,
          minWidth: size,
          maxWidth: size,
          child: Padding(
            padding: EdgeInsets.all(size * 0.08),
            child: SvgPicture.asset(imageAsset, width: size, height: size),
          ),
        ),
      ),
    );
  }
}
