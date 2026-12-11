# Anchor (Âncora) — card id `anchor`

> An anchor holds your piece: no enemy card can move it.

## 1. Name
Portuguese: **Âncora**. English: **Anchor**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your pieces other than the king. Enemy cards cannot push, pull, swap or throw this piece.*

- Changes: enemy cards that would move the piece (push, pull, swap, throw) cannot move it. Capture and removal are not covered.
- In a card that moves several pieces (this kit's Gale), the anchored piece stays and blocks like a king *(to be confirmed)*.
- Lasts: while the piece is on the board *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Holds** (`resisted`): an enemy card tries to move it and the chain holds.
  Before: the anchored piece among others. After: the others moved, the anchored piece in place.
- **Equipped** (`equipped`): the anchor drops on the piece.
  Before: the piece. After: the anchored piece.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `resisted`: P1 Black's Gale on rank 4: the anchored c4 knight holds [edge]; P2 Black's Gale on rank 2: the anchored f2 bishop holds beside the white king [edge,king_adjacent]
- `equipped`: from `resisted`: the boards before its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Ship's anchor.** An anchor drops from above onto the piece's square with its chain rattling and sinks into the board in a water ripple; the piece is drawn with an anchor emblem as one piece. When wind or a swap comes, the chain pulls taut and the piece leans but holds. Climax: the anchor's impact ripple, two squares wide. Sound: chain rattle, a deep thud, water.
2. **Roots.** Roots grow from the piece into the board and tighten. Sound: creaking wood.
3. **Lead weight.** A heavy weight lands at the base. Sound: a dull thud.

Closest reference in kind: Meteoro (an impact from above).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `anchor`: a ship's anchor (0.8 x 1)
- `anchor_chain`: a chain (0.2 x 2)
- `water_ripple`: a ripple (2)
- `anchored_piece`: pieces with an anchor emblem, one drawn piece (1 x 1.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] In Holds, the other pieces move and the anchored one visibly resists.
- [ ] The anchor comes from above, not from nowhere.
- [ ] Videos: `dart run tool/capture.dart anchor` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart anchor meteor`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
