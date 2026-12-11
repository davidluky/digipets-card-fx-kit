# Backpack (Mochila) — card id `backpack`

> One of your pieces carries a spare card in a backpack, but whoever catches it keeps the card.

## 1. Name
Portuguese: **Mochila**. English: **Backpack**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your pieces other than the king and store in it one card from your hand: it does not count toward your hand limit and can still be played. If the piece is captured, the card goes to the rival.*

- Choose: one of your pieces (not the king) and one card of your hand.
- The stored card is out of your hand count and can be played from the backpack as usual; the backpack is then empty *(to be confirmed: can it be refilled?)*.
- If the piece is captured, the stored card goes to the rival's hand. If it is removed by a card, the card goes to the rival too *(to be confirmed)*.
- The rival sees that a card is stored, not which *(to be confirmed)*.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Captured** (`captured`): the piece is captured and its card goes to the rival.
  Before: the piece with its backpack. After: the capturer on the square; the card in the rival's hand.
- **Packed** (`packed`): a card of your hand goes into the piece's backpack.
  Before: an ordinary piece; the card in your hand. After: the piece with a backpack (one drawn piece); your hand one card shorter.
- **Played from the pack** (`unpacked`): you play the stored card out of the backpack.
  Before: the full backpack. After: the backpack empty.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `captured`: P1 Ra8xa5 takes the backpack knight [edge]; P2 Qb5xe2+ takes the backpack bishop beside the king [king_adjacent]
- `packed`: from `captured`: the boards before its action, unchanged.
- `unpacked`: from `captured`: the boards before its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **School backpack.** A small backpack is part of the piece's drawing; the card is zipped in. On capture the bag tears open, the card flutters out, turns over the board and flies to the rival's hand. Climax: the bag bursting with the card spinning out. Sound: a zipper, a rip, a flutter.
2. **Saddlebag.** A leather satchel strapped to the piece; the card is buckled in; on capture the buckle snaps. Sound: buckle clicks.
3. **Message bottle.** A corked bottle carried by the piece; on capture it breaks and the rolled card unrolls into the rival's hand. Sound: glass clink, cork pop.

Closest reference in kind: Chinelada (an object in flight followed by the camera).
Avoid: a bag icon over the piece: the piece and its backpack are one drawing.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `backpack_piece`: pawn, knight, bishop, rook and queen each drawn with a backpack (1 x 1.2)
- `card_back`: a card back (0.6 x 0.9)
- `zipper_flash`: a zipper glint (0.3)
- `fabric_tear`: torn cloth bits (0.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The card leaves the captured piece's square and lands in the rival's hand.
- [ ] Packing shows the card going from your hand into the piece.
- [ ] Videos: `dart run tool/capture.dart backpack` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart backpack slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
