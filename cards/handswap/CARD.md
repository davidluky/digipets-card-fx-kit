# Hand Swap (Troca de Mãos) — card id `handswap`

> Both players trade their whole hands in one throw.

## 1. Name
Portuguese: **Troca de Mãos**. English: **Hand Swap**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, you and the rival trade all the cards in your hands. Traps and equipment already set stay where they are.*

- Changes: every card in your hand goes to his and every card in his goes to yours; this card itself is spent first.
- Traps and equipment already on the board stay.
- If both hands are empty, it cannot be played *(to be confirmed)*.
- The board does not change.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): both hands fly to the other side.
  Before: two hands. After: the hands traded.
- **Rival view** (`rival`): the same from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 3 cards against 5 [-]; P2 1 card against 2 [-]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Juggler's cascade.** Both hands rise as fans; the cards fly in two crossing arcs like a juggler's cascade and land fanned in the other hand; climax: the crossing at the centre, a wheel of cards two squares wide. Sound: card riffles, a whoosh, a soft landing tap per card.
2. **Bridge shuffle.** Both hands are riffled together in a giant bridge shuffle in the middle and split back to the other sides. Sound: a long riffle, a snap.
3. **Card storm.** A small whirlwind lifts both hands, spins them and drops them on the other side. Sound: wind and flutter.

Closest reference in kind: Chinelada (objects in flight with arcs).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `card_back`: a card back (0.6 x 0.9)
- `card_fan`: a fan of cards (1.5 x 1)
- `riffle_blur`: motion blur of cards (1)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] Every card visibly travels; the counts end swapped.
- [ ] The board stays readable under the flying cards.
- [ ] Videos: `dart run tool/capture.dart handswap` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart handswap slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
