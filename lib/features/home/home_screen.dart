import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../data/words.dart';
import '../../services/progress_store.dart';
import '../../services/settings_store.dart';
import '../parent/parent_gate.dart';
import '../parent/parent_screen.dart';
import '../puzzle/puzzle_layout.dart';
import '../puzzle/puzzle_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shown = context.watch<SettingsStore>().shownCategories;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) {
            final landscape = c.maxWidth > c.maxHeight;
            final double cardW, cardH;
            if (landscape) {
              cardW = min((c.maxWidth - 96) / 2, 440);
              cardH = min(c.maxHeight - 170, cardW * 1.05);
            } else {
              cardW = min(c.maxWidth - 48, 480);
              cardH = min((c.maxHeight - 200) / 2, cardW * 0.9);
            }
            final cards = [
              for (final category in shown)
                SizedBox(
                  width: cardW,
                  height: cardH,
                  child: _CategoryCard(category: category),
                ),
            ];
            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const _Title(),
                      const SizedBox(height: 16),
                      Expanded(
                        child: Flex(
                          direction:
                              landscape ? Axis.horizontal : Axis.vertical,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: cards,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    key: const Key('parent-button'),
                    tooltip: 'Parent area',
                    icon: Icon(
                      Icons.settings_rounded,
                      size: 28,
                      color: AppColors.ink.withValues(alpha: 0.35),
                    ),
                    onPressed: () => _openParentArea(context),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _openParentArea(BuildContext context) async {
    final navigator = Navigator.of(context);
    if (await showParentGate(context)) {
      navigator.push(MaterialPageRoute(builder: (_) => const ParentScreen()));
    }
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'ચાલો રમીએ!',
            style: TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
              height: 1.2,
            ),
          ),
        ),
        Text(
          'Little Learners · Gujarati Match',
          style: TextStyle(
            fontSize: 18,
            color: AppColors.ink.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category});

  final WordCategory category;

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressStore>();
    final fixed = context.watch<SettingsStore>().difficulty.pieces;
    final layout = fixed != null
        ? PuzzleLayout.forCount(fixed)
        : PuzzleLayout.forLevel(progress.levelOf(category));
    final done = progress.completedIn(category);
    final total = category.words.length;
    return Material(
      color: category.color,
      borderRadius: BorderRadius.circular(36),
      elevation: 4,
      shadowColor: category.color.withValues(alpha: 0.6),
      child: InkWell(
        key: Key('category-${category.id}'),
        borderRadius: BorderRadius.circular(36),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => PuzzleScreen(
              category: category,
              startIndex: progress.resumeIndex(category),
              layout: layout,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: LayoutBuilder(
            builder: (context, c) {
              final art = (c.maxHeight * 0.62).clamp(80.0, 200.0);
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: art,
                    height: art,
                    padding: EdgeInsets.all(art * 0.12),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(category.cover.imageAsset),
                  ),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '${category.gujarati}  ·  ${category.english}',
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        key: Key('pieces-${category.id}'),
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.fromLTRB(6, 2, 10, 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.extension_rounded,
                                size: 22, color: Colors.white),
                            const SizedBox(width: 2),
                            Text(
                              '${layout.count}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      for (var i = 0; i < total; i++)
                        Icon(
                          Icons.star_rounded,
                          size: 26,
                          color: i < done
                              ? const Color(0xFFFFEB3B)
                              : Colors.white.withValues(alpha: 0.55),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
