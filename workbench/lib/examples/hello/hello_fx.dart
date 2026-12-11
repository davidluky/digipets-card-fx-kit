// HELLO EFFECT: the first square's piece hops; on landing a flash and a ring.
import 'package:flutter/material.dart';

import '../../board/chess_board_view.dart';
import '../../fx/chess_fx_cinema.dart';
import '../../fx/fx_contract.dart';
import '../../fx/fx_motion.dart';
import '../../fx/fx_sprites.dart';

class HelloFx extends ChessFxEffect {
  const HelloFx();
  static const _hit = 500; // the contact: landing, flash, ring, sound
  @override String get id => 'hello';
  @override int get lengthMs => 1100;
  @override
  Set<String> hides(FxScenario s) => s.squares.take(1).toSet();
  @override
  List<FxCue> cues(FxScenario s, ChessObserverIntensity i) => [
    FxCue('chess_carousel_pop', i == ChessObserverIntensity.minimal ? 0 : _hit + .0),
  ];
  @override
  List<int> contactMs(FxScenario s) => const [_hit];
  @override
  List<Widget> layers(FxFrame f) {
    if (f.scenario.squares.isEmpty) return const []; // nothing to hop
    final q = f.scenario.squares.first, c = f.at(q), ms = f.ms;
    final hop = fxSwell(ms, 150, _hit) * f.s * .4; // up and down, lands fast
    final squash = fxSwell(ms, _hit, _hit + 180), ring = fxSpan(ms, _hit, _hit + 500);
    final paint = ChessFxPaint((canvas, _) {
      chessFxHitFlash(canvas, c, f.s, ms - _hit, Paint());
      if (ms < _hit || ring >= 1) return;
      canvas.drawCircle(c, f.s * (.5 + fxEaseOut(ring)), Paint()..style = PaintingStyle.stroke
        ..strokeWidth = f.s * .12 * (1 - ring)..color = Colors.amber.withValues(alpha: 1 - ring));
    });
    return [
      Positioned.fill(child: CustomPaint(painter: paint)),
      fxPiece(f.scenario.after[q], c - Offset(0, hop), f.s * chessPieceShare,
          sx: 1 + .2 * squash, sy: 1 - .3 * squash),
    ];
  }
}
