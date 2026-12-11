// Timing and easing: every effect is a pure function of one clock in ms.
// Nothing moves linearly and nothing pops: use these curves.
import 'dart:math' as math;

import 'package:flutter/animation.dart';

/// 0 before [a], 1 after [b], linear between (a beat's progress).
double fxSpan(double ms, num a, num b) =>
    ((ms - a) / (b - a)).clamp(0.0, 1.0).toDouble();

/// 0 -> 1 -> 0 over [a]..[b] (a swell, a squash, a flare).
double fxSwell(double ms, num a, num b) => math.sin(math.pi * fxSpan(ms, a, b));

/// Eased in and out (a ride, a turn).
double fxEaseIO(double u) => Curves.easeInOutCubic.transform(u.clamp(0.0, 1.0));

/// Fast start, soft stop (a drop, a lift, a burst growing).
double fxEaseOut(double u) => Curves.easeOutCubic.transform(u.clamp(0.0, 1.0));

/// Starts at rest and ARRIVES AT SPEED, so a strike or a landing meets its
/// flash and its sound on the contact frame (an ease-in-out would settle
/// before the contact and leave a dead moment).
double fxEaseArrive(double u) {
  final v = u.clamp(0.0, 1.0);
  return v * v * (2 - v);
}

/// A sprite [w] wide centred on [c], kept on the board of [s] px squares.
Offset fxFit(Offset c, double w, double s) =>
    Offset(c.dx.clamp(w / 2, s * 8 - w / 2), c.dy.clamp(w / 2, s * 8 - w / 2));
