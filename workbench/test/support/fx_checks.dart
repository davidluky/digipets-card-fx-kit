// THE GENERIC CHECKS the kit runs on ANY effect (test/cards_test.dart runs
// them on every entry of lib/cards/registry.dart). An effect whose checks
// are red is not reviewed.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:card_fx_workbench/board/chess_square.dart';
import 'package:card_fx_workbench/cards/registry.dart';
import 'package:card_fx_workbench/fx/chess_fx_camera.dart';
import 'package:card_fx_workbench/fx/fx_contract.dart';
import 'package:card_fx_workbench/fx/fx_scenario_file.dart';
import 'package:card_fx_workbench/fx/fx_stage.dart';
import 'package:card_fx_workbench/fx/fx_sprites.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fx_render.dart';

/// The checks' board: 360 px, squares of 45 px.
const double _px = 360;
const double _s = _px / 8;

/// A king may be covered by the effect for at most this long: the length of
/// the white flash on a struck square (120 ms), 7 frames at 60 fps.
const int kingCoverFrames = 7;

/// "Covered": the effect is at least half opaque, on average, over the
/// centre half of the king's square (where the piece's body is).
const double kingCoverOpacity = .5;

const _full = ChessObserverIntensity.full;

/// The ms of frame [k] at 60 fps.
double frameMs(int k) => k * 1000 / 60;

/// The first frame at or after [ms].
int frameAt(double ms) => (ms * 60 / 1000 - 1e-6).ceil();

FxStage _stage(
  ChessFxEffect fx,
  FxScenario sc, {
  ChessObserverIntensity intensity = _full,
  FxView view = FxView.player,
  required double realMs,
  bool board = true,
  bool? camera,
}) => FxStage(
  key: UniqueKey(),
  effect: fx,
  scenario: sc,
  view: view,
  intensity: intensity,
  sampleMs: realMs,
  showBoard: board,
  useCamera: camera ?? board,
);

/// The Vorbis identification header: (channels, sample rate), or null.
(int, int)? oggFormat(Uint8List b) {
  if (b.length < 58 || String.fromCharCodes(b.sublist(0, 4)) != 'OggS') {
    return null;
  }
  final p = 27 + b[26];
  if (b[p] != 1 || String.fromCharCodes(b.sublist(p + 1, p + 7)) != 'vorbis') {
    return null;
  }
  final ch = b[p + 11];
  final rate = b[p + 12] | b[p + 13] << 8 | b[p + 14] << 16 | b[p + 15] << 24;
  return (ch, rate);
}

void genericChecks(FxCardEntry card) {
  final fx = card.effect;
  final scenarios = readScenarios(card.scenarioPath);
  final pubspec = File('pubspec.yaml').readAsStringSync();
  final dir = card.scenarioPath.substring(0, card.scenarioPath.lastIndexOf('/'));
  final exempt = File('$dir/checks.json');
  final kingsMayBeCovered = exempt.existsSync() &&
      (jsonDecode(exempt.readAsStringSync()) as Map)['kings_may_be_covered'] ==
          true;

  group('${fx.id}:', () {
    test('has positions to play on', () => expect(scenarios, isNotEmpty));

    test('the clock ends at the declared length', () {
      for (final sc in scenarios) {
        final len = fx.lengthMsFor(sc);
        expect(len, greaterThan(0), reason: sc.name);
        expect(fx.playMs(_full, sc), len);
        for (final c in fx.contactMs(sc)) {
          expect(c, inInclusiveRange(0, len), reason: '${sc.name}: contact $c');
        }
        for (final i in ChessObserverIntensity.values) {
          for (final c in fx.cues(sc, i)) {
            expect(c.ms, inInclusiveRange(0, len), reason: '${sc.name}: $c');
          }
        }
      }
    });

    for (final i in ChessObserverIntensity.values) {
      testWidgets('live at ${i.name}: done once, at its length', (t) async {
        fxScreen(t, _px);
        var done = 0;
        final cues = <String>[];
        await t.pumpWidget(fxFramed(FxStage(
          effect: fx,
          scenario: scenarios.first,
          intensity: i,
          onDone: () => done++,
          onCue: (n, _) => cues.add(n),
        )));
        final n = fx.playMs(i, scenarios.first);
        await t.pump(); // the clock's first tick (0 ms)
        await t.pump(Duration(milliseconds: n - 1));
        expect(done, 0, reason: 'not before ${n}ms');
        await t.pump(const Duration(milliseconds: 2));
        expect(done, 1, reason: 'done at ${n}ms');
        final st = t.state<FxStageState>(find.byType(FxStage));
        expect(st.effectMs(n.toDouble()), fx.lengthMsFor(scenarios.first));
        expect(cues.length, fx.cues(scenarios.first, i).length);
        if (i == ChessObserverIntensity.minimal) {
          expect(cues.length, lessThanOrEqualTo(1), reason: 'one sound');
        }
      });
    }

    test('every sound cue exists and is mono 22 050 Hz Ogg', () {
      expect(pubspec, contains('assets/sounds/'));
      for (final sc in scenarios) {
        for (final i in ChessObserverIntensity.values) {
          for (final c in fx.cues(sc, i)) {
            final f = File('assets/sounds/${c.name}.ogg');
            expect(f.existsSync(), isTrue, reason: '${f.path} is missing');
            expect(oggFormat(f.readAsBytesSync()), (1, 22050),
                reason: '${f.path}: (channels, rate)');
          }
        }
      }
    });

    test('every sprite exists and its folder is in pubspec.yaml', () {
      if (fx.sprites.isNotEmpty) {
        expect(pubspec, contains('${fx.spriteDir}/'));
      }
      for (final n in fx.sprites) {
        expect(File('${fx.spriteDir}/$n.png').existsSync(), isTrue,
            reason: '${fx.spriteDir}/$n.png is missing: run '
                '`dart run tool/check.dart` (it copies cards/<id>/art/ first) '
                'and list the file in cards/<id>/art/art.md');
      }
    });

    testWidgets('every intensity and view plays without throwing', (t) async {
      fxScreen(t, _px);
      for (final sc in scenarios) {
        for (final v in FxView.values) {
          for (final i in ChessObserverIntensity.values) {
            final n = fx.playMs(i, sc);
            for (var ms = 0.0; ms <= n; ms += 50) {
              await t.pumpWidget(fxFramed(
                _stage(fx, sc, intensity: i, view: v, realMs: ms),
              ));
            }
            await t.pumpWidget(fxFramed(
              _stage(fx, sc, intensity: i, view: v, realMs: n.toDouble()),
            ));
            expect(t.takeException(), isNull);
          }
        }
      }
    });

    for (final sc in scenarios) {
      testWidgets('[${sc.name}] every piece ends on its fen_after square',
          (t) async {
        for (final i in ChessObserverIntensity.values) {
          final seen = await endPose(t, fx, sc, i);
          expect(seen, sc.after, reason: 'the end pose at ${i.name}');
        }
      });

      testWidgets('[${sc.name}] no king covered for more than '
          '$kingCoverFrames frames', skip: kingsMayBeCovered, (t) async {
        final worst = await worstKingCover(t, fx, sc);
        // ignore: avoid_print
        print('MEASURE ${fx.id} [${sc.name}] king cover frames: $worst');
        worst.forEach((king, frames) {
          expect(frames, lessThanOrEqualTo(kingCoverFrames),
              reason: 'the king on $king is covered $frames frames');
        });
      });

      testWidgets('[${sc.name}] the camera keeps the actors on screen '
          '(warning only)', (t) async {
        final warnings = await cameraWarnings(t, fx, sc);
        for (final w in warnings.take(6)) {
          // ignore: avoid_print
          print('WARNING ${fx.id} [${sc.name}] camera: $w');
        }
        if (warnings.length > 6) {
          // ignore: avoid_print
          print('WARNING ${fx.id} [${sc.name}] camera: '
              '... ${warnings.length - 6} more');
        }
      });

      testWidgets('[${sc.name}] each contact frame shows a change',
          (t) async {
        final changes = await contactChanges(t, fx, sc);
        // ignore: avoid_print
        print('MEASURE ${fx.id} [${sc.name}] contact (ms, before, at): '
            '$changes');
        for (final (contact, before, at) in changes) {
          expect(at, greaterThan(0), reason: 'nothing changes at ${contact}ms');
          expect(at, greaterThanOrEqualTo(before),
              reason: 'the contact at ${contact}ms changes the screen less '
                  '($at) than the frame before it ($before): not a marked '
                  'instant');
        }
      });
    }
  });
}

/// For each king the effect does not hide: the longest run of frames (60 fps,
/// full intensity, the player's view) in which the effect's layers alone
/// cover it.
Future<Map<String, int>> worstKingCover(
  WidgetTester t,
  ChessFxEffect fx,
  FxScenario sc,
) async {
  final top = sc.cards != null ? _s : 0.0;
  fxScreen(t, _px, top > 0 ? _px * 10 / 8 : _px);
  await fxPrecache(t, fx);
  final hidden = fx.hides(sc);
  final kings = [sc.whiteKing, sc.blackKing]
      .whereType<String>()
      .where((k) => !hidden.contains(k))
      .toList();
  final wab = sc.whiteAtBottom(sc.view);
  final run = {for (final k in kings) k: 0};
  final worst = {for (final k in kings) k: 0};
  for (var k = 0; frameMs(k) <= fx.lengthMsFor(sc); k++) {
    final px = await fxPixels(
      t,
      _stage(fx, sc, view: sc.view, realMs: frameMs(k), board: false),
    );
    for (final king in kings) {
      final c = chessCardSquareCenter(king, _s, wab) + Offset(0, top);
      final covered = fxCoverage(px, _px.round(), _s, c) >= kingCoverOpacity;
      run[king] = covered ? run[king]! + 1 : 0;
      if (run[king]! > worst[king]!) worst[king] = run[king]!;
    }
  }
  return worst;
}

/// For each contact: (ms, the change into the frame before it, the change
/// into the contact frame), board and camera included.
Future<List<(int, double, double)>> contactChanges(
  WidgetTester t,
  ChessFxEffect fx,
  FxScenario sc,
) async {
  fxScreen(t, _px, sc.cards != null ? _px * 10 / 8 : _px);
  await fxPrecache(t, fx);
  final out = <(int, double, double)>[];
  for (final contact in fx.contactMs(sc)) {
    final k = frameAt(contact.toDouble());
    final f0 = await fxPixels(t, _stage(fx, sc, view: sc.view, realMs: frameMs(k - 2)));
    final f1 = await fxPixels(t, _stage(fx, sc, view: sc.view, realMs: frameMs(k - 1)));
    final f2 = await fxPixels(t, _stage(fx, sc, view: sc.view, realMs: frameMs(k)));
    out.add((contact, fxChange(f0, f1), fxChange(f1, f2)));
  }
  return out;
}

/// The pieces on screen at the end of the effect at [i] (camera off): the
/// board's own pieces plus the pieces the effect draws (half opaque or
/// more), square -> letter. Two pieces on one square, or a piece off the
/// board, show as extra keys.
Future<Map<String, String>> endPose(
  WidgetTester t,
  ChessFxEffect fx,
  FxScenario sc,
  ChessObserverIntensity i,
) async {
  fxScreen(t, _px, sc.cards != null ? _px * 10 / 8 : _px);
  await t.pumpWidget(fxFramed(_stage(fx, sc, intensity: i, view: sc.view,
      realMs: fx.playMs(i, sc).toDouble(), camera: false)));
  final area = find.byKey(const ValueKey('fx-board-area'));
  final origin = t.getTopLeft(area);
  final s = t.getSize(area).width / 8;
  final wab = sc.whiteAtBottom(sc.view);
  final hidden = fx.hides(sc);
  final seen = <String, String>{
    for (final e in sc.after.entries)
      if (!hidden.contains(e.key)) e.key: e.value,
  };
  for (final m in t.widgetList<FxPieceMark>(find.byType(FxPieceMark))) {
    if (m.opacity < .5) continue;
    final q = chessSquareAt(t.getCenter(find.byWidget(m)) - origin, s, wab) ??
        'off-board';
    seen[seen.containsKey(q) ? '$q (twice)' : q] = m.letter;
  }
  return seen;
}

/// Every 50 ms of the full effect while the camera is pushed in: the focus
/// squares and the pieces the effect draws that the camera puts off screen.
Future<List<String>> cameraWarnings(
  WidgetTester t,
  ChessFxEffect fx,
  FxScenario sc,
) async {
  final hands = sc.cards != null;
  fxScreen(t, _px, hands ? _px * 10 / 8 : _px);
  final top = hands ? _s : 0.0;
  final w = 8 * _s, h = hands ? 10 * _s : 8 * _s;
  final wab = sc.whiteAtBottom(sc.view);
  final len = fx.lengthMsFor(sc);
  final cam = ChessFxCamera();
  final out = <String>[];
  for (var ms = 0.0; ms <= len; ms += 50) {
    cam.set(1, const Offset(.5, .5), Offset.zero);
    final f = FxFrame(ms: ms, lengthMs: len, s: _s, whiteAtBottom: wab,
        scenario: sc, intensity: _full, view: sc.view, camera: cam);
    fx.drive(f);
    if (cam.zoom == 1) continue;
    await t.pumpWidget(fxFramed(
      _stage(fx, sc, view: sc.view, realMs: ms, camera: false),
    ));
    final origin = t.getTopLeft(find.byKey(const ValueKey('fx-board-area')));
    final points = <(String, Offset)>[
      for (final q in sc.squares) ('focus square $q', f.at(q) + Offset(0, top)),
      for (final m in t.widgetList<FxPieceMark>(find.byType(FxPieceMark)))
        if (m.opacity >= .5)
          ('drawn piece ${m.letter}',
              t.getCenter(find.byWidget(m)) - origin + Offset(0, top)),
    ];
    final fp = Offset(cam.focus.dx * w, cam.focus.dy * h);
    for (final (name, p) in points) {
      final v = fp + (p - fp) * cam.zoom + cam.shake;
      if (v.dx < 0 || v.dy < 0 || v.dx > w || v.dy > h) {
        out.add('${ms.round()} ms: $name is off screen (zoom '
            '${cam.zoom.toStringAsFixed(2)})');
      }
    }
  }
  cam.dispose();
  return out;
}
