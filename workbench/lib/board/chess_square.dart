// Squares, coordinates and positions of the workbench board.
//
// A square is a name like 'e4'. The board is 8 x 8 squares of [s] logical
// pixels. "whiteAtBottom" is the orientation: true when White's first rank is
// drawn at the bottom (the view of the White player), false for Black's view.
import 'package:flutter/widgets.dart';

/// The centre of [square] on a board of [s] px squares, as the watcher sees it.
Offset chessCardSquareCenter(String square, double s, bool whiteAtBottom) {
  final file = 'abcdefgh'.indexOf(square[0]);
  final rank = int.parse(square[1]);
  final col = whiteAtBottom ? file : 7 - file;
  final row = whiteAtBottom ? 8 - rank : rank - 1;
  return Offset((col + 0.5) * s, (row + 0.5) * s);
}

/// [sq]'s centre as a fraction of the board box (0..1 on both axes): the
/// focus of the board camera.
Offset chessFxSquareFrac(String sq, bool whiteAtBottom) {
  final file = sq.codeUnitAt(0) - 97;
  final rank = sq.codeUnitAt(1) - 49;
  return whiteAtBottom
      ? Offset((file + .5) / 8, (7.5 - rank) / 8)
      : Offset((7.5 - file) / 8, (rank + .5) / 8);
}

/// The square under the point [p] of the board, or null off the board.
String? chessSquareAt(Offset p, double s, bool whiteAtBottom) {
  final col = (p.dx / s).floor();
  final row = (p.dy / s).floor();
  if (col < 0 || col > 7 || row < 0 || row > 7) return null;
  final file = whiteAtBottom ? col : 7 - col;
  final rank = whiteAtBottom ? 8 - row : row + 1;
  return '${'abcdefgh'[file]}$rank';
}

/// The pieces of a FEN position: square -> letter (upper case = White:
/// K Q R B N P; lower case = Black).
Map<String, String> fenPieces(String fen) {
  final out = <String, String>{};
  final rows = fen.split(' ').first.split('/');
  for (var r = 0; r < rows.length && r < 8; r++) {
    var file = 0;
    for (final ch in rows[r].split('')) {
      final n = int.tryParse(ch);
      if (n != null) {
        file += n;
      } else {
        if (file < 8) out['${'abcdefgh'[file]}${8 - r}'] = ch;
        file++;
      }
    }
  }
  return out;
}

/// The square of the king of [white]'s side in [pieces], or null.
String? kingSquare(Map<String, String> pieces, {required bool white}) {
  for (final e in pieces.entries) {
    if (e.value == (white ? 'K' : 'k')) return e.key;
  }
  return null;
}
