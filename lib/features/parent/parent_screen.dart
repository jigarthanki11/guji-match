import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../data/words.dart';
import '../../services/progress_store.dart';
import '../../services/settings_store.dart';
import '../puzzle/puzzle_layout.dart';

class ParentScreen extends StatelessWidget {
  const ParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsStore>();
    final progress = context.watch<ProgressStore>();
    final learned = categories.fold(0, (n, c) => n + progress.learnedIn(c));
    final total = categories.fold(0, (n, c) => n + c.words.length);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parent area'),
        backgroundColor: AppColors.background,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            children: [
              const _Heading('Sound'),
              _Card(children: [
                SwitchListTile(
                  key: const Key('sfx-switch'),
                  title: const Text('Sound effects'),
                  subtitle: const Text('Pops and cheers during play'),
                  value: settings.sfxOn,
                  onChanged: (v) => settings.sfxOn = v,
                ),
                SwitchListTile(
                  key: const Key('speech-switch'),
                  title: const Text('Say the words'),
                  subtitle: const Text(
                      "Uses the device's Gujarati voice, if it has one"),
                  value: settings.speechOn,
                  onChanged: (v) => settings.speechOn = v,
                ),
              ]),
              const _Heading('Puzzle difficulty'),
              _Card(children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SegmentedButton<Difficulty>(
                        key: const Key('difficulty'),
                        showSelectedIcon: false,
                        segments: [
                          for (final d in Difficulty.values)
                            ButtonSegment(value: d, label: Text(d.label)),
                        ],
                        selected: {settings.difficulty},
                        onSelectionChanged: (s) =>
                            settings.difficulty = s.first,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        settings.difficulty == Difficulty.auto
                            ? 'Starts with 2 pieces. Finishing a category makes its puzzles harder, up to 4 pieces.'
                            : 'Every puzzle uses ${settings.difficulty.pieces} pieces.',
                        style: TextStyle(
                            color: AppColors.ink.withValues(alpha: 0.7)),
                      ),
                    ],
                  ),
                ),
              ]),
              const _Heading('Categories to show'),
              _Card(children: [
                for (final c in categories)
                  SwitchListTile(
                    key: Key('show-${c.id}'),
                    title: Text('${c.english} · ${c.gujarati}'),
                    value: settings.isShown(c),
                    onChanged: (v) {
                      if (!settings.setShown(c, v)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text('At least one category must stay on.')),
                        );
                      }
                    },
                  ),
              ]),
              _Heading('Words learned: $learned of $total'),
              for (final c in categories) _CategoryProgress(category: c),
              const SizedBox(height: 24),
              Center(
                child: OutlinedButton.icon(
                  key: const Key('reset-progress'),
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: const Text('Reset all progress'),
                  onPressed: () => _confirmReset(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final progress = context.read<ProgressStore>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset all progress?'),
        content:
            const Text('This clears learned words, stars and puzzle levels.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirm-reset'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok == true) await progress.reset();
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 24, 4, 8),
        child: Text(text,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      );
}

class _Card extends StatelessWidget {
  const _Card({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      );
}

class _CategoryProgress extends StatelessWidget {
  const _CategoryProgress({required this.category});
  final WordCategory category;

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressStore>();
    final pieces = PuzzleLayout.forLevel(progress.levelOf(category)).count;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _Card(children: [
        ListTile(
          title: Text(
            '${category.english} · ${category.gujarati}',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          subtitle: Text(
            '${progress.learnedIn(category)} of ${category.words.length} learned · auto level: $pieces pieces',
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final w in category.words)
                _WordChip(
                    word: w,
                    learned: progress.isLearned(w),
                    color: category.color),
            ],
          ),
        ),
      ]),
    );
  }
}

class _WordChip extends StatelessWidget {
  const _WordChip(
      {required this.word, required this.learned, required this.color});
  final Word word;
  final bool learned;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: learned ? 1 : 0.45,
      child: Container(
        padding: const EdgeInsets.fromLTRB(6, 4, 12, 4),
        decoration: BoxDecoration(
          color: learned ? color.withValues(alpha: 0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: learned ? color : Colors.black26),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
                width: 32,
                height: 32,
                child: SvgPicture.asset(word.imageAsset)),
            const SizedBox(width: 6),
            Text('${word.gujarati} · ${word.english}'),
            if (learned) ...[
              const SizedBox(width: 4),
              Icon(Icons.check_circle_rounded, size: 18, color: AppColors.go),
            ],
          ],
        ),
      ),
    );
  }
}
