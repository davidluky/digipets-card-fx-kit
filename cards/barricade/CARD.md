# Barricade (Barricada) — card id `barricade`

> Check from afar? A pawn of yours throws itself into the line.

## 1. Name
Portuguese: **Barricada**. English: **Barricade**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down. When a rival move gives check to your king, except by a knight, a pawn of yours appears, where you choose, on an empty square between the checking piece and your king, and blocks the check.*

- Trigger: a rival move after which your king is in check from a rook, bishop or queen with at least one empty square between them. A knight's or pawn's check, or one with no square between, cannot be blocked: nothing happens and the card stays armed *(to be confirmed)*.
- Choose: one empty square between the checking piece and your king, not on the first or last rank (pawns never stand there). A new pawn of yours appears there.
- Double check cannot be blocked: nothing happens *(to be confirmed)*. With eight pawns already, nothing happens *(to be confirmed)*.
- Spent after it fires.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): the check lands and a pawn blocks it.
  Before: the checking piece arriving. After: a new pawn of yours on the line; no check.
- **Armed** (`armed`): the card goes face down.
  Before: your move. After: a face-down card set.
- **Rival view** (`rival`): the block from the rival's side.
  Before: as in Triggered. After: as in Triggered.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 bishop checks from c5; the pawn appears on f2, beside the king [king_adjacent]; P2 rook checks down the a-file; the pawn appears on a3 [edge,king_adjacent]; P3 check along rank 1: no square allowed, nothing happens [edge]
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Sandbags.** A pawn runs in from beside your king carrying a sandbag, drops into the chosen square as sandbags stack around it; the check's line of fire slams into the wall and sparks. Climax: the line hitting the wall with a burst of sand over a square wide. Sound: running steps, a heavy bag thud, a ricochet.
2. **Rising wall.** Stones rise from the square around the pawn, who climbs up with them. Sound: grinding stone.
3. **Rope slide.** The pawn slides in on a rope from your back rank and plants itself. Sound: a zip, a stamp.

Closest reference in kind: Lança (a short dash) and Rocky (an impact).
Avoid: a pawn that pops in from nowhere: it comes from your side.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `sandbag`: a sandbag (0.4 x 0.3)
- `sand_burst`: sand spray (1.2)
- `check_line`: the line of the check (up to 7 x 0.1)
- `stone_block`: a stone block (0.4)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The check line is shown first, then blocked at the chosen square.
- [ ] The new pawn arrives from your side of the board with a body motion.
- [ ] Videos: `dart run tool/capture.dart barricade` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart barricade lance`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
