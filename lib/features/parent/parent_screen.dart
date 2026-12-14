import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../data/words.dart';
import '../../services/progress_store.dart';
import '../../services/purchases/purchase_store.dart';
import '../../services/settings_store.dart';
import '../paywall/paywall_screen.dart';

class ParentScreen extends StatelessWidget {
  const ParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsStore>();
    final purchases = context.watch<PurchaseStore>();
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
              const _Heading('Purchases'),
              _Card(children: [
                if (purchases.unlocked)
                  const ListTile(
                    key: Key('parent-unlocked'),
                    leading:
                        Icon(Icons.check_circle_rounded, color: AppColors.go),
                    title: Text('All categories unlocked'),
                  )
                else
                  ListTile(
                    key: const Key('parent-unlock'),
                    leading: const Icon(Icons.lock_open_rounded),
                    title: const Text('Unlock all categories'),
                    subtitle: Text(
                      purchases.product == null || purchases.product!.isPreview
                          ? 'One-time purchase'
                          : 'One-time purchase · ${purchases.product!.price}',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => openPaywall(context, skipGate: true),
                  ),
                if (!purchases.unlocked)
                  ListTile(
                    key: const Key('parent-restore'),
                    leading: const Icon(Icons.restore_rounded),
                    title: Text(
                      purchases.state == PurchaseState.restoring
                          ? 'Checking…'
                          : 'Restore purchases',
                    ),
                    subtitle: purchases.message == null
                        ? null
                        : Text(purchases.message!),
                    onTap: purchases.state == PurchaseState.idle
                        ? purchases.restore
                        : null,
                  ),
              ]),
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
