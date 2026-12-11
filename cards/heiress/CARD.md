# The Heiress (A Herdeira) — card id `heiress`

> When the queen falls, her chosen heir takes the crown.

## 1. Name
Portuguese: **A Herdeira**. English: **The Heiress**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your pawns. If your queen is captured or removed while that pawn is on the board, the pawn becomes a queen on its own square.*

- Trigger: your queen leaves the board by capture or by an enemy card while the equipped pawn is on the board.
- Effect: the pawn turns into a queen on its square, once; then the equipment is spent.
- If you have more than one queen, any of them falling triggers it *(to be confirmed)*.
- The new queen may give check from its square *(to be confirmed)*.
- If the pawn is captured first, the equipment is lost; if it promotes normally, the equipment is spent *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Crowned** (`crowned`): the queen falls and the heir becomes queen.
  Before: the queen being captured; the heir pawn. After: a new queen on the heir's square.
- **Equipped** (`equipped`): the pawn is chosen as heir.
  Before: an ordinary pawn. After: the heir pawn (one drawn piece).
- **Rival view** (`rival`): the crowning from the rival's side.
  Before: as in Crowned. After: as in Crowned.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `crowned`: P1 Ra8xa5 takes the queen; the h3 heir is crowned [edge]; P2 Bb6xd4 takes the queen; the g2 heir beside the king is crowned [king_adjacent]
- `equipped`: from `crowned`: the boards before its action, unchanged.
- `rival`: from `crowned`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Crown passed on.** As the queen falls, her crown flies off, arcs across the board and lands on the heir; the pawn grows into a queen (one drawn piece, a smooth change of silhouette) with a sweep of a royal cape. Climax: the crown's landing ring of light, 1.5 squares. Sound: a falling chime, a short fanfare.
2. **Coronation.** Petals rain on the heir's square; a sceptre rises in its hand as it grows. Sound: a choir chord.
3. **Torch.** A flame leaves the fallen queen and runs to the heir, who rises in its light. Sound: a rushing flame.

Closest reference in kind: Chinelada (an object thrown along an arc, followed by the camera).
Avoid: a crown laid over a pawn: the new queen is one drawn piece.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `crown`: the queen's crown (0.5)
- `heir_pawn`: a pawn with a small tiara, one drawn piece (1 x 1)
- `cape_swirl`: a cape sweep (1.2)
- `light_ring`: a ring of light (1.5)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The crown travels from the fallen queen's square to the heir.
- [ ] The heir changes into a queen as one piece.
- [ ] Videos: `dart run tool/capture.dart heiress` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart heiress slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
