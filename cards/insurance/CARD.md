# Insurance (Seguro) — card id `insurance`

> Lose a piece, collect the policy: two cards.

## 1. Name
Portuguese: **Seguro**. English: **Insurance**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down. When one of your pieces other than a pawn is captured, you draw 2 cards.*

- Trigger: the capture of one of your knights, bishops, rooks or queens (by a move; by a card too *(to be confirmed)*).
- Effect: you draw two cards. Spent after it pays once *(to be confirmed)*.
- A pawn's capture does not trigger it.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Pays out** (`triggered`): your piece is captured; two cards come.
  Before: the capture landing. After: the capture made; two cards in your hand.
- **Armed** (`armed`): the card goes face down.
  Before: your move. After: a face-down card set.
- **Rival view** (`rival`): the payout from the rival's side.
  Before: as in Pays out. After: as in Pays out.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 Ra8xa1 takes the rook in the corner [edge]; P2 Bb4xd2+ takes the knight beside the king [king_adjacent]
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Umbrella.** As your piece falls, an umbrella opens above the square and two cards fall from it like rain into your hand. Climax: the umbrella snapping open, over a square wide. Sound: a snap, soft rain.
2. **Piggy bank.** A piggy bank appears and breaks into two cards. Sound: ceramic crack, a jingle.
3. **Safety net.** A net catches the falling piece's shadow and springs two cards up. Sound: a springy twang.

Closest reference in kind: Chinelada (objects in flight).
Avoid: a stamped word.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `umbrella`: an open umbrella (1.2)
- `piggy_bank`: a piggy bank (0.8)
- `card_back`: a card back (0.6 x 0.9)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The capture plays first; the payout follows from the capture square to your hand.
- [ ] Two cards arrive, counted.
- [ ] Videos: `dart run tool/capture.dart insurance` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart insurance slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
