# Eye for an Eye (Olho por Olho) — card id `eyeforeye`

> Take one of mine and lose your own of the same kind.

## 1. Name
Portuguese: **Olho por Olho**. English: **Eye for an Eye**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down. When a rival move captures one of your pieces, he loses his own piece of the same type that is most advanced. If he has no such piece, the card stays armed.*

- Trigger: a rival move that captures one of your pawns, knights, bishops, rooks or queens.
- Effect: his piece of the same type that is most advanced (closest to your first rank) leaves the board. It may be the capturer itself.
- Ties: if two are equally advanced, you choose *(to be confirmed)*.
- If he has no piece of that type, nothing happens and the card stays armed. The removal may open a line to a king; it still happens *(to be confirmed)*.
- Spent after it fires.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): the capture happens, then his matching piece falls.
  Before: the capture landing. After: his most advanced piece of that type gone.
- **Armed** (`armed`): the card goes face down.
  Before: your move. After: a face-down card set.
- **Rival view** (`rival`): the rival loses his piece.
  Before: as in Triggered. After: as in Triggered.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 Qd5xa2 takes a pawn; Black loses the b4 pawn [edge]; P2 Nf6xe4 next to the black king; the capturer itself is his most advanced knight [king_adjacent]
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Scales of justice.** A great balance scale descends over the board: your fallen piece drops onto one pan, the other pan swings down onto his matching piece, which is flung off the board. Climax: the pan's strike with a flash two squares wide. Sound: chains, a heavy clang.
2. **The ghost walks.** Your captured piece's ghost rises from the capture square, crosses the board to his matching piece, touches it, and both fade. Sound: a low breath, a soft toll.
3. **Pendulum.** A pendulum swings from the capture square to the target and knocks it off. Sound: a long swish, a knock.

Closest reference in kind: Relâmpago (a link across the board from one square to another).
Avoid: mirror imagery (this kit's Broken Mirror).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `balance_scale_big`: a great scale (2 x 2)
- `ghost_piece`: translucent piece silhouettes per type (1 x 1.2)
- `chain`: a chain (0.2 x 1)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The link starts at the capture square and ends at the piece that falls.
- [ ] When the capturer itself falls, the effect still reads as cause and consequence.
- [ ] Videos: `dart run tool/capture.dart eyeforeye` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart eyeforeye lightning`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
