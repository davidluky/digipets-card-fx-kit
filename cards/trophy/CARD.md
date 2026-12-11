# Trophy (Troféu) — card id `trophy`

> Every capture by your champion wins a card.

## 1. Name
Portuguese: **Troféu**. English: **Trophy**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your pieces other than the king. Each time it captures an enemy piece, you draw 1 card.*

- Trigger: every capture made by the equipped piece (by a move; by a card too *(to be confirmed)*).
- Effect: you draw one card each time.
- Lasts: while the piece is on the board *(to be confirmed)*.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Capture** (`triggered`): the equipped piece captures; a card comes.
  Before: the capture. After: the capture made; one card drawn.
- **Equipped** (`equipped`): the piece receives the trophy.
  Before: an ordinary piece. After: the champion piece.
- **Rival view** (`rival`): the capture and reward seen by the rival.
  Before: as in Capture. After: as in Capture.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 Nb6xa8 in the corner [edge]; P2 Qd1xd7+ beside the black king [edge,king_adjacent]
- `equipped`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Golden cup.** The piece holds a small golden cup as part of its drawing; at each capture the cup flashes, lifts over its head and a card pops out of it into your hand. Climax: the raised cup's shine, over a square wide. Sound: a bright chime, a short cheer.
2. **Medal.** A medal swings onto the piece at each capture. Sound: a ribbon flap, a ding.
3. **Notches.** A notch is carved into the piece's base at each capture; a card slips out. Sound: a chisel tap.

Closest reference in kind: Rocky (a short, punchy moment).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `cup_piece`: each piece type drawn with a small cup (1 x 1.2)
- `cup_shine`: a shine (1)
- `card_back`: a card back (0.6 x 0.9)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The capture plays first, then the reward.
- [ ] The card flies from the piece to your hand.
- [ ] Videos: `dart run tool/capture.dart trophy` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart trophy rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
