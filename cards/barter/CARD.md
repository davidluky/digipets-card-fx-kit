# Barter (Escambo) — card id `barter`

> Two pieces of the same kind strike a deal and trade squares.

## 1. Name
Portuguese: **Escambo**. English: **Barter**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, choose an enemy piece and one of your pieces of the same type, except king and queen. They trade squares. Both kings must be out of check after the trade.*

- Choose: two pieces of the same type (pawn, knight, bishop or rook), one of each colour.
- Changes: they trade squares at the same time; nothing is captured.
- Both kings must be out of check afterwards, so the trade cannot give check nor expose your king (a pinned piece cannot leave).
- Pawns keep moving in their own colour's direction from the new square.
- Lasts: instant. This kit's Interchange card has an almost identical rule: the two effects must look different.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the two pieces trade squares.
  Before: the two pieces on their squares. After: each on the other's square.
- **Rival view** (`rival`): the trade from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 rooks in opposite corners trade [edge]; P2 bishops trade next to the black king [king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Market barter.** A market awning unrolls over the two squares; both pieces hop to the midpoint of the line between them, where a balance scale appears; they step on the pans, the scale wobbles and levels (the climax, a warm flash over a square wide) and each hops on to the other's square. Sound: a market bell, the scale's clink.
2. **Caravan.** Two small carts drawn by the pieces cross paths in the middle and swap their loads. Sound: wheels, a bell.
3. **Handshake.** Both leap toward each other on arcs, clasp hands at the midpoint with a spark, and land on the other's square. Sound: whoosh, clap.

Closest reference in kind: Carrossel (pieces relocating inside a theme of their own).
Avoid: the look chosen for Interchange (travel, flags, luggage).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `balance_scale`: a market scale (1.2 x 1.2)
- `awning`: a striped market awning (2 x 0.6)
- `coin`: a coin particle (0.15)
- `bundle`: a cloth bundle (0.4)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] Each piece travels on an arc and they cross at one marked instant.
- [ ] The look is clearly different from Interchange.
- [ ] Videos: `dart run tool/capture.dart barter` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart barter carousel`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
