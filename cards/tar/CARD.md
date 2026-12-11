# Tar (Piche) — card id `tar`

> Take one of mine and get stuck in tar.

## 1. Name
Portuguese: **Piche**. English: **Tar**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down. When an enemy piece captures one of your pieces, it is stuck and cannot move on the rival's next turn.*

- Trigger: an enemy piece captures one of yours by a move. A king that captures is not stuck *(to be confirmed)*.
- Effect: the capturer cannot move on the rival's next turn; it still attacks and gives check *(to be confirmed)*.
- Spent after it fires.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): the capturer lands in tar.
  Before: the capture. After: the capturer stuck.
- **Stuck (rival view)** (`stuck`): on the rival's turn the piece strains in the tar.
  Before: stuck. After: still stuck.
- **Freed** (`freed`): the tar dries and cracks.
  Before: stuck. After: free.
- **Armed** (`armed`): the card goes face down.
  Before: your move. After: a face-down card set.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 Rh8xh2 on the edge [edge]; P2 Bb4xd2+ beside the white king [king_adjacent]
- `stuck`: from `triggered`: the boards after its action, unchanged in the rival view.
- `freed`: from `triggered`: the boards after its action, unchanged.
- `armed`: from `triggered`: the boards before its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Tar pit.** Black tar splashes up from the captured piece's square, the capturer sinks to its ankles, bubbles pop and it strains; at the end the tar dries and cracks. Climax: the splash crown, over a square wide. Sound: a thick splash, bubbles, a crack.
2. **Glue.** Sticky strands stretch as the piece tries to move. Sound: stretchy squelches.
3. **Swamp.** The square turns to swamp, reeds rise. Sound: a gulp, frogs.

Closest reference in kind: Rocky (a body reaction).
Avoid: a web (the game already has a web card).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `tar_splash`: a tar splash (1.2)
- `tar_pool`: a tar pool (1 x 1)
- `bubble`: a tar bubble (0.15)
- `dry_cracks`: cracked dry tar (1 x 1)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The stuck state is readable during the rival's whole turn.
- [ ] The capture plays first.
- [ ] Videos: `dart run tool/capture.dart tar` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart tar rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
