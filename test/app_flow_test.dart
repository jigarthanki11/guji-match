import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/app.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/features/parent/parent_screen.dart';
import 'package:gujarati_match/features/puzzle/category_complete_screen.dart';
import 'package:gujarati_match/features/puzzle/puzzle_layout.dart';
import 'package:gujarati_match/features/puzzle/puzzle_screen.dart';
import 'package:gujarati_match/services/audio_service.dart';
import 'package:gujarati_match/features/paywall/paywall_screen.dart';
import 'package:gujarati_match/services/progress_store.dart';
import 'package:gujarati_match/services/purchases/purchase_store.dart';
import 'package:gujarati_match/services/purchases/store_backend.dart';
import 'package:gujarati_match/services/settings_store.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_store.dart';

Future<void> settle(WidgetTester tester, [int ms = 1000]) async {
  for (var t = 0; t < ms; t += 100) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> dragPiece(WidgetTester tester, int piece, int slot) async {
  final from = tester.getCenter(find.byKey(Key('piece-$piece')));
  final to = tester.getCenter(find.byKey(Key('slot-$slot')));
  final g = await tester.startGesture(from);
  await g.moveBy(const Offset(0, -20));
  await tester.pump();
  await g.moveTo(to);
  await tester.pump();
  await g.up();
  await settle(tester, 400);
}

/// Answers the grown-up check that is open on screen.
Future<void> answerGate(WidgetTester tester, {bool correctly = true}) async {
  final q =
      (tester.widget(find.byKey(const Key('gate-question'))) as Text).data!;
  final m = RegExp(r'(\d+) × (\d+)').firstMatch(q)!;
  final answer = int.parse(m[1]!) * int.parse(m[2]!);
  final button = correctly
      ? find.byKey(Key('gate-$answer'))
      : find.byWidgetPredicate((w) =>
          w.key is ValueKey<String> &&
          RegExp(r'^gate-\d+$').hasMatch((w.key as ValueKey<String>).value) &&
          (w.key as ValueKey<String>).value != 'gate-$answer');
  await tester.tap(button.first);
  await settle(tester);
}

/// Drags every piece still in the tray onto its slot.
Future<void> solve(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    if (find.byKey(Key('piece-$i')).evaluate().isNotEmpty) {
      await dragPiece(tester, i, i);
    }
  }
  await settle(tester);
}

void main() {
  late SilentAudioService audio;
  late ProgressStore progress;
  late SettingsStore settings;
  late FakeStoreBackend backend;
  late PurchaseStore purchases;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    audio = SilentAudioService();
    progress = ProgressStore(prefs);
    settings = SettingsStore(prefs);
    backend = FakeStoreBackend();
    purchases = PurchaseStore(prefs, backend);
    await purchases.init();
  });

  void useScreen(WidgetTester tester, {Size size = const Size(390, 844)}) {
    tester.view.physicalSize = size * 3;
    tester.view.devicePixelRatio = 3;
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  }

  Widget app() => GujaratiMatchApp(
        progress: progress,
        settings: settings,
        purchases: purchases,
        audio: audio,
      );

  Widget puzzle(WordCategory category,
          {PuzzleLayout layout = PuzzleLayout.halves}) =>
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: progress),
          ChangeNotifierProvider.value(value: settings),
          Provider<AudioService>.value(value: audio),
        ],
        child: MaterialApp(
          home: PuzzleScreen(
              category: category, layout: layout, random: Random(3)),
        ),
      );

  testWidgets('home shows both categories and opens a puzzle', (tester) async {
    useScreen(tester);
    await tester.pumpWidget(app());
    await tester.pump();
    for (final c in categories) {
      expect(find.text(c.gujarati), findsOneWidget);
      expect(find.text(c.english), findsOneWidget);
    }

    await tester.tap(find.byKey(const Key('category-fruits')));
    await settle(tester);
    expect(find.byType(PuzzleScreen), findsOneWidget);
    expect(find.byKey(const Key('piece-0')), findsOneWidget);
    expect(find.byKey(const Key('piece-1')), findsOneWidget);
  });

  testWidgets('wrong slot plays a gentle sound and keeps the piece',
      (tester) async {
    useScreen(tester);
    await tester.pumpWidget(puzzle(animals));
    await dragPiece(tester, 0, 1);
    expect(audio.log, [Sfx.oops]);
    expect(find.byKey(const Key('piece-0')), findsOneWidget);
  });

  testWidgets('solving a puzzle celebrates, speaks and saves progress',
      (tester) async {
    useScreen(tester);
    await tester.pumpWidget(puzzle(animals));
    await solve(tester);

    expect(audio.log, [Sfx.pop, Sfx.success, 'dog']);
    expect(find.text('કૂતરો'), findsOneWidget);
    expect(progress.completedIn(animals), 1);

    await tester.tap(find.byKey(const Key('speak-button')));
    expect(audio.log.last, 'dog');

    await tester.tap(find.byKey(const Key('next-button')));
    await settle(tester);
    expect(find.byKey(const Key('piece-0')), findsOneWidget);
    await solve(tester);
    expect(find.text('બિલાડી'), findsOneWidget);
  });

  for (final layout in PuzzleLayout.values) {
    testWidgets('a ${layout.count}-piece puzzle can be solved', (tester) async {
      useScreen(tester);
      await tester.pumpWidget(puzzle(fruits, layout: layout));
      for (var i = 0; i < layout.count; i++) {
        expect(find.byKey(Key('piece-$i')), findsOneWidget);
      }
      await solve(tester);
      expect(find.text('કેરી'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('finishing a category levels it up in auto mode', (tester) async {
    useScreen(tester);
    await tester.pumpWidget(app());
    await tester.pump();
    expect(
      find.descendant(
          of: find.byKey(const Key('pieces-fruits')), matching: find.text('2')),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('category-fruits')));
    await settle(tester);
    for (var i = 0; i < fruits.words.length; i++) {
      await solve(tester);
      await tester.tap(find.byKey(const Key('next-button')));
      await settle(tester);
    }
    expect(find.byType(CategoryCompleteScreen), findsOneWidget);
    expect(find.text('શાબાશ!'), findsOneWidget);
    expect(find.text('Next time: 3-piece puzzles!'), findsOneWidget);
    expect(progress.levelOf(fruits), 1);
    expect(progress.learnedIn(fruits), fruits.words.length);

    await tester.ensureVisible(find.byKey(const Key('done-button')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('done-button')));
    await settle(tester, 2000);
    expect(
      find.descendant(
          of: find.byKey(const Key('pieces-fruits')), matching: find.text('3')),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const Key('category-fruits')));
    await settle(tester);
    expect(find.byKey(const Key('piece-2')), findsOneWidget);
  });

  testWidgets('a fixed difficulty overrides the auto level', (tester) async {
    useScreen(tester);
    settings.difficulty = Difficulty.four;
    await tester.pumpWidget(app());
    await tester.pump();
    await tester.tap(find.byKey(const Key('category-animals')));
    await settle(tester);
    expect(find.byKey(const Key('piece-3')), findsOneWidget);
  });

  testWidgets('parent area is behind the grown-up check', (tester) async {
    useScreen(tester);
    await tester.pumpWidget(app());
    await tester.pump();

    Future<void> openGate() async {
      await tester.tap(find.byKey(const Key('parent-button')));
      await settle(tester, 500);
    }

    // A wrong answer keeps the parent area closed.
    await openGate();
    await answerGate(tester, correctly: false);
    expect(find.byType(ParentScreen), findsNothing);

    // The right answer opens it.
    await openGate();
    await answerGate(tester);
    expect(find.byType(ParentScreen), findsOneWidget);
    expect(find.textContaining('Words learned'), findsNothing);

    await tester.tap(find.byKey(const Key('sfx-switch')));
    await tester.pump();
    expect(settings.sfxOn, isFalse);

    await tester.tap(find.text('3 pieces'));
    await tester.pump();
    expect(settings.difficulty, Difficulty.three);

    await tester.tap(find.byKey(const Key('show-animals')));
    await tester.pump();
    expect(settings.isShown(animals), isFalse);

    await tester.pageBack();
    await settle(tester);
    expect(find.byKey(const Key('category-animals')), findsNothing);
    expect(find.byKey(const Key('category-fruits')), findsOneWidget);
  });

  testWidgets('parent area can reset progress', (tester) async {
    useScreen(tester);
    await progress.markCompleted(animals.words.first);
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: progress),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: purchases),
      ],
      child: const MaterialApp(home: ParentScreen()),
    ));
    await tester.pump();
    await tester.scrollUntilVisible(
        find.byKey(const Key('reset-progress')), 300);
    await tester.tap(find.byKey(const Key('reset-progress')));
    await settle(tester, 500);
    await tester.tap(find.byKey(const Key('confirm-reset')));
    await settle(tester, 500);
    expect(progress.learnedIn(animals), 0);
  });

  testWidgets('a paid category asks a grown-up, then unlocks after buying',
      (tester) async {
    useScreen(tester);
    await tester.pumpWidget(app());
    await tester.pump();
    expect(find.byKey(const Key('locked-verbs')), findsOneWidget);
    expect(find.byKey(const Key('locked-animals')), findsNothing);

    // A wrong answer at the grown-up check goes nowhere.
    await tester.tap(find.byKey(const Key('category-verbs')));
    await settle(tester, 500);
    await answerGate(tester, correctly: false);
    expect(find.byType(PaywallScreen), findsNothing);
    expect(backend.buys, 0);

    await tester.tap(find.byKey(const Key('category-verbs')));
    await settle(tester, 500);
    await answerGate(tester);
    expect(find.byType(PaywallScreen), findsOneWidget);
    expect(find.text('Unlock for £2.99'), findsOneWidget);
    expect(find.text('45 new pictures to learn in Gujarati'), findsOneWidget);

    await tester.tap(find.byKey(const Key('buy-button')));
    await settle(tester);
    expect(backend.buys, 1);
    expect(find.byKey(const Key('paywall-unlocked')), findsOneWidget);

    await tester.tap(find.text("Let's play"));
    await settle(tester);
    expect(find.byType(PuzzleScreen), findsOneWidget,
        reason: 'goes straight to the category');
    expect(find.byKey(const Key('piece-0')), findsOneWidget);

    await tester.tap(find.byKey(const Key('home-button')));
    await settle(tester);
    expect(find.byKey(const Key('locked-verbs')), findsNothing);
    expect(find.byKey(const Key('stars-verbs')), findsOneWidget);
  });

  testWidgets('a cancelled purchase keeps the category locked', (tester) async {
    useScreen(tester);
    backend.buyResult = StoreEventKind.canceled;
    await tester.pumpWidget(app());
    await tester.pump();
    await tester.tap(find.byKey(const Key('category-body')));
    await settle(tester, 500);
    await answerGate(tester);
    await tester.tap(find.byKey(const Key('buy-button')));
    await settle(tester);
    expect(purchases.unlocked, isFalse);
    await tester.pageBack();
    await settle(tester);
    expect(find.byType(PuzzleScreen), findsNothing);
    expect(find.byKey(const Key('locked-body')), findsOneWidget);
  });

  testWidgets('restore purchases from the parent area', (tester) async {
    useScreen(tester);
    backend.ownsUnlock = true;
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: progress),
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: purchases),
      ],
      child: const MaterialApp(home: ParentScreen()),
    ));
    await tester.pump();
    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await settle(tester, 500);
    await tester.tap(find.byKey(const Key('parent-restore')));
    await settle(tester);
    expect(purchases.unlocked, isTrue);
    expect(find.byKey(const Key('parent-unlocked')), findsOneWidget);
  });

  for (final size in const [Size(360, 640), Size(1280, 800), Size(820, 1180)]) {
    for (final layout in PuzzleLayout.values) {
      testWidgets('lays out without overflow at $size, ${layout.count} pieces',
          (tester) async {
        useScreen(tester, size: size);
        settings.difficulty = Difficulty.values[layout.count - 1];
        await tester.pumpWidget(app());
        await tester.pump();
        await tester.tap(find.byKey(const Key('category-animals')));
        await settle(tester);
        await solve(tester);
        expect(tester.takeException(), isNull);
        await settle(tester, 2000);
      });
    }
  }
}
