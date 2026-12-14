import 'dart:math';

import 'package:flutter/material.dart';

/// Asks a sum that a grown-up can answer but a toddler can't.
/// Returns true if answered correctly.
Future<bool> showParentGate(BuildContext context, {Random? random}) async {
  final r = random ?? Random();
  final a = 3 + r.nextInt(7), b = 3 + r.nextInt(7);
  final answer = a * b;
  final options = <int>{answer};
  while (options.length < 4) {
    final wrong = answer + (r.nextInt(13) - 6);
    if (wrong > 0) options.add(wrong);
  }
  final choices = options.toList()..shuffle(r);
  final picked = await showDialog<int>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('For grown-ups'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Answer to open the parent area.'),
          const SizedBox(height: 16),
          Text(
            '$a × $b = ?',
            key: const Key('gate-question'),
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              for (final c in choices)
                SizedBox(
                  width: 88,
                  height: 56,
                  child: OutlinedButton(
                    key: Key('gate-$c'),
                    onPressed: () => Navigator.pop(context, c),
                    child: Text('$c', style: const TextStyle(fontSize: 22)),
                  ),
                ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
      ],
    ),
  );
  return picked == answer;
}
