// The small drawing pieces effects share. Use these before writing your own
// with the same job; their numbers come from the game's best effects:
// - [chessFxAimDots]: blinking dots from an actor to its target (the aim);
// - [chessFxShadowRect] / [chessFxShadowColor]: the soft shadow of a lifted
//   or flying thing on the board;
// - [chessFxHitFlash]: a white flash on the struck square, 120 ms;
// - [chessFxSpeedLines]: six impact lines out of a struck point, 450 ms;
// - [ChessFxVignette]: the board dims at its edges, 35 % at the corners;
// - [ChessFxPaint]: a callback painter, to draw paint between sprites.
// The camera (push-in, shake) is in chess_fx_camera.dart; easing and timing
// in fx_motion.dart; sprites and pieces in fx_sprites.dart.
import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The aim colour.
const Color chessFxAimColor = Color(0xFFFF6F00);

/// The aim: dots from [from] to [to] (4 per square, at most 16), blinking
/// four times over [p] 0 -> 1. [s] is the square size.
void chessFxAimDots(
  Canvas canvas,
  Offset from,
  Offset to,
  double s,
  double p,
  Paint dot, {
  Color color = chessFxAimColor,
  double alpha = 1,
}) {
  final blink = .35 + .65 * (math.sin(p * math.pi * 8) * .5 + .5);
  dot.color = color.withValues(alpha: blink * alpha);
  final dots = 4 * (((to - from).distance / s).round().clamp(1, 4));
  for (var i = 1; i <= dots; i++) {
    canvas.drawCircle(Offset.lerp(from, to, i / dots)!, s * .07, dot);
  }
}

/// The soft shadow of a thing [width] wide over [ground] (its point on the
/// board).
const Color chessFxShadowColor = Color(0x40000000);
Rect chessFxShadowRect(Offset ground, double width, double s) =>
    Rect.fromCenter(
      center: ground + Offset(0, s * .32),
      width: width,
      height: s * .22,
    );

/// A white flash on the struck square, [t] ms after the contact (120 ms).
void chessFxHitFlash(Canvas canvas, Offset c, double s, double t, Paint p) {
  if (t < 0 || t >= 120) return;
  p.color = Color.fromRGBO(255, 255, 255, .85 * (1 - t / 120));
  canvas.drawRect(Rect.fromCenter(center: c, width: s, height: s), p);
}

final Paint _streak = Paint()..strokeCap = StrokeCap.round;

/// Six impact lines out of [at], [t] ms after the contact, over 450 ms: a
/// dark line with a white core, flying outward and fading.
void chessFxSpeedLines(Canvas canvas, Offset at, double s, double t) {
  if (t < 0) return;
  final q = (t / 450).clamp(0.0, 1.0);
  if (q >= 1) return;
  for (var i = 0; i < 6; i++) {
    final a = i * math.pi / 3 + .3;
    final d = Offset(math.cos(a), math.sin(a));
    final p0 = at + d * s * (.5 + q * .5);
    final p1 = at + d * s * (.95 + q * .9);
    _streak
      ..color = Color.fromRGBO(20, 20, 20, .7 * (1 - q))
      ..strokeWidth = s * .09;
    canvas.drawLine(p0, p1, _streak);
    _streak
      ..color = Color.fromRGBO(255, 255, 255, 1 - q)
      ..strokeWidth = s * .045;
    canvas.drawLine(p0, p1, _streak);
  }
}

/// A painter that calls [onPaint] (draw rings, flashes and lines between the
/// sprites of an effect).
class ChessFxPaint extends CustomPainter {
  ChessFxPaint(this.onPaint);
  final void Function(Canvas canvas, Size size) onPaint;

  @override
  void paint(Canvas canvas, Size size) => onPaint(canvas, size);

  @override
  bool shouldRepaint(ChessFxPaint oldDelegate) => true;
}

/// The board dims at its edges, 35 % at the corners at [v] = 1; the shader
/// is kept per size.
class ChessFxVignette {
  final Paint _paint = Paint();
  Size? _size;

  void draw(Canvas canvas, Size size, double v) {
    if (v <= 0) return;
    if (_size != size) {
      _size = size;
      _paint.shader = const RadialGradient(
        radius: .72,
        colors: [Color(0x00000000), Color(0x00000000), Color(0xFF000000)],
        stops: [0, .4, 1],
      ).createShader(Offset.zero & size);
    }
    _paint.color = Color.fromRGBO(0, 0, 0, .35 * v);
    canvas.drawRect(Offset.zero & size, _paint);
  }
}
