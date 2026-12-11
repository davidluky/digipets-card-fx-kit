# Rebound (Rebote) — card id `rebound`

> The piece that checks your king bounces straight back to where it came from.

## 1. Name
Portuguese: **Rebote**. English: **Rebound**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down with your move. When an enemy piece other than the king gives check to your king, it goes back to the square it left on that move, and the check does not happen. The card is then spent.*

- Trigger: an enemy move after which the moved piece gives check to your king. A check discovered by another piece does not trigger it *(to be confirmed)*.
- Effect: the checking piece returns to its starting square and the rival's turn ends *(to be confirmed: or he moves again)*.
- If the checking move was a capture, your captured piece comes back to its square too *(to be confirmed)*.
- Cards never give check, so card plays do not trigger it. Spent after it fires.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): the checking piece bounces back.
  Before: the piece arriving with check. After: the piece back on its start square; no check.
- **Armed** (`armed`): earlier, the card goes face down with your move.
  Before: your move. After: a face-down card set.
- **Rival view** (`rival`): the bounce from the rival's side.
  Before: as in Triggered. After: as in Triggered.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 rook checks along rank 1 and bounces back to a8 [edge]; P2 knight checks from f3 and bounces back [-]; P3 bishop takes f2 with check; both come back [king_adjacent]
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Rubber wall.** An elastic membrane stretches in front of your king just before the piece arrives; the piece hits it, the membrane bulges deep and flings it back along its path, spinning, to its start. Climax: the deepest bulge with a ripple two squares wide. Sound: a stretching creak and a deep twang.
2. **Pinball bumper.** A ring bumper lights around your king; the attacker hits it and ricochets home. Sound: a bright bumper pop.
3. **Boomerang.** The piece's path bends in the air and curves back home. Sound: a rising and falling whoosh.

Closest reference in kind: Rocky (hit and body reaction) and Lança (a short dash).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `elastic_membrane`: a stretched membrane (1.5 x 1.5)
- `bumper_ring`: a pinball bumper (1.2)
- `ripple`: a ripple (2)
- `spin_lines`: motion lines (0.6)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The piece travels its real path toward the king, is stopped, and returns along the same path to its exact square.
- [ ] The king reacts (a small flinch); nothing on screen suggests the check stands.
- [ ] Videos: `dart run tool/capture.dart rebound` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart rebound rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
