import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rolidecks/about_links.dart';
import 'package:rolidecks/critter_clips.dart';
import 'package:rolidecks/mascot.dart';

void main() {
  testWidgets('a wait shows the critter after a second, not before', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CritterLoading()));
    expect(find.byType(Critter3D), findsNothing);
    await tester.pump(const Duration(milliseconds: 900));
    expect(find.byType(Critter3D), findsNothing);
    await tester.pump(const Duration(milliseconds: 200));
    expect(
      tester.widget<Critter3D>(find.byType(Critter3D)).mood,
      'loading',
    );
  });

  test('every state has its loop and its still', () {
    expect(critterClips.keys, containsAll(['idle', 'empty', 'loading']));
    for (final clip in critterClips.values) {
      expect(File(clip.asset).existsSync(), isTrue, reason: clip.asset);
      expect(File(clip.still).existsSync(), isTrue, reason: clip.still);
    }
  });

  testWidgets('an empty state fits the small phone, with its action', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 300) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CritterState(
            mood: 'empty',
            title: 'Not your home app yet',
            line: 'Android only sends shortcuts to the home app.',
            action: FilledButton(onPressed: () {}, child: const Text('Go')),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Go'), findsOneWidget);
  });

  testWidgets('the App Shelf link opens the shelf', (tester) async {
    final opened = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('rolidecks/launcher'),
      (call) async {
        if (call.method == 'openUrl') opened.add((call.arguments as Map)['url']);
        return null;
      },
    );
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AboutLinks())),
    );
    await tester.tap(find.text('More Stagfoo apps'));
    expect(opened, ['https://stagfoo.com/apps/']);
  });

  test('no 2D critter in the app', () {
    for (final f in Directory('lib').listSync().whereType<File>()) {
      expect(
        f.readAsStringSync(),
        isNot(matches(RegExp(r'SfCritter|SfStateView|critterSVG'))),
        reason: f.path,
      );
    }
  });
}
