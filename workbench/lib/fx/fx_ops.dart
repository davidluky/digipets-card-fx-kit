// The board operations of the card briefs (the `ops_legend` of every
// scenario.json), applied in order to a board (square -> piece letter):
//   e2-e4              the piece on e2 goes to e4 (capturing what stands there)
//   xd5                the piece on d5 leaves the board
//   +Qe5 / +qe5        a white / black piece appears on e5
//   =Qh3               the piece on h3 becomes that piece
//   a1<>h8             the pieces on a1 and h8 trade squares
//   rot:a3             the 2 by 2 block whose lower-left corner (White's view)
//                      is a3 turns one square clockwise
//   gale:4:right[:c4]  every non-king piece on rank 4 slides one square to
//                      White's right (left: White's left); one pushed off the
//                      edge leaves the board; a piece whose next square is
//                      still taken stays; listed squares stay put
//   mirror             each white piece (not the king) trades squares with
//                      the black piece (not the king) on the square
//                      symmetric about the board's centre
// The effect shows the result, never the notation.

String _sq(int file, int rank) => '${'abcdefgh'[file]}${rank + 1}';
int _file(String q) => q.codeUnitAt(0) - 97;
int _rank(String q) => q.codeUnitAt(1) - 49;

/// [board] after [ops]; throws [FormatException] on an op it does not know.
Map<String, String> applyOps(Map<String, String> board, List<String> ops) {
  final b = Map<String, String>.of(board);
  for (final op in ops) {
    if (op == 'mirror') {
      final before = Map<String, String>.of(b);
      final done = <String>{};
      for (final e in before.entries) {
        final p = e.value;
        if (p == 'K' || p != p.toUpperCase() || done.contains(e.key)) continue;
        final s = _sq(7 - _file(e.key), 7 - _rank(e.key));
        final t = before[s];
        if (t == null || t == 'k' || t != t.toLowerCase()) continue;
        b[e.key] = t;
        b[s] = p;
        done.addAll([e.key, s]);
      }
    } else if (op.startsWith('gale:')) {
      final parts = op.split(':');
      final rank = int.parse(parts[1]) - 1;
      final d = parts[2] == 'right' ? 1 : (parts[2] == 'left' ? -1 : 0);
      if (d == 0) throw FormatException('gale direction', op);
      final stay = parts.skip(3).toSet();
      final files = [
        for (var f = 0; f < 8; f++)
          if (b.containsKey(_sq(f, rank))) f,
      ];
      if (d == 1) files.sort((x, y) => y - x);
      for (final f in files) {
        final q = _sq(f, rank);
        if (b[q]!.toLowerCase() == 'k' || stay.contains(q)) continue;
        final t = f + d;
        final p = b.remove(q)!;
        if (t < 0 || t > 7) continue;
        if (b.containsKey(_sq(t, rank))) {
          b[q] = p;
        } else {
          b[_sq(t, rank)] = p;
        }
      }
    } else if (op.startsWith('rot:')) {
      final f = _file(op.substring(4)), r = _rank(op.substring(4));
      final ring = [_sq(f, r), _sq(f, r + 1), _sq(f + 1, r + 1), _sq(f + 1, r)];
      final ps = [for (final q in ring) b.remove(q)];
      for (var i = 0; i < 4; i++) {
        if (ps[i] != null) b[ring[(i + 1) % 4]] = ps[i]!;
      }
    } else if (op.contains('<>')) {
      final [a, c] = op.split('<>');
      final pa = b.remove(a), pc = b.remove(c);
      if (pa != null) b[c] = pa;
      if (pc != null) b[a] = pc;
    } else if (op.startsWith('x') && op.length == 3) {
      b.remove(op.substring(1));
    } else if ((op.startsWith('+') || op.startsWith('=')) && op.length == 4) {
      b[op.substring(2)] = op[1];
    } else if (RegExp(r'^[a-h][1-8]-[a-h][1-8]$').hasMatch(op)) {
      final p = b.remove(op.substring(0, 2));
      if (p == null) throw FormatException('no piece to move', op);
      b[op.substring(3)] = p;
    } else {
      throw FormatException('unknown op', op);
    }
  }
  return b;
}
