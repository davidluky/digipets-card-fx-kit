# Skewer (Espeto) — card id `skewer`

> One thrust, two pieces: your rook or bishop takes the one behind as well.

## 1. Name
Portuguese: **Espeto**. English: **Skewer**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your rooks or bishops. When it captures, the enemy piece on the square right behind, on the same line, is also captured. Never the king.*

- Trigger: each capture this piece makes by a move *(to be confirmed: every capture or only the first)*.
- Behind: the next square beyond the captured piece, on the line of the move. An enemy piece there, other than the king, is captured too. Empty square, own piece, king or the board's edge: nothing more.
- The rook or bishop stays on the square of the first capture.
- Lasts: while the piece is on the board *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Double capture** (`triggered`): the piece captures and the one behind falls too.
  Before: two enemy pieces in line. After: both gone; the piece on the first square.
- **Equipped** (`equipped`): the piece receives the skewer.
  Before: an ordinary rook or bishop. After: the same piece, armed.
- **Rival view** (`rival`): the double capture from the rival's side.
  Before: as in Double capture. After: as in Double capture.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 Ra1xa6 and the a7 pawn behind [edge]; P2 Rd1xd7 and the queen on d8, beside the king [edge,king_adjacent]; P3 Bc4xf7+ with the king behind: nothing more [king_adjacent]
- `equipped`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Churrasco skewer.** A long steel skewer is part of the equipped piece; on the capture it thrusts forward, passes through the first piece and the one behind; both are lifted on the skewer, sizzle with embers and drop off the board. Climax: the two pieces on the skewer in silhouette against a flash. Sound: a metal slide, a sizzle.
2. **Harpoon.** The piece fires a harpoon on a rope through the first target into the second, then hauls both off. Sound: a thunk, a rope whizz.
3. **Javelin.** The piece hurls a javelin ahead of its dash; it passes through both targets. Sound: a whistle, two thuds.

Closest reference in kind: Lança (a short dash) and Relâmpago (a chain of hits).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `skewer_rod`: a long steel skewer (2 x 0.15)
- `harpoon_tip`: a harpoon head (0.4)
- `ember`: ember sparks (0.1)
- `skewer_piece`: the rook or bishop with the skewer, one drawn piece (1 x 1.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The second capture follows the first along the same line in one motion, with its own contact frame.
- [ ] With nothing behind, the first capture alone still has a climax.
- [ ] Videos: `dart run tool/capture.dart skewer` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart skewer lance`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
