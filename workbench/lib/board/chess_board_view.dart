// The workbench board: the squares in the game's two colours and the default
// piece set. No frame, labels or game screen around it.
import 'package:flutter/widgets.dart';

import 'chess_square.dart';

/// The game's square colours.
const Color chessLightSquare = Color(0xFFF6E8C5);
const Color chessDarkSquare = Color(0xFF5F9D7A);

/// A piece is drawn this share of a square wide, on the board and in the
/// effects, so a piece an effect takes over matches the one it hides.
const double chessPieceShare = .889;

/// The default piece image of [letter] (K Q R B N P white, k q r b n p black).
String chessPieceAsset(String letter) {
  final side = letter == letter.toUpperCase() ? 'w' : 'b';
  return 'assets/pieces/$side${letter.toLowerCase()}.png';
}

/// Every piece image, for precaching.
final List<String> chessPieceAssets = [
  for (final l in 'KQRBNPkqrbnp'.split('')) chessPieceAsset(l),
];

/// How a neighbouring piece is shaken by an effect this frame.
typedef ChessWobble = ({double turn, Offset shift});

class ChessBoardView extends StatelessWidget {
  const ChessBoardView({
    super.key,
    required this.pieces,
    required this.whiteAtBottom,
    this.hidden = const {},
    this.wobble = const {},
  });

  /// square -> piece letter.
  final Map<String, String> pieces;
  final bool whiteAtBottom;

  /// Squares whose piece is not drawn (an effect draws it itself).
  final Set<String> hidden;

  /// Squares whose piece is turned / moved a little this frame.
  final Map<String, ChessWobble> wobble;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final s = box.biggest.shortestSide / 8;
      final side = s * chessPieceShare;
      return SizedBox(
        width: s * 8,
        height: s * 8,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(child: CustomPaint(painter: _Squares())),
            for (final e in pieces.entries)
              if (!hidden.contains(e.key))
                () {
                  final c = chessCardSquareCenter(e.key, s, whiteAtBottom);
                  final w = wobble[e.key];
                  return Positioned(
                    key: ValueKey('board-piece-${e.key}'),
                    left: c.dx - side / 2 + (w?.shift.dx ?? 0),
                    top: c.dy - side / 2 + (w?.shift.dy ?? 0),
                    width: side,
                    height: side,
                    child: Transform.rotate(
                      angle: w?.turn ?? 0,
                      alignment: Alignment.bottomCenter,
                      child: Image(
                        image: AssetImage(chessPieceAsset(e.value)),
                        filterQuality: FilterQuality.medium,
                        gaplessPlayback: true,
                      ),
                    ),
                  );
                }(),
          ],
        ),
      );
    },
  );
}

class _Squares extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 8;
    final p = Paint();
    for (var r = 0; r < 8; r++) {
      for (var c = 0; c < 8; c++) {
        p.color = (r + c).isEven ? chessLightSquare : chessDarkSquare;
        canvas.drawRect(Rect.fromLTWH(c * s, r * s, s, s), p);
      }
    }
  }

  @override
  bool shouldRepaint(_Squares old) => false;
}
