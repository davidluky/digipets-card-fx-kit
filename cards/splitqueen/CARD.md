# Split Queen (Divide a Rainha) — card id `splitqueen`

> Your queen splits into three: a rook, a bishop and a knight.

## 1. Name
Portuguese: **Divide a Rainha**. English: **Split Queen**. When it is played: **Instead of your move *(to be confirmed: the idea does not say when it is played)***.

## 2. The rule
Card text: *Instead of moving, your queen leaves the board and becomes a rook, a bishop and a knight of your colour.*

- Choose: your queen *(to be confirmed: the idea does not say whose queen; the careful reading is your own)*.
- Squares: one piece stays on the queen's square and the other two appear on empty squares touching it, all chosen by you *(to be confirmed: the idea leaves the squares open)*.
- Both kings must be out of check afterwards and the new pieces may not give check *(to be confirmed)*.
- Lasts: permanent.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the queen splits into three pieces.
  Before: the queen. After: a rook, a bishop and a knight.
- **Rival view** (`rival`): the split from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 queen on a4 (edge) splits: Ra4, Bb5, Nb3 [edge]; P2 queen on d2 beside the king splits: Rd2, Bd1, Nc3 [edge,king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Prism.** A beam of light falls on the queen; she turns to crystal and splits the beam into three colours; each beam lands on a square and becomes a piece (each one drawn piece). Climax: the crystal queen bursting into three beams, three squares wide. Sound: a rising glass tone, three chimes.
2. **Cloak in three.** The queen's cloak tears into three banners that fall and fold into the three pieces. Sound: cloth tearing, three soft landings.
3. **Three sparks.** The queen spins, throws off three sparks that land and grow into the pieces. Sound: a spin whoosh, three pops.

Closest reference in kind: Corte do Entardecer (a split, a cinematic cut).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `crystal_queen`: the queen turned to crystal (1 x 1.3)
- `light_beam`: a coloured beam (0.4 x 3)
- `banner`: a falling banner (0.6 x 1)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The three new pieces come out of the queen, each travelling to its square.
- [ ] Each new piece is one drawn piece.
- [ ] Videos: `dart run tool/capture.dart splitqueen` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart splitqueen sunsetcut`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
