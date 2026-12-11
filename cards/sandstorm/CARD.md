# Sandstorm (Tempestade de Areia) — card id `sandstorm`

> A desert wind rolls down one diagonal and buries it in sand: nothing can travel along it.

## 1. Name
Portuguese: **Tempestade de Areia**. English: **Sandstorm**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, choose a whole diagonal. For two of your turns, no piece may move or capture along it, except knights. Pieces already standing on it stay where they are.*

- Choose: one diagonal of the board from edge to edge, of two squares or more *(to be confirmed)*. Kings may stand on it.
- Changes: no piece of either colour may step from one square of the diagonal to the next one along it (bishops, queens, kings, pawns capturing diagonally). Knights jump and are not affected. Entering the diagonal from off the line, or leaving it, is allowed.
- A piece standing on the diagonal stays and may still leave it in any other direction.
- Check: a bishop or queen cannot attack along the buried diagonal, so it gives no check along it while the sand lies there *(to be confirmed)*. The card never captures or removes anything.
- Lasts: until the end of your second turn after this one; then the sand settles and the diagonal opens *(to be confirmed: the exact turn)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): you choose the diagonal and the storm arrives.
  Before: an ordinary board; your chosen diagonal. After: sand lies along the whole diagonal; every piece is still on its square.
- **Active (rival view)** (`active`): on the turns while the sand lies; seen from the rival's side.
  Before: sand on the diagonal. After: the same; the sand is quiet and the pieces stay readable.
- **Expires** (`expires`): the storm ends and the sand settles or blows away.
  Before: sand on the diagonal. After: a clean board.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 long diagonal a1-h8, black king g8 beside it [edge,king_adjacent]; P2 diagonal a4-e8 with the black king on e8 and a white queen on a4 [edge,king_adjacent]; P3 diagonal a8-h1 between two bishops facing each other [edge,king_adjacent]
- `active`: from `played`: the boards after its action, unchanged in the rival view.
- `expires`: from `played`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Dune wave.** A wall of sand rises in the corner where the diagonal starts, rolls along it like a breaking wave and crashes at the far edge into a fan of sand over two squares wide; ripples stay on each square. Sound: rising wind, a heavy whump on the crash, trickling grains.
2. **Dust devil.** A whirlwind forms at one end, spins along the diagonal gathering grains, and at the far end collapses into a ridge of small dunes along the whole line. Sound: a whistle that rises in pitch, then a soft collapse.
3. **Desert sun.** The board warms to amber, heat shimmer bends the line, then a curtain of sand crosses it; pieces on the line lean away from the wind and settle. Sound: a low drone, a gust, grains on wood.

Closest reference in kind: Relâmpago (travel along a line across the board); Tempo Parado for a board-wide colour change.
Avoid: a texture that pops on; the sand arrives from one end and travels.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `sand_wave`: a breaking wave of sand (1.5 x 1.2)
- `dune_ripple`: ripples laid on one square (1 x 1)
- `dust_puff`: a puff of dust (0.6)
- `whirlwind`: a dust devil (1 x 2)
- `sand_grain`: grain particles (0.05-0.1)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The buried diagonal stays readable as blocked in an idle loop that never hides the pieces on it.
- [ ] Pieces on the diagonal react to the wind (lean, settle) and end exactly on their squares.
- [ ] Videos: `dart run tool/capture.dart sandstorm` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart sandstorm lightning`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
