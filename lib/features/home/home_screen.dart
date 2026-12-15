import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../data/words.dart';
import '../../services/progress_store.dart';
import '../../services/purchases/purchase_store.dart';
import '../../services/settings_store.dart';
import '../parent/parent_gate.dart';
import '../parent/parent_screen.dart';
import '../paywall/paywall_screen.dart';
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
            final columns = c.maxWidth >= 900 ? 3 : (c.maxWidth >= 300 ? 2 : 1);
            final ratio = c.maxWidth > c.maxHeight ? 1.05 : 0.86;
            return Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    const SliverPadding(
                      padding: EdgeInsets.fromLTRB(24, 24, 24, 16),
                      sliver: SliverToBoxAdapter(child: _Title()),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      sliver: SliverGrid.count(
                        crossAxisCount: columns,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: ratio,
                        children: [
                          for (final category in shown)
                            _CategoryCard(category: category),
                        ],
                      ),
                    ),
                  ],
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
              fontSize: 52,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
              height: 1.2,
            ),
          ),
        ),
        Text(
          'Little Learners · Gujarati Match',
          textAlign: TextAlign.center,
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

  Future<void> _open(BuildContext context) async {
    if (context.read<PurchaseStore>().isLocked(category)) {
      final unlocked = await openPaywall(context);
      if (!unlocked || !context.mounted) return;
    }
    final progress = context.read<ProgressStore>();
    final fixed = context.read<SettingsStore>().difficulty.pieces;
    final layout = fixed != null
        ? PuzzleLayout.forCount(fixed)
        : PuzzleLayout.forLevel(progress.levelOf(category));
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PuzzleScreen(
          category: category,
          startIndex: progress.resumeIndex(category),
          layout: layout,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressStore>();
    final settings = context.watch<SettingsStore>();
    final fixed = settings.difficulty.pieces;
    final learning = settings.learning;
    final locked = context.watch<PurchaseStore>().isLocked(category);
    final pieces =
        fixed ?? PuzzleLayout.forLevel(progress.levelOf(category)).count;
    final done = progress.completedIn(category);
    final total = category.words.length;
    const chipText = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w800,
      color: Colors.white,
    );

    Widget chip(IconData icon, String text, Key key) => Container(
          key: key,
          padding: const EdgeInsets.fromLTRB(6, 2, 10, 2),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: Colors.white),
              const SizedBox(width: 3),
              Text(text, style: chipText),
            ],
          ),
        );

    return Material(
      color: category.color,
      borderRadius: BorderRadius.circular(32),
      elevation: 4,
      shadowColor: category.color.withValues(alpha: 0.6),
      child: InkWell(
        key: Key('category-${category.id}'),
        borderRadius: BorderRadius.circular(32),
        onTap: () => _open(context),
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: LayoutBuilder(
                  builder: (context, c) {
                    final art = (c.maxHeight * 0.56).clamp(56.0, 200.0);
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
                          child: Opacity(
                            opacity: locked ? 0.55 : 1,
                            child: SvgPicture.asset(category.cover.imageAsset),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Column(
                              children: [
                                Text(
                                  category.titleFor(learning),
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    height: 1.3,
                                  ),
                                ),
                                Text(
                                  category.subtitleFor(learning),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    height: 1.1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: locked
                                ? [
                                    chip(Icons.lock_rounded, 'Unlock',
                                        Key('locked-${category.id}')),
                                  ]
                                : [
                                    chip(Icons.extension_rounded, '$pieces',
                                        Key('pieces-${category.id}')),
                                    const SizedBox(width: 6),
                                    chip(Icons.star_rounded, '$done/$total',
                                        Key('stars-${category.id}')),
                                  ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            if (locked)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child:
                      Icon(Icons.lock_rounded, color: category.color, size: 22),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
