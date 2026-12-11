# Guard Dog (Cão Bravo) — card id `guarddog`

> A guard dog sits by your piece: no enemy may stop next to it, except to take it.

## 1. Name
Portuguese: **Cão Bravo**. English: **Guard Dog**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your pieces other than the king. No enemy piece, except the king, may end a move touching it, unless it captures it.*

- Choose: one of your pieces, not the king.
- Changes: enemy pieces (not the king) cannot end a move on any of the 8 squares around it; capturing the guarded piece is allowed; passing through those squares is allowed.
- An enemy piece already touching it when the dog arrives may stay *(to be confirmed)*. The enemy king is not affected.
- Lasts: while the piece is on the board *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Captured** (`captured`): the guarded piece is captured; the dog runs off.
  Before: the guarded piece. After: the capturer on its square.
- **Equipped** (`equipped`): the dog arrives by the piece.
  Before: the piece alone. After: the piece with its dog; the 8 squares around it guarded.
- **Warning (rival view)** (`warned`): the rival looks at a square next to the guarded piece: the dog growls.
  Before: calm. After: calm again.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `captured`: P1 Ra8xa4 on the edge [edge]; P2 Qf6xf3+ beside the white king [king_adjacent]
- `equipped`: from `captured`: the boards before its action, unchanged.
- `warned`: from `captured`: the boards before its action, unchanged in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Bulldog.** A bulldog on a short chain sits at the piece's base (a creature beside the piece, not drawn over it); when an enemy approaches it lunges to the end of its chain with a bark ring 1.5 squares wide; on capture it flees off the board, tail down. Sound: a growl, a bark.
2. **Beware sign.** A small sign and a low fence of light around the 8 squares; the fence flashes when approached. Sound: a buzz.
3. **Wolf.** A wolf sits beside the piece and howls; paw prints mark the guarded squares. Sound: a howl.

Closest reference in kind: Rocky (a quick lunge and a reaction).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `bulldog`: a bulldog sitting, lunging, fleeing (0.7 x 0.7)
- `dog_chain`: a short chain (0.5)
- `paw_print`: a paw print (0.2)
- `bark_ring`: a bark shock ring (1.5)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The guarded zone is readable in the rival view without hiding pieces.
- [ ] The dog stays beside the piece, never over it.
- [ ] Videos: `dart run tool/capture.dart guarddog` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart guarddog rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
