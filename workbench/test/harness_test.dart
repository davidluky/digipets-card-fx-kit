// The workbench's own tests: squares, positions, orientation, the stage.
import 'dart:io';

import 'package:card_fx_workbench/board/chess_square.dart';
import 'package:card_fx_workbench/examples/carousel/carousel_fx.dart';
import 'package:card_fx_workbench/examples/hello/hello_fx.dart';
import 'package:card_fx_workbench/fx/fx_contract.dart';
import 'package:card_fx_workbench/fx/fx_scenario_file.dart';
import 'package:card_fx_workbench/fx/fx_stage.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fx_checks.dart';
import 'support/fx_render.dart';

/// A bad effect: a dark disc sits on the e1 king for 500 ms; nothing marks
/// its "contact" at 300 ms.
class _BadFx extends ChessFxEffect {
  const _BadFx();
  @override
  String get id => 'bad';
  @override
  int get lengthMs => 600;
  @override
  List<FxCue> cues(FxScenario s, ChessObserverIntensity i) => const [];
  @override
  List<int> contactMs(FxScenario s) => const [300];
  @override
  List<Widget> layers(FxFrame f) => [
    if (f.ms < 500)
      Positioned(
        left: f.at('e1').dx - f.s / 2,
        top: f.at('e1').dy - f.s / 2,
        width: f.s,
        height: f.s,
        child: const ColoredBox(color: Color(0xFF000000)),
      ),
  ];
}

void main() {
  test('squares: a1 bottom-left for White, top-right for Black', () {
    expect(chessCardSquareCenter('a1', 10, true), const Offset(5, 75));
    expect(chessCardSquareCenter('a1', 10, false), const Offset(75, 5));
    expect(chessSquareAt(const Offset(75, 5), 10, false), 'a1');
    expect(chessFxSquareFrac('h8', true), const Offset(15 / 16, 1 / 16));
  });

  test('a FEN reads into pieces and kings', () {
    final p = fenPieces('4k3/8/8/4p3/3NB3/8/8/4K3 w - - 0 1');
    expect(p, {'e8': 'k', 'e5': 'p', 'd4': 'N', 'e4': 'B', 'e1': 'K'});
    expect(kingSquare(p, white: false), 'e8');
  });

  test('the sample scenario reads; the rival sees the other side', () {
    final all = readScenarios('../cards/_sample/scenario.json');
    expect(all.length, 4);
    expect(all.first.squares, ['d4', 'd5', 'e5', 'e4']);
    expect(all.first.whiteAtBottom(FxView.player), isTrue);
    expect(all.first.whiteAtBottom(FxView.rival), isFalse);
    expect(all.last.view, FxView.rival);
  });

  testWidgets('the stage hides the pieces the effect animates, and gives '
      'them back at the end', (t) async {
    fxScreen(t, 360);
    final sc = readScenarios('../cards/_sample/scenario.json').first;
    await t.pumpWidget(fxFramed(FxStage(effect: const CarouselFx(), scenario: sc)));
    expect(find.byKey(const ValueKey('board-piece-d4')), findsNothing);
    expect(find.byKey(const ValueKey('chess-carousel-piece-d4')), findsOneWidget);
    await t.pump();
    await t.pump(const Duration(milliseconds: chessCarouselMs + 20));
    expect(find.byKey(const ValueKey('board-piece-d4')), findsOneWidget);
    expect(find.byKey(const ValueKey('chess-carousel-piece-d4')), findsNothing);
  });

  testWidgets('the carousel: lifted in the anticipation, the first rider '
      'lands first, the camera pushes in and rests', (t) async {
    fxScreen(t, 360);
    final sc = readScenarios('../cards/_sample/scenario.json').first;
    Offset centre(String k) => t.getCenter(find.byKey(ValueKey(k)));
    FxStage at(double ms) =>
        FxStage(key: UniqueKey(), effect: const CarouselFx(), scenario: sc,
            sampleMs: ms, useCamera: false);
    await t.pumpWidget(fxFramed(at(440)));
    final home = chessCardSquareCenter('d4', 45, true);
    expect(home.dy - centre('chess-carousel-piece-d4').dy, greaterThan(4.5));
    await t.pumpWidget(fxFramed(at(chessCarouselLandMs(0) + 60)));
    expect((centre('chess-carousel-piece-d4') -
            chessCardSquareCenter('d5', 45, true)).distance, lessThan(9));
    expect((centre('chess-carousel-piece-e4') -
            chessCardSquareCenter('d4', 45, true)).distance, greaterThan(4.5));

    await t.pumpWidget(fxFramed(FxStage(effect: const CarouselFx(), scenario: sc)));
    await t.pump();
    await t.pump(Duration(milliseconds: chessCarouselLandMs(0) - 100));
    final cam = t.state<FxStageState>(find.byType(FxStage)).camera;
    expect(cam.zoom, greaterThan(1.1));
    expect(cam.focus.dx, closeTo(.5, .01));
    await t.pump(const Duration(milliseconds: 160));
    expect(cam.shake, isNot(Offset.zero));
    await t.pump(const Duration(seconds: 3));
    expect(cam.zoom, 1);
  });

  testWidgets('the checks catch a covered king and a contact that shows '
      'nothing', (t) async {
    final sc = readScenarios('../cards/_sample/scenario.json').first;
    final worst = await worstKingCover(t, const _BadFx(), sc);
    expect(worst['e1'], 30, reason: '500 ms at 60 fps');
    expect(worst['e8'], 0);
    final changes = await contactChanges(t, const _BadFx(), sc);
    expect(changes.single.$3, 0);
  });

  testWidgets('the hand strip: the rival cards above the board, the '
      'owner cards below, and an effect can hide one', (t) async {
    fxScreen(t, 360, 450);
    final sc = FxScenario(
      beforeFen: '4k3/8/8/8/3N4/8/8/4K3 w - - 0 1',
      afterFen: '4k3/8/8/8/3N4/8/8/4K3 w - - 0 1',
      squares: const ['d4'],
      cards: const {'rival_hand': 4, 'owner_hand': 3},
    );
    await t.pumpWidget(fxFramed(FxStage(effect: const HelloFx(), scenario: sc, sampleMs: 0)));
    final board = t.getRect(find.byKey(const ValueKey('fx-board-area')));
    expect(t.getRect(find.byKey(const ValueKey('hand-rival-3'))).bottom,
        lessThanOrEqualTo(board.top));
    expect(t.getRect(find.byKey(const ValueKey('hand-owner-2'))).top,
        greaterThanOrEqualTo(board.bottom));
    expect(find.byKey(const ValueKey('hand-owner-3')), findsNothing);
  });

  test('AGENTS.md carries the hello effect exactly as it compiles', () {
    String norm(String s) => s.replaceAll('\r\n', '\n').trim();
    final agents = norm(File('../AGENTS.md').readAsStringSync());
    final hello = norm(File('lib/examples/hello/hello_fx.dart').readAsStringSync());
    expect(agents, contains(hello));
    expect(hello.split('\n').length, lessThanOrEqualTo(42));
  });
}
