# Interchange (Intercâmbio) — card id `interchange`

> Two pieces of the same kind go on exchange: each travels to the other's home.

## 1. Name
Portuguese: **Intercâmbio**. English: **Interchange**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, one of your pieces and an enemy piece of the same type trade places: pawn with pawn, knight with knight, bishop with bishop, or rook with rook.*

- Choose: one of your pawns, knights, bishops or rooks and an enemy piece of the same type.
- Changes: they trade squares at the same time; nothing is captured.
- Both kings must be out of check afterwards and the trade may not give check *(to be confirmed)*, as on this kit's Barter card.
- Pawns keep moving in their colour's direction from the new square.
- This kit's Barter card has an almost identical rule: the two effects must look different.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the two pieces travel to each other's squares.
  Before: the two pieces. After: each on the other's square.
- **Rival view** (`rival`): the trade from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 pawns a3 and h6 trade (edges) [edge]; P2 rooks d1 and f7 trade beside the black king [edge,king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Exchange students.** Each piece picks up a small suitcase; they fly in two arcs that cross over the middle of the board with little trails, and land on each other's squares; climax: the crossing point with a burst of two flags swapping colours, over a square wide. Sound: a whoosh pair, a bright chime.
2. **Railway points.** A rail line draws itself between the squares, the points switch with a clack, and two trolleys carry the pieces past each other. Sound: rail clatter, a bell.
3. **Swing ropes.** Two ropes drop from above; the pieces swing across and let go over each other's squares. Sound: rope creak, a landing thump.

Closest reference in kind: Carrossel (pieces relocating inside their own theme).
Avoid: the market and scale look of Barter.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `suitcase`: a small suitcase (0.4)
- `flag_pair`: two small flags (0.5)
- `rail_segment`: a rail piece (1 x 0.3)
- `trolley`: a small trolley (0.8)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] Both pieces travel on arcs and cross at one marked instant.
- [ ] Clearly different from Barter.
- [ ] Videos: `dart run tool/capture.dart interchange` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart interchange carousel`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
