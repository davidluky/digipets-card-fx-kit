# Banana Peel (Casca de Banana) — card id `bananapeel`

> A hidden banana peel: the enemy piece slips and stops halfway.

## 1. Name
Portuguese: **Casca de Banana**. English: **Banana Peel**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Hide it face down on an empty square. An enemy rook, bishop or queen that passes over it slips and stops right there, without finishing its move.*

- Choose: one empty square; the rival does not see it.
- Trigger: an enemy rook, bishop or queen whose move passes over the square. It was also approved for any piece *(to be confirmed: then a pawn's two-square step slips too, and a knight, which jumps, slips only by landing on it)*. The king never slips *(to be confirmed)*.
- Effect: the piece stops on the peel; the rest of the move, and any capture at its end, does not happen; the turn ends.
- If stopping there would leave the rival's own king in check, the peel does not trigger *(to be confirmed)*. A stop that gives check stands.
- Spent after one slip.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Slip** (`slip`): an enemy piece runs over the peel and slips.
  Before: the piece starting a long move. After: the piece stopped on the peel square.
- **Hidden** (`hidden`): the peel is set; only you see it.
  Before: an empty square. After: a peel visible in the player view only.
- **Rival view** (`rival`): the slip from the rival's side.
  Before: as in Slip. After: as in Slip.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `slip`: P1 rook heading for a2 slips on a4 [edge]; P2 queen heading for e1 slips on f2, beside the white king [edge,king_adjacent]
- `hidden`: from `slip`: the boards before its action, unchanged.
- `rival`: from `slip`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Cartoon slip.** The piece steps on the peel, its base shoots forward, it tips back, turns once in the air and lands upright on the peel square with a wobble while the peel spins away off the board. Climax: the airborne turn with the peel flying. Sound: a squeak, a whoosh, a thud.
2. **Tossed peel.** When the trap is set, one of your pawns tosses the peel onto the square (thrown from a piece); at the slip, the piece skids in a long curve. Sound: a toss, a long skid.
3. **Monkey's prank.** A monkey drops the peel from the board's edge and laughs silently as the piece slips. Sound: a monkey chatter.

Closest reference in kind: Rocky (a body reaction).
Avoid: stars and comic words.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `banana_peel`: a banana peel (0.6)
- `skid_marks`: skid marks (1 x 0.3)
- `monkey`: a small monkey (0.8)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The piece really starts the long move and stops exactly on the peel square.
- [ ] The peel is invisible in the rival view until it fires.
- [ ] Videos: `dart run tool/capture.dart bananapeel` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart bananapeel rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
