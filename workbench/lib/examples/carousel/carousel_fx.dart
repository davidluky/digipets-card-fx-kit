// THE WORKED EXAMPLE: the Carousel ("Carrossel"), as it plays in the game,
// adapted to the workbench contract with the smallest changes.
//
// The card turns a 2 by 2 block of squares a quarter turn: each piece moves
// to the next square of the block (an empty square stays empty).
// - Anticipation (0-450 ms): the canopy drops over the block, its eight rim
//   lights come on one by one, the block glows; the four pieces crouch and
//   lift off their squares while their shadows stay on the board. The camera
//   pushes in on the block.
// - The ride (450 ms to the landings): the canopy turns a quarter turn and
//   the pieces ride it on arcs, leaning outward and swelling at the crest
//   (0.32 rad and 1.12x), with a trail of ghosts and the lights chasing.
// - The contact: they land one after the other, 180 ms apart, each with a
//   squash (1.2 wide / 0.7 tall), a white flash on its square (120 ms), a
//   puff of confetti, a pop and a board shake.
// - The climax: as the last one lands the rim lights flare and the canopy
//   swells, the confetti bursts two squares wide; held until 2590 ms (a
//   600 ms still).
// - Out: the canopy lifts away and the camera eases back to the whole board.
// The sense of the turn is read from the squares as the watcher's board
// draws them, so the caster and the rival both see each piece travel to
// where it ends.
//
// The climax is the carousel's OWN world (canopy, lights, ring, confetti):
// that is what "own identity" means in BAR.md.
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../board/chess_board_view.dart';
import '../../fx/chess_fx_camera.dart';
import '../../fx/chess_fx_cinema.dart';
import '../../fx/fx_contract.dart';
import '../../fx/fx_motion.dart';
import '../../fx/fx_sprites.dart';

// Beats (ms at full intensity).
const _csCrouch = 150; // the crouch before the lift
const _csDrop = 420; // the canopy has landed
const _csTurn = 450; // anticipation ends, the ride starts
const _csLand0 = 1450; // the first rider lands (a 1000 ms eased ride)
const _csStagger = 180; // landing to landing: one squash
const _csSquashMs = 180; // a landing squash
const _csHoldEnd = 2590; // the climax held: a 600 ms still
const int chessCarouselMs = 3390; // the camera eases out 800 ms

/// When the [k]th rider (in the squares' order, empty squares skipped)
/// lands, ms.
int chessCarouselLandMs(int k) => _csLand0 + _csStagger * k;

/// The canopy's rim lights: the eight gold knobs of the sprite sit at .86 of
/// its half width.
const _csRim = .86;

/// How high the riders lift (squares).
const _csLiftH = .3;
const _csGold = Color(0xFFFFD54F);

class CarouselFx extends ChessFxEffect {
  const CarouselFx();

  @override
  String get id => 'carousel';

  /// The example's sprites ship with the workbench.
  @override
  String get spriteDir => 'assets/examples/carousel';

  @override
  int get lengthMs => chessCarouselMs;

  @override
  List<String> get sprites => const [
    'carousel_canopy',
    'carousel_arrow',
    'carousel_confetti',
  ];

  /// The four squares in the card's order (clockwise as the caster sees
  /// them) and the piece on each before the turn; each goes to the next.
  List<String?> _pieces(FxScenario s) => [
    for (final q in _block(s)) s.before[q],
  ];

  /// The block from the op "rot:<square>" (its lower-left corner in White's
  /// view; the block turns clockwise): that corner, the one above, the one
  /// above-right, the one to the right.
  List<String> _block(FxScenario s) {
    for (final op in s.ops) {
      if (!op.startsWith('rot:')) continue;
      final c = op.substring(4);
      final f = c[0], nf = String.fromCharCode(c.codeUnitAt(0) + 1);
      final r = int.parse(c[1]);
      return ['$f$r', '$f${r + 1}', '$nf${r + 1}', '$nf$r'];
    }
    return s.squares;
  }

  @override
  Set<String> hides(FxScenario s) => _block(s).toSet();

  /// The music box as the block starts to turn, a pop on each landing.
  /// Reduced motion: the music box alone.
  @override
  List<FxCue> cues(FxScenario s, ChessObserverIntensity i) {
    if (i == ChessObserverIntensity.minimal) {
      return const [FxCue('chess_carousel_turn', 0)];
    }
    final n = _pieces(s).where((p) => p != null).length;
    return [
      const FxCue('chess_carousel_turn', _csTurn + .0),
      for (var k = 0; k < n; k++)
        FxCue('chess_carousel_pop', chessCarouselLandMs(k) + .0),
    ];
  }

  @override
  List<int> contactMs(FxScenario s) => [
    for (var k = 0; k < _pieces(s).where((p) => p != null).length; k++)
      chessCarouselLandMs(k),
  ];

  /// The ms at which each rider lands (null for an empty square).
  List<int?> _landings(List<String?> pieces) {
    var k = 0;
    return [for (final p in pieces) p == null ? null : chessCarouselLandMs(k++)];
  }

  /// The camera: pushed in on the block over the anticipation, shaken on
  /// each landing, eased back out after the hold.
  @override
  void drive(FxFrame f) {
    final cam = f.camera;
    if (cam == null || _block(f.scenario).length != 4) return;
    final ms = f.ms;
    var focus = Offset.zero;
    for (final q in _block(f.scenario)) {
      focus += f.frac(q) / 4;
    }
    var shake = Offset.zero;
    for (final at in _landings(_pieces(f.scenario))) {
      if (at != null) shake += chessFxCameraShake(ms - at);
    }
    cam.set(
      1 +
          chessFxCameraPushZoom *
              chessFxCameraPush(ms, 0, 600, _csHoldEnd, chessCarouselMs),
      focus,
      shake,
    );
  }

  Widget _sprite(
    String name,
    Offset c,
    double w, {
    double opacity = 1,
    double turn = 0,
    Key? key,
  }) => fxSprite(
    '$spriteDir/$name.png',
    c,
    w,
    opacity: opacity,
    turn: turn,
    key: key,
  );

  @override
  List<Widget> layers(FxFrame f) {
    final cs = f.scenario;
    if (_block(cs).length != 4) return const [];
    final pieces = _pieces(cs);
    final s = f.s;
    final side = s * chessPieceShare;
    final from = [for (final q in _block(cs)) f.at(q)];
    Offset dest(int i) => from[(i + 1) % 4];
    Key pieceKey(int i) => ValueKey('chess-carousel-piece-${_block(cs)[i]}');
    if (f.still) {
      return [
        for (var i = 0; i < 4; i++)
          if (pieces[i] case final p?) fxPiece(p, dest(i), side, key: pieceKey(i)),
      ];
    }
    final ms = f.ms;
    final lands = _landings(pieces);
    final last = lands.whereType<int>().fold(_csLand0, math.max);
    final c = (from[0] + from[1] + from[2] + from[3]) / 4;
    double ang(Offset p) => math.atan2(p.dy - c.dy, p.dx - c.dx);
    double norm(double x) => math.atan2(math.sin(x), math.cos(x));
    final sweep = norm(ang(from[1]) - ang(from[0]));
    final sense = sweep < 0 ? -1.0 : 1.0;
    final radius = (from[0] - c).distance;
    // The 2 by 2 block's middle is a square or more from every edge.
    final room = [c.dx, c.dy, s * 8 - c.dx, s * 8 - c.dy].reduce(math.min);

    final drop = fxEaseOut(fxSpan(ms, 0, _csDrop));
    final spin = sweep * fxEaseIO(fxSpan(ms, _csTurn, last));
    final out = fxEaseIO(fxSpan(ms, _csHoldEnd, _csHoldEnd + 600));
    final flare = fxSpan(ms, last, last + 90) * (1 - out);
    final swell = fxSwell(ms, last, last + 300);

    // The canopy: two squares (more only where the board has room), drops in
    // turned back, turns with the riders, swells as the lights flare, lifts.
    final grow = 1 + .35 * (1 - drop) + .3 * out + .12 * swell;
    final canopyW = math.min(s * 2 * grow, room * 2);
    final canopyAt = fxFit(
      c + Offset(0, -s * .35 * (1 - drop) - s * .3 * out),
      canopyW,
      s,
    );
    final canopyA = .62 * fxSpan(ms, 0, _csDrop * .7) * (1 - out);
    final canopyTurn = -.5 * sense * (1 - drop) + spin;

    // Four arrows on the edges between the squares, pointing the turn's way.
    final arrowsA =
        fxSpan(ms, 60, _csDrop) * (1 - fxSpan(ms, _csTurn + 250, _csTurn + 600));

    final burst = fxSpan(ms, last, last + 600);
    final burstW = math.min(s * (.7 + 2.0 * fxEaseOut(burst)), room * 2);

    // Each rider at [atMs]: where it is on the ground, how high, its look.
    final lift = fxEaseOut(fxSpan(ms, _csCrouch, _csTurn));
    final crouch = fxSwell(ms, 0, _csCrouch * 2) * (1 - lift);
    ({Offset ground, double h, double u}) ride(int i, double atMs) {
      final landAt = lands[i]!;
      final u = fxSpan(atMs, _csTurn, landAt);
      final a = ang(from[i]) + sweep * fxEaseArrive(u);
      final ground = atMs >= landAt
          ? dest(i)
          : c + Offset(math.cos(a), math.sin(a)) * radius;
      final up = fxEaseOut(fxSpan(atMs, _csCrouch, _csTurn));
      final down = Curves.easeInQuad.transform(
        fxSpan(atMs, landAt - 220, landAt),
      );
      final h =
          s * _csLiftH * up * (1 - down) +
          s * .04 * math.sin(math.pi * 4 * u) * math.sin(math.pi * u);
      return (ground: ground, h: h, u: u);
    }

    final riders = [
      for (var i = 0; i < 4; i++)
        if (pieces[i] != null) (i, ride(i, ms)),
    ];

    final ground = CustomPaint(
      key: const ValueKey('chess-carousel-ground'),
      painter: ChessFxPaint((canvas, _) {
        final paint = Paint();
        // The block lights up, brightest on the flare.
        final glow = (.22 * fxSpan(ms, 0, _csTurn) + .23 * flare) * (1 - out);
        if (glow > 0) {
          paint.color = _csGold.withValues(alpha: glow);
          for (final q in from) {
            canvas.drawRect(
              Rect.fromCenter(center: q, width: s, height: s),
              paint,
            );
          }
        }
      }),
    );

    // Over the see-through canopy: each landing flashes its square white,
    // and the shadows stay on the board while the riders are up.
    final shadows = CustomPaint(
      key: const ValueKey('chess-carousel-shadows'),
      painter: ChessFxPaint((canvas, _) {
        final paint = Paint();
        for (final (i, _) in riders) {
          chessFxHitFlash(canvas, dest(i), s, ms - lands[i]!, paint);
        }
        for (final (_, r) in riders) {
          final k = (r.h / (s * _csLiftH)).clamp(0.0, 1.0);
          if (k <= .02) continue;
          paint.color = chessFxShadowColor.withValues(
            alpha: chessFxShadowColor.a * k,
          );
          canvas.drawOval(
            chessFxShadowRect(r.ground, side * (.75 - .15 * k), s),
            paint,
          );
        }
      }),
    );

    final lights = CustomPaint(
      key: const ValueKey('chess-carousel-lights'),
      painter: ChessFxPaint((canvas, _) {
        if (canopyA <= 0) return;
        final paint = Paint();
        final ring = fxSpan(ms, last, last + 600);
        if (ms >= last && ring < 1) {
          canvas.save();
          canvas.clipRect(Rect.fromLTWH(0, 0, s * 8, s * 8));
          canvas.drawCircle(
            c,
            s * (1 + .4 * fxEaseOut(ring)),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = s * .24 * (1 - ring)
              ..color = const Color(0xFF8D4A00).withValues(alpha: .9 * (1 - ring)),
          );
          canvas.drawCircle(
            c,
            s * (1 + .4 * fxEaseOut(ring)),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = s * .14 * (1 - ring)
              ..color = _csGold.withValues(alpha: 1 - ring),
          );
          canvas.restore();
        }
        final r = canopyW / 2 * _csRim;
        for (var j = 0; j < 8; j++) {
          // Bulb j sits on the knob j of the turned canopy.
          final a = -math.pi / 2 + j * math.pi / 4 + canopyTurn;
          final p = canopyAt + Offset(math.cos(a), math.sin(a)) * r;
          final on = fxSpan(ms, 40 + 45 * j, 140 + 45 * j);
          final chase =
              .55 + .45 * math.cos(ms / 400 * 2 * math.pi - j * math.pi / 2);
          final b =
              on *
              (ms < last ? chase : 1.0) *
              (1 - out) *
              (canopyA / .62).clamp(0.0, 1.0);
          if (b <= .02) continue;
          final halo = s * (.16 + .22 * flare);
          paint.shader = RadialGradient(
            colors: [
              Colors.white.withValues(alpha: b),
              _csGold.withValues(alpha: .8 * b),
              _csGold.withValues(alpha: 0),
            ],
            stops: const [0, .35, 1],
          ).createShader(Rect.fromCircle(center: p, radius: halo));
          canvas.drawCircle(p, halo, paint);
          canvas.drawCircle(
            p,
            s * .075,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = s * .035
              ..color = const Color(0xFF5D3200).withValues(alpha: .85 * b),
          );
        }
      }),
    );

    return [
      Positioned.fill(child: ground),
      _sprite(
        'carousel_canopy',
        canopyAt,
        canopyW,
        opacity: canopyA,
        turn: canopyTurn,
        key: const ValueKey('chess-carousel-canopy'),
      ),
      Positioned.fill(child: lights),
      Positioned.fill(child: shadows),
      if (arrowsA > 0)
        for (var k = 0; k < 4; k++)
          _sprite(
            'carousel_arrow',
            fxFit(
              c +
                  Offset(
                        math.cos(-math.pi / 2 + k * math.pi / 2 + spin),
                        math.sin(-math.pi / 2 + k * math.pi / 2 + spin),
                      ) *
                      (s * .74),
              s * .52,
              s,
            ),
            s * .52,
            opacity: arrowsA,
            turn: (-math.pi / 2 + k * math.pi / 2) * sense + math.pi / 4 + spin,
            key: ValueKey('chess-carousel-arrow-$k'),
          ),
      // The climax: the confetti bursts over the block as the last lands.
      if (ms >= last && burst < 1)
        _sprite(
          'carousel_confetti',
          fxFit(c + Offset(0, s * .25 * burst), burstW, s),
          burstW,
          opacity: 1 - burst * burst,
          turn: .5 * burst * sense,
          key: const ValueKey('chess-carousel-confetti'),
        ),
      // A puff behind each rider as it lands.
      for (final (i, _) in riders)
        if (fxSpan(ms, lands[i]!, lands[i]! + 380) case final pop
            when ms >= lands[i]! && pop < 1)
          _sprite(
            'carousel_confetti',
            fxFit(dest(i) + Offset(0, s * .25), s * (.35 + .45 * fxEaseOut(pop)), s),
            s * (.35 + .45 * fxEaseOut(pop)),
            opacity: 1 - pop * pop,
            turn: (i - 1.5) * .6 + .8 * pop * sense,
            key: ValueKey('chess-carousel-pop-$i'),
          ),
      // The trail: three ghosts behind each rider while it is fast.
      for (final (i, r) in riders)
        if (math.sin(math.pi * r.u) > .25)
          for (var g = 1; g <= 3; g++)
            if (r.u - .07 * g > 0)
              () {
                final ghost = ride(i, _csTurn + (r.u - .07 * g) * (lands[i]! - _csTurn));
                return fxPiece(
                  pieces[i],
                  fxFit(ghost.ground - Offset(0, ghost.h), side, s),
                  side,
                  opacity: .3 - .08 * g,
                  key: ValueKey('chess-carousel-trail-$i-$g'),
                );
              }(),
      for (final (i, r) in riders)
        () {
          final landAt = lands[i]!;
          final squash = fxSwell(ms, landAt, landAt + _csSquashMs);
          final crest = math.sin(math.pi * r.u);
          final a = ang(r.ground);
          final sy = 1 - .1 * crouch + .06 * crest - .3 * squash;
          return fxPiece(
            pieces[i],
            fxFit(
              r.ground - Offset(0, r.h) + Offset(0, side * (1 - sy) / 2),
              side,
              s,
            ),
            side,
            scale: 1 + .12 * crest,
            sx: 1 + .06 * crouch + .2 * squash,
            sy: sy,
            turn: .32 * math.cos(a) * crest,
            key: pieceKey(i),
          );
        }(),
    ];
  }
}
