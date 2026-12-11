# King Swap (Troca de Reis) — card id `kingswap`

> The two kings trade thrones.

## 1. Name
Portuguese: **Troca de Reis**. English: **King Swap**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, the two kings trade squares, if neither ends in check. Both sides lose their castling rights.*

- Changes: the two kings trade squares; nothing else moves.
- Neither king may be in check afterwards, or the card cannot be played. It cannot be played while your king is in check *(to be confirmed)*.
- Both players lose all castling rights for the rest of the game.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the kings trade squares.
  Before: each king at home. After: each king on the other's square.
- **Rival view** (`rival`): the swap from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 kings in opposite corners [edge,king_adjacent]; P2 kings on e1 and e8 inside full back ranks; castling lost [edge,king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Royal waltz.** The two kings bow, step off their squares, meet in the centre of the board and turn once around each other in a waltz under a shower of gold flakes, then step to each other's squares. Climax: the turn at the centre with a ring of gold light two squares wide. Sound: a short waltz phrase, a gong on the turn.
2. **Royal carriages.** Two small carriages carry the kings past each other. Sound: hooves, wheels.
3. **Thrones.** Each king's throne slides out from under him and they cross. Sound: wood on stone.

Closest reference in kind: Corte do Entardecer (a cinematic moment).
Avoid: covering other pieces on the way; the kings' paths stay readable.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `gold_flake`: gold flakes (0.1)
- `gold_ring`: a ring of gold light (2)
- `carriage`: a small carriage (1 x 0.8)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The kings are the animated pieces: if the kit's generic king-square check flags this effect, say so in the pull request.
- [ ] The loss of castling is shown (both kings' home squares dim once).
- [ ] Videos: `dart run tool/capture.dart kingswap` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart kingswap sunsetcut`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
