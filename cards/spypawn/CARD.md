# Spy Pawn (Peão Espião) — card id `spypawn`

> A pawn with a periscope: while it stands, you see the rival's cards.

## 1. Name
Portuguese: **Peão Espião**. English: **Spy Pawn**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your pawns. While it is on the board, you can see the rival's hand. If the pawn leaves the board, the spying ends.*

- Changes: the faces of the rival's cards are visible to you while the pawn stands.
- Ends: when the pawn leaves the board (captured or removed), or promotes *(to be confirmed)*.
- The rival sees that one of your pawns is a spy *(to be confirmed)*.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Caught** (`ended`): the spy pawn is captured; the cards turn back.
  Before: the spy pawn. After: the capturer on its square; the rival's cards face down again.
- **Equipped** (`equipped`): the pawn becomes a spy and the rival's cards turn face up for you.
  Before: an ordinary pawn. After: the spy pawn; cards visible.
- **Spying (rival view)** (`spying`): the rival sees the spy at work.
  Before: the spy pawn. After: the same.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `ended`: P1 Rh8xh4 on the edge [edge]; P2 Ng4xf2 beside the white king [king_adjacent]
- `equipped`: from `ended`: the boards before its action, unchanged.
- `spying`: from `ended`: the boards before its action, unchanged in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Periscope.** The pawn is redrawn with a small periscope rising from its head (one piece); a lens flash, and the rival's cards flip to face you one after another. On capture the periscope snaps and the cards flip back. Climax: the lens flash with a beam reaching the rival's hand. Sound: a periscope squeak, card flips.
2. **Trench coat.** The pawn wears a hat and coat; it lowers a newspaper with eye holes. Sound: paper rustle.
3. **Radio antenna.** A tiny antenna rises and beeps; the cards light up. Sound: radio blips.

Closest reference in kind: Tempo Parado (the scene reacts) for the reveal.
Avoid: a spyglass (the game already has a Spyglass card).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `spy_pawn`: a pawn with a periscope, one drawn piece (1 x 1.4)
- `lens_flash`: a lens flash (0.8)
- `card_face_generic`: a generic card face (0.6 x 0.9)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The reveal travels from the pawn to the rival's hand.
- [ ] On capture the reveal visibly ends.
- [ ] Videos: `dart run tool/capture.dart spypawn` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart spypawn timestop`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
