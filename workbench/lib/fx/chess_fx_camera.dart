// The board camera: a push-in toward a point of the board and a shake at a
// contact. Its numbers are those of the game's best camera effect: a push-in
// to 1.15x eased in and out, a 6 px shake fading over 180 ms at an impact.
// The transform scales the board about a focus point (a fraction of the board
// box) and clips only while pushed in.
//
// An effect writes the camera in its drive() on every tick:
//   f.camera?.set(1 + chessFxCameraPushZoom * chessFxCameraPush(...), focus,
//       chessFxCameraShake(f.ms - contactMs));
// The workbench applies it to the board AND the effect's layers together.
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The push-in over rest (zoom = 1 + this x the push).
const double chessFxCameraPushZoom = .15;

/// The shake at an impact: its size (logical px) and how long it fades.
const double chessFxCameraShakePx = 6;
const double chessFxCameraShakeMs = 180;

double _seg(double t, num a, num b) => ((t - a) / (b - a)).clamp(0.0, 1.0);

/// The push at [ms]: 0 at rest, 1 pushed in. It eases in over
/// [inFrom]..[inTo] and back out over [outFrom]..[outTo] (easeInOut both).
double chessFxCameraPush(
  double ms,
  num inFrom,
  num inTo,
  num outFrom,
  num outTo,
) =>
    Curves.easeInOut.transform(_seg(ms, inFrom, inTo)) *
    (1 - Curves.easeInOut.transform(_seg(ms, outFrom, outTo)));

/// The board's shake [t] ms after an impact (zero before and after it).
Offset chessFxCameraShake(double t) {
  final amp = t >= 0 && t < chessFxCameraShakeMs
      ? chessFxCameraShakePx * (1 - t / chessFxCameraShakeMs)
      : 0.0;
  return amp == 0
      ? Offset.zero
      : Offset(math.sin(t * .35) * amp, math.cos(t * .47) * amp * .6);
}

/// The camera handle an effect receives (null at reduced motion).
class ChessFxCamera extends ChangeNotifier {
  /// 1 = at rest.
  double zoom = 1;

  /// The point the push leans toward, as a fraction of the board box.
  Offset focus = const Offset(.5, .5);

  /// Logical pixels.
  Offset shake = Offset.zero;

  void set(double zoom, Offset focus, Offset shake) {
    if (zoom == this.zoom && focus == this.focus && shake == this.shake) {
      return;
    }
    this.zoom = zoom;
    this.focus = focus;
    this.shake = shake;
    notifyListeners();
  }

  void rest() => set(1, focus, Offset.zero);
}

/// The board under a camera: scaled by [zoom] about [focus] (a fraction of
/// the box), moved by [shake]; at zoom 1 a plain pass-through, pushed in it
/// clips to the box so the board does not spill over the screen.
class ChessFxCameraTransform extends StatelessWidget {
  const ChessFxCameraTransform({
    super.key,
    required this.zoom,
    required this.focus,
    required this.shake,
    required this.child,
  });

  final double zoom;
  final Offset focus;
  final Offset shake;
  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRect(
    clipBehavior: zoom == 1 ? Clip.none : Clip.hardEdge,
    child: Transform.translate(
      offset: shake,
      child: Transform.scale(
        scale: zoom,
        alignment: Alignment(focus.dx * 2 - 1, focus.dy * 2 - 1),
        child: child,
      ),
    ),
  );
}
