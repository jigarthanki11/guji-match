import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gujarati_match/app.dart';
import 'package:gujarati_match/data/words.dart';
import 'package:gujarati_match/features/puzzle/category_complete_screen.dart';
import 'package:gujarati_match/features/puzzle/puzzle_screen.dart';
import 'package:gujarati_match/services/audio_service.dart';
import 'package:gujarati_match/services/progress_store.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> settle(WidgetTester tester, [int ms = 1000]) async {
  for (var t = 0; t < ms; t += 100) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> dragPiece(WidgetTester tester, String piece, String slot) async {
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

Future<void> solve(WidgetTester tester) async {
  await dragPiece(tester, 'left', 'left');
  await dragPiece(tester, 'right', 'right');
  await settle(tester);
}

void main() {
  late SilentAudioService audio;
  late ProgressStore progress;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    audio = SilentAudioService();
    progress = ProgressStore(await SharedPreferences.getInstance());
  });

  void usePhone(WidgetTester tester, {Size size = const Size(390, 844)}) {
    tester.view.physicalSize = size * 3;
    tester.view.devicePixelRatio = 3;
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  }

  Widget puzzle(WordCategory category) => MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: progress),
          Provider<AudioService>.value(value: audio),
        ],
        child: MaterialApp(
          home: PuzzleScreen(category: category, random: Random(3)),
        ),
      );

  testWidgets('home shows both categories and opens a puzzle', (tester) async {
    usePhone(tester);
    await tester.pumpWidget(GujaratiMatchApp(progress: progress, audio: audio));
    await tester.pump();
    expect(find.text('પ્રાણીઓ  ·  Animals'), findsOneWidget);
    expect(find.text('ફળો  ·  Fruits'), findsOneWidget);

    await tester.tap(find.byKey(const Key('category-fruits')));
    await settle(tester);
    expect(find.byType(PuzzleScreen), findsOneWidget);
    expect(find.byKey(const Key('piece-left')), findsOneWidget);
    expect(find.byKey(const Key('piece-right')), findsOneWidget);
  });

  testWidgets('wrong slot plays a gentle sound and keeps the piece',
      (tester) async {
    usePhone(tester);
    await tester.pumpWidget(puzzle(animals));
    await dragPiece(tester, 'left', 'right');
    expect(audio.log, [Sfx.oops]);
    expect(find.byKey(const Key('piece-left')), findsOneWidget);
  });

  testWidgets('solving a puzzle celebrates, speaks and saves progress',
      (tester) async {
    usePhone(tester);
    await tester.pumpWidget(puzzle(animals));
    await solve(tester);

    expect(audio.log, [Sfx.pop, Sfx.success, 'dog']);
    expect(find.text('કૂતરો'), findsOneWidget);
    expect(progress.completedIn(animals), 1);

    await tester.tap(find.byKey(const Key('speak-button')));
    expect(audio.log.last, 'dog');

    await tester.tap(find.byKey(const Key('next-button')));
    await settle(tester);
    expect(find.byKey(const Key('piece-left')), findsOneWidget);
    await solve(tester);
    expect(find.text('બિલાડી'), findsOneWidget);
  });

  testWidgets('finishing all words shows the category celebration',
      (tester) async {
    usePhone(tester);
    await tester.pumpWidget(puzzle(fruits));
    for (var i = 0; i < fruits.words.length; i++) {
      await solve(tester);
      await tester.tap(find.byKey(const Key('next-button')));
      await settle(tester);
    }
    expect(find.byType(CategoryCompleteScreen), findsOneWidget);
    expect(find.text('શાબાશ!'), findsOneWidget);
    expect(progress.completedIn(fruits), fruits.words.length);
    await settle(tester, 2000);
  });

  for (final size in const [Size(360, 640), Size(1280, 800), Size(820, 1180)]) {
    testWidgets('lays out without overflow at $size', (tester) async {
      usePhone(tester, size: size);
      await tester.pumpWidget(
          GujaratiMatchApp(progress: progress, audio: audio));
      await tester.pump();
      await tester.tap(find.byKey(const Key('category-animals')));
      await settle(tester);
      await solve(tester);
      expect(tester.takeException(), isNull);
      await settle(tester, 2000);
    });
  }
}
