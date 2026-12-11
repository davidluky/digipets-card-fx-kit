# Toll Gate (Pedágio) — card id `tollgate`

> The rival's next capture has to pay a toll: one card from his hand.

## 1. Name
Portuguese: **Pedágio**. English: **Toll Gate**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down with your move. On the rival's next capture, he gives you one card from his hand, chosen by you. If he has no cards, nothing happens.*

- Trigger: the rival's next capturing move. A capture made by a card does not count *(to be confirmed)*.
- Choose: one card of his hand; it leaves his hand and enters yours. You pick among his cards face down *(to be confirmed: face up or face down)*.
- If his hand is empty, nothing happens and the trap is spent *(to be confirmed)*.
- The capture itself stands; this card changes nothing on the board. Spent after it fires.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): the rival captures; the toll closes; a card goes from his hand to yours.
  Before: his capture landing. After: the capture made; his hand one card shorter, yours one card longer.
- **Empty hand** (`empty`): the trap fires but the rival has no card: the gate closes on nothing (short).
  Before: as in Triggered. After: the capture made; no card moves.
- **Armed** (`armed`): earlier, the card goes face down with your move.
  Before: your move. After: a face-down card set.
- **Rival view** (`rival`): the rival sees the toll and his card leaving.
  Before: as in Triggered. After: as in Triggered.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 rook takes a2 at the edge [edge]; P2 bishop takes d2 with check next to the white king [king_adjacent]
- `empty`: from `triggered`: the same positions and actions, replayed.
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Toll booth.** A striped boom barrier drops across the capture square right after the capture; the capturing piece bumps it and rocks back; a card is drawn out of the rival's hand, slides into the booth's slot, the boom rises and the card flies to your hand. Climax: the boom's drop with the card in the slot. Sound: the boom's clack, a slot chime.
2. **Bridge keeper.** A chain rattles, a lantern swings over the square; a basket is lowered on a rope from your side and the rival's card drops into it before it is pulled up. Sound: chain rattle, a wooden knock.
3. **Ticket machine.** A ticket stub prints out at the capture square, the rival's card is punched like a ticket and sent to you. Sound: printer whirr, a punch.

Closest reference in kind: Chinelada (an object that travels in an arc, followed by the camera) for the card's flight.
Avoid: a card that appears in your hand without leaving his.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `boom_barrier`: a red and white boom (1.6 x 0.3)
- `toll_booth`: a small booth (1 x 1.3)
- `card_back`: the back of a card (0.6 x 0.9)
- `slot_glow`: glow of the slot (0.4)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The card travels from the rival's hand to yours with an arc and a turn; the hand counts change at the end.
- [ ] The capture plays first and is not hidden by the toll.
- [ ] Videos: `dart run tool/capture.dart tollgate` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart tollgate slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
