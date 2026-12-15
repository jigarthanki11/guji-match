import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../data/words.dart';
import '../../services/purchases/purchase_store.dart';
import '../../services/settings_store.dart';
import '../parent/parent_gate.dart';

/// Opens the paywall, behind the grown-up check (required by Apple and
/// Google for purchases in children's apps). Returns true if unlocked.
Future<bool> openPaywall(BuildContext context, {bool skipGate = false}) async {
  final navigator = Navigator.of(context);
  if (!skipGate && !await showParentGate(context)) return false;
  await navigator
      .push(MaterialPageRoute(builder: (_) => const PaywallScreen()));
  return context.mounted && context.read<PurchaseStore>().unlocked;
}

/// Explains the one-time unlock and lets a parent buy or restore it.
class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<PurchaseStore>();
    final paid = categories.where((c) => c.premium).toList();
    final pictures = paid.fold(0, (n, c) => n + c.words.length);
    final busy = store.state != PurchaseState.idle;

    Widget action;
    if (store.unlocked) {
      action = Column(
        children: [
          const Icon(Icons.check_circle_rounded, color: AppColors.go, size: 56),
          const SizedBox(height: 8),
          const Text(
            'All categories are unlocked. Thank you!',
            key: Key('paywall-unlocked'),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            style: FilledButton.styleFrom(backgroundColor: AppColors.go),
            child: const Text("Let's play"),
          ),
        ],
      );
    } else if (!store.loaded) {
      action = const CircularProgressIndicator();
    } else if (store.product == null) {
      action = const Text(
        "The store isn't available right now. Check your internet connection and try again later.",
        key: Key('paywall-unavailable'),
        textAlign: TextAlign.center,
      );
    } else {
      final preview = store.product!.isPreview;
      action = Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 60,
            child: FilledButton(
              key: const Key('buy-button'),
              onPressed: busy ? null : store.buy,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.go,
                textStyle: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'BalooBhai2',
                ),
              ),
              child: store.state == PurchaseState.buying
                  ? const SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 3),
                    )
                  : Text(preview
                      ? 'Unlock (preview)'
                      : 'Unlock for ${store.product!.price}'),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            preview
                ? 'Preview only: no payment is taken here. In the app, Apple or Google handles the payment.'
                : 'One-time purchase. No subscription and no account needed.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.ink.withValues(alpha: 0.7)),
          ),
          if (store.state == PurchaseState.pending)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                'Waiting for the purchase to be approved…',
                key: Key('paywall-pending'),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Unlock more categories'),
        backgroundColor: AppColors.background,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              Text(
                '$pictures new pictures to learn in '
                '${context.watch<SettingsStore>().learning == LearnLanguage.english ? 'English' : 'Gujarati'}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.w800, height: 1.2),
              ),
              const SizedBox(height: 4),
              Text(
                '${paid.length} more categories, yours to keep',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 16, color: AppColors.ink.withValues(alpha: 0.7)),
              ),
              const SizedBox(height: 16),
              action,
              if (store.message != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    store.message!,
                    key: const Key('paywall-message'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Color(0xFFC62828)),
                  ),
                ),
              if (!store.unlocked && store.product != null) ...[
                const SizedBox(height: 12),
                TextButton(
                  key: const Key('restore-button'),
                  onPressed: busy ? null : store.restore,
                  child: Text(
                    store.state == PurchaseState.restoring
                        ? 'Checking…'
                        : 'Restore purchases',
                  ),
                ),
              ],
              const SizedBox(height: 20),
              for (final c in paid) _CategoryRow(category: c),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.category});
  final WordCategory category;

  @override
  Widget build(BuildContext context) {
    final learning = context.watch<SettingsStore>().learning;
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              padding: const EdgeInsets.all(8),
              decoration:
                  BoxDecoration(color: category.color, shape: BoxShape.circle),
              child: SvgPicture.asset(category.cover.imageAsset),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${category.english} · ${category.gujarati}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    '${category.words.take(4).map((w) => w.inLanguage(learning)).join(', ')} …',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        TextStyle(color: AppColors.ink.withValues(alpha: 0.7)),
                  ),
                ],
              ),
            ),
            Text(
              '${category.words.length}',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: category.color),
            ),
          ],
        ),
      ),
    );
  }
}
