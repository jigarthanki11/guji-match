import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../data/words.dart';
import '../../services/audio_service.dart';
import '../../services/progress_store.dart';
import 'category_complete_screen.dart';
import '../../services/settings_store.dart';
import 'puzzle_layout.dart';
import 'puzzle_round.dart';
import 'widgets/confetti.dart';
import 'widgets/puzzle_piece_view.dart';

class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({
    super.key,
    required this.category,
    this.order,
    this.layout = PuzzleLayout.halves,
    this.random,
  });

  final WordCategory category;

  /// The words to play, in order. By default, the words not yet done in this
  /// run through the category, shuffled, so each visit feels fresh.
  final List<Word>? order;
  final PuzzleLayout layout;
  final Random? random;

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen>
    with SingleTickerProviderStateMixin {
  late final List<Word> _order;
  int _index = 0;
  late PuzzleRound _round =
      PuzzleRound(_word, layout: widget.layout, random: widget.random);
  late final AnimationController _tick = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );
  Timer? _speakTimer;

  Word get _word => _order[_index];
  AudioService get _audio => context.read<AudioService>();

  @override
  void initState() {
    super.initState();
    _order = widget.order ??
        context.read<ProgressStore>().playOrder(widget.category, widget.random);
  }

  @override
  void dispose() {
    _speakTimer?.cancel();
    _tick.dispose();
    super.dispose();
  }

  void _onDrop(int piece, int slot) {
    final result = _round.drop(piece, slot);
    switch (result) {
      case DropResult.placed:
        HapticFeedback.lightImpact();
        setState(() {});
        if (_round.isComplete) {
          _onComplete();
        } else {
          _audio.play(Sfx.pop);
        }
      case DropResult.wrongSlot:
        _audio.play(Sfx.oops);
      case DropResult.ignored:
        break;
    }
  }

  void _onComplete() {
    _tick.forward(from: 0);
    context.read<ProgressStore>().markCompleted(_word);
    _audio.play(Sfx.success);
    final word = _word;
    _speakTimer?.cancel();
    _speakTimer = Timer(const Duration(milliseconds: 900), () {
      if (mounted && _word == word) _audio.speak(word);
    });
  }

  void _next() {
    _speakTimer?.cancel();
    if (_index + 1 < _order.length) {
      setState(() {
        _index++;
        _round =
            PuzzleRound(_word, layout: widget.layout, random: widget.random);
        _tick.reset();
      });
    } else {
      final progress = context.read<ProgressStore>();
      final auto = context.read<SettingsStore>().difficulty == Difficulty.auto;
      final before = progress.levelOf(widget.category);
      progress.finishCategory(widget.category, levelUp: auto);
      final after = progress.levelOf(widget.category);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => CategoryCompleteScreen(
            category: widget.category,
            nextPieces:
                after > before ? PuzzleLayout.forLevel(after).count : null,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) {
            const topBar = 76.0;
            final landscape = c.maxWidth > c.maxHeight * 1.15;
            final double s = (landscape
                    ? min(c.maxHeight - topBar - 32, (c.maxWidth - 96) / 2)
                    : min(c.maxWidth - 48, (c.maxHeight - topBar - 56) / 2))
                .clamp(140.0, 460.0);

            final board = _Board(
              size: s,
              round: _round,
              color: widget.category.color,
              tick: _tick,
              onDrop: _onDrop,
              onTap: () => _audio.speak(_word),
            );
            final bottom = SizedBox(
              width: s,
              height: s,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, a) => FadeTransition(
                  opacity: a,
                  child: ScaleTransition(scale: a, child: child),
                ),
                child: _round.isComplete
                    ? _WordPanel(
                        key: ValueKey('panel-${_word.id}'),
                        word: _word,
                        size: s,
                        onNext: _next,
                        onSpeak: () => _audio.speak(_word),
                      )
                    : _Tray(
                        key: ValueKey('tray-${_word.id}'),
                        size: s,
                        round: _round,
                        color: widget.category.color,
                      ),
              ),
            );

            return Stack(
              children: [
                Column(
                  children: [
                    SizedBox(
                      height: topBar,
                      child: _TopBar(
                        category: widget.category,
                        current: _word,
                        onSpeak: () => _audio.speak(_word),
                      ),
                    ),
                    Expanded(
                      child: Flex(
                        direction: landscape ? Axis.horizontal : Axis.vertical,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [board, bottom],
                      ),
                    ),
                  ],
                ),
                if (_round.isComplete)
                  Positioned.fill(
                    child: ConfettiBurst(key: ValueKey('confetti-${_word.id}')),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.category,
    required this.current,
    required this.onSpeak,
  });

  final WordCategory category;
  final Word current;
  final VoidCallback onSpeak;

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressStore>();
    // Dots fill from the left as words are done; the large one is this word.
    final done = progress.completedIn(category);
    final here = progress.isCompleted(current) ? done - 1 : done;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          RoundIconButton(
            key: const Key('home-button'),
            icon: Icons.home_rounded,
            color: category.color,
            tooltip: 'Home',
            onPressed: () => Navigator.of(context).pop(),
          ),
          Expanded(
            // Long categories get smaller dots rather than overflowing.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < category.words.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == here ? 22 : 14,
                      height: i == here ? 22 : 14,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i < done ? category.color : Colors.white,
                        border: Border.all(color: category.color, width: 3),
                      ),
                    ),
                ],
              ),
            ),
          ),
          RoundIconButton(
            key: const Key('speak-button'),
            icon: Icons.volume_up_rounded,
            color: category.color,
            tooltip: 'Say the word',
            onPressed: onSpeak,
          ),
        ],
      ),
    );
  }
}

class _Board extends StatelessWidget {
  const _Board({
    required this.size,
    required this.round,
    required this.color,
    required this.tick,
    required this.onDrop,
    required this.onTap,
  });

  final double size;
  final PuzzleRound round;
  final Color color;
  final Animation<double> tick;
  final void Function(int piece, int slot) onDrop;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: round.isComplete ? onTap : null,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(size * 0.12),
                ),
              ),
            ),
            // Faint outline of the picture so the child knows what to build.
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.all(size * 0.08),
                child: Opacity(
                  opacity: 0.14,
                  child: SvgPicture.asset(
                    round.word.imageAsset,
                    colorFilter: const ColorFilter.mode(
                        Colors.blueGrey, BlendMode.srcIn),
                  ),
                ),
              ),
            ),
            for (var i = 0; i < round.layout.count; i++)
              Positioned.fromRect(
                rect: _scale(round.layout.pieces[i], size),
                child: _slot(i),
              ),
            Positioned(
              top: -size * 0.05,
              right: -size * 0.05,
              child: ScaleTransition(
                scale: CurvedAnimation(parent: tick, curve: Curves.elasticOut),
                child: SvgPicture.asset(
                  'assets/images/tick.svg',
                  width: size * 0.26,
                  height: size * 0.26,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Rect _scale(Rect r, double s) =>
      Rect.fromLTWH(r.left * s, r.top * s, r.width * s, r.height * s);

  Widget _slot(int i) {
    final piece = round.layout.pieces[i];
    return DragTarget<int>(
      key: Key('slot-$i'),
      onWillAcceptWithDetails: (_) => !round.isPlaced(i),
      onAcceptWithDetails: (d) => onDrop(d.data, i),
      builder: (context, candidates, _) {
        if (round.isPlaced(i)) {
          return PuzzlePieceView(
            imageAsset: round.word.imageAsset,
            piece: piece,
            size: size,
            color: color,
            joined: true,
          );
        }
        final hovering = candidates.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            color:
                hovering ? color.withValues(alpha: 0.25) : Colors.transparent,
            borderRadius: PuzzlePieceView.radiusFor(piece, size, joined: true),
            border: Border.all(
              color: hovering ? color : color.withValues(alpha: 0.45),
              width: hovering ? 5 : 2,
            ),
          ),
        );
      },
    );
  }
}

class _Tray extends StatelessWidget {
  const _Tray({
    super.key,
    required this.size,
    required this.round,
    required this.color,
  });

  final double size;
  final PuzzleRound round;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final trayScale = size * 0.85;
    final word = round.word;
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        runAlignment: WrapAlignment.center,
        spacing: size * 0.05,
        runSpacing: size * 0.05,
        children: [
          for (final i in round.trayPieces)
            Draggable<int>(
              key: Key('piece-$i'),
              data: i,
              dragAnchorStrategy: pointerDragAnchorStrategy,
              feedback: Transform.translate(
                offset: Offset(
                  -round.layout.pieces[i].width * size / 2,
                  -round.layout.pieces[i].height * size / 2,
                ),
                child: PuzzlePieceView(
                  imageAsset: word.imageAsset,
                  piece: round.layout.pieces[i],
                  size: size,
                  color: color,
                  elevated: true,
                ),
              ),
              childWhenDragging: Opacity(
                opacity: 0.25,
                child: PuzzlePieceView(
                  imageAsset: word.imageAsset,
                  piece: round.layout.pieces[i],
                  size: trayScale,
                  color: color,
                ),
              ),
              child: _Bobbing(
                phase: (i % 3) / 3,
                child: PuzzlePieceView(
                  imageAsset: word.imageAsset,
                  piece: round.layout.pieces[i],
                  size: trayScale,
                  color: color,
                  elevated: true,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Gently floats its child up and down to invite a toddler to grab it.
class _Bobbing extends StatefulWidget {
  const _Bobbing({required this.child, this.phase = 0});

  final Widget child;
  final double phase;

  @override
  State<_Bobbing> createState() => _BobbingState();
}

class _BobbingState extends State<_Bobbing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
      _c.value = widget.phase;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, -6 * Curves.easeInOut.transform(_c.value)),
        child: child,
      ),
      child: widget.child,
    );
  }
}

class _WordPanel extends StatelessWidget {
  const _WordPanel({
    super.key,
    required this.word,
    required this.size,
    required this.onNext,
    required this.onSpeak,
  });

  final Word word;
  final double size;
  final VoidCallback onNext;
  final VoidCallback onSpeak;

  @override
  Widget build(BuildContext context) {
    final learning = context.watch<SettingsStore>().learning;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onSpeak,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              word.inLanguage(learning),
              key: const Key('word-text'),
              style: TextStyle(
                fontSize: size * 0.24,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
                height: 1.3,
              ),
            ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            word.hintFor(learning),
            key: const Key('word-hint'),
            style: TextStyle(
              fontSize: size * 0.075,
              color: AppColors.ink.withValues(alpha: 0.6),
            ),
          ),
        ),
        SizedBox(height: size * 0.08),
        SizedBox(
          width: size * 0.3,
          height: size * 0.3,
          child: ElevatedButton(
            key: const Key('next-button'),
            onPressed: onNext,
            style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              padding: EdgeInsets.zero,
              backgroundColor: AppColors.go,
              foregroundColor: Colors.white,
              elevation: 6,
            ),
            child: Icon(Icons.arrow_forward_rounded, size: size * 0.18),
          ),
        ),
      ],
    );
  }
}
