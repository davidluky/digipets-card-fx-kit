# Gag (Mordaça) — card id `gag`

> One kind of enemy piece is gagged: no biting this turn.

## 1. Name
Portuguese: **Mordaça**. English: **Gag**. When it is played: **With your move (the card comes together with an ordinary move)**.

## 2. The rule
Card text: *With your move, choose a type of enemy piece: knight, bishop, rook or queen. On the rival's next turn, pieces of that type cannot capture.*

- Choose: knight, bishop, rook or queen.
- Changes: on his next turn his pieces of that type may move but not capture.
- They still give check *(to be confirmed)*; if his king is in check and the only answer is a capture by a gagged piece, it is mate *(to be confirmed)*.
- Lasts: one rival turn.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): your move is made and the gags fly.
  Before: his pieces. After: every piece of the chosen type gagged.
- **Gagged turn (rival view)** (`gagged`): the rival moves without capturing with that type.
  Before: the gagged pieces. After: a quiet move.
- **Gags off** (`expires`): the gags fall.
  Before: gagged. After: free.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 knights gagged: the c3 knight cannot take a2 [edge,king_adjacent]; P2 bishops gagged: the h3 bishop cannot take g2 beside the king [edge,king_adjacent]
- `gagged`: P1 Nc3-d5 [-]; P2 Bh3-f5 [edge]
- `expires`: from `gagged`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Cloth gag.** A strip of cloth flies from your moved piece to each gagged piece and knots around its head (drawn as part of the piece); they shake and mumble. Climax: all the knots pulled tight at once with a puff. Sound: cloth whips, muffled hums.
2. **Muzzle.** Leather muzzles clasp shut on the chosen pieces. Sound: buckles.
3. **Zipper.** A zipper runs across each chosen piece's face and closes. Sound: zips in sequence.

Closest reference in kind: Tempo Parado (the whole board reacts).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `cloth_strip`: a flying strip of cloth (1 x 0.2)
- `knot`: a knot (0.2)
- `gagged_piece`: knight, bishop, rook, queen each drawn gagged, one piece (1 x 1.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The cloth comes from the piece you moved.
- [ ] Gagged pieces are readable all turn.
- [ ] Videos: `dart run tool/capture.dart gag` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart gag timestop`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
