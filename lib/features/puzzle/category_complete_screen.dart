import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../data/words.dart';
import '../../services/audio_service.dart';
import '../../services/settings_store.dart';
import 'widgets/confetti.dart';

class CategoryCompleteScreen extends StatefulWidget {
  const CategoryCompleteScreen({
    super.key,
    required this.category,
    this.nextPieces,
  });

  final WordCategory category;

  /// Set when the category just moved up a level.
  final int? nextPieces;

  @override
  State<CategoryCompleteScreen> createState() => _CategoryCompleteScreenState();
}

class _CategoryCompleteScreenState extends State<CategoryCompleteScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AudioService>().play(Sfx.success);
    });
  }

  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    final learning = context.watch<SettingsStore>().learning;
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      learning == LearnLanguage.gujarati
                          ? 'શાબાશ!'
                          : 'Well done!',
                      style: TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                        height: 1.2,
                      ),
                    ),
                    Text(
                      learning == LearnLanguage.gujarati
                          ? 'Well done! You finished ${category.english}.'
                          : 'શાબાશ! તમે ${category.gujarati} પૂરું કર્યું.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: AppColors.ink.withValues(alpha: 0.6),
                      ),
                    ),
                    if (widget.nextPieces != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Icon(Icons.extension_rounded,
                                color: category.color, size: 30),
                            const SizedBox(width: 8),
                            Text(
                              'Next time: ${widget.nextPieces}-piece puzzles!',
                              key: const Key('level-up'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 24),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        for (final word in category.words)
                          _WordBadge(word: word, color: category.color),
                      ],
                    ),
                    const SizedBox(height: 32),
                    FilledButton.icon(
                      key: const Key('done-button'),
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.go,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 36,
                          vertical: 18,
                        ),
                        textStyle: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          fontFamily: 'BalooBhai2',
                        ),
                      ),
                      icon: const Icon(Icons.home_rounded, size: 34),
                      label: const Text('Home'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: ConfettiBurst(count: 120)),
        ],
      ),
    );
  }
}

class _WordBadge extends StatelessWidget {
  const _WordBadge({required this.word, required this.color});

  final Word word;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<AudioService>().speak(word),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 96,
            height: 96,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 4),
            ),
            child: SvgPicture.asset(word.imageAsset),
          ),
          Text(
            word.inLanguage(context.watch<SettingsStore>().learning),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
