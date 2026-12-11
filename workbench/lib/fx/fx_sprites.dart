// Sprites and pieces as positioned widgets for an effect's layer stack.
import 'package:flutter/widgets.dart';

import 'dart:math' as math;

import '../board/chess_board_view.dart';

/// The image of a sprite of effect [id]: assets/fx/<id>/<name>.png.
String fxSpriteAsset(String id, String name) => 'assets/fx/$id/$name.png';

/// A sprite centred on [c], turned [turn] radians. [w] is its LONGEST side
/// in px: the image keeps its proportions inside a w x w box (a 512 x 418
/// peel at w = 0.6 squares is 0.6 wide and 0.49 tall).
Widget fxSprite(
  String asset,
  Offset c,
  double w, {
  double opacity = 1,
  double turn = 0,
  Key? key,
}) {
  if (opacity <= 0) return const SizedBox.shrink();
  return Positioned(
    key: key,
    left: c.dx - w / 2,
    top: c.dy - w / 2,
    width: w,
    height: w,
    child: Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: Transform.rotate(
        angle: turn,
        child: Image(
          image: AssetImage(asset),
          fit: BoxFit.contain,
          filterQuality: FilterQuality.medium,
          gaplessPlayback: true,
        ),
      ),
    ),
  );
}

/// A chess piece drawn by an effect (one the board hides for it), [size]
/// wide centred on [center]: [scale] grows it, [turn] tilts it, [sx] / [sy]
/// stretch and squash it, [tint] draws it in one colour (a shadow, a flash).
Widget fxPiece(
  String? letter,
  Offset center,
  double size, {
  double opacity = 1,
  double scale = 1,
  double turn = 0,
  double sx = 1,
  double sy = 1,
  Color? tint,
  Key? key,
}) {
  if (letter == null || opacity <= 0) return const SizedBox.shrink();
  final squeeze = sx.abs() < .02 ? (sx < 0 ? -.02 : .02) : sx;
  return Positioned(
    key: key,
    left: center.dx - size / 2,
    top: center.dy - size / 2,
    width: size,
    height: size,
    child: FxPieceMark(
      letter: letter,
      opacity: opacity,
      child: Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: Transform.rotate(
        angle: turn,
        child: Transform.scale(
          scale: scale,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.diagonal3Values(squeeze, sy, 1),
            child: Image(
              image: AssetImage(chessPieceAsset(letter)),
              filterQuality: FilterQuality.medium,
              color: tint,
              colorBlendMode: tint == null ? null : BlendMode.srcIn,
              gaplessPlayback: true,
            ),
          ),
        ),
      ),
    ),
    ),
  );
}

/// Marks a piece drawn by an effect, so the checks can find where each piece
/// stands at the end of the effect.
class FxPieceMark extends StatelessWidget {
  const FxPieceMark({
    super.key,
    required this.letter,
    required this.opacity,
    required this.child,
  });
  final String letter;
  final double opacity;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

/// A placeholder card of a hand in [rect]: its face (a pale card with a
/// gem) or its back (dark blue with a gold diamond). [flip] 0 -> 1 turns it
/// over about its upright axis (0 shows [face], 1 the other side); [turn]
/// tilts it, [scale] grows it. No text: faces are placeholders.
Widget fxCard(
  Rect rect, {
  bool face = true,
  double flip = 0,
  double turn = 0,
  double scale = 1,
  double opacity = 1,
  Key? key,
}) {
  if (opacity <= 0) return const SizedBox.shrink();
  final a = math.pi * flip.clamp(0.0, 1.0);
  final showFace = a < math.pi / 2 ? face : !face;
  final r = rect.width * .12;
  return Positioned(
    key: key,
    left: rect.left,
    top: rect.top,
    width: rect.width,
    height: rect.height,
    child: Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: Transform.rotate(
        angle: turn,
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.diagonal3Values(
            scale * math.max(.02, math.cos(a).abs()),
            scale,
            1,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: showFace ? const Color(0xFFFFF3D6) : const Color(0xFF1F3A7A),
              borderRadius: BorderRadius.circular(r),
              border: Border.all(
                color: showFace ? const Color(0xFF8E5BD0) : const Color(0xFFE8B83A),
                width: rect.width * .07,
              ),
            ),
            child: Center(
              child: Transform.rotate(
                angle: math.pi / 4,
                child: SizedBox.square(
                  dimension: rect.width * .36,
                  child: ColoredBox(
                    color: showFace ? const Color(0xFF3FB6A8) : const Color(0xFFE8B83A),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
