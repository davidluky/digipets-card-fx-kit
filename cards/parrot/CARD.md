# Parrot (Papagaio) — card id `parrot`

> A parrot repeats the rival's card and brings you a copy.

## 1. Name
Portuguese: **Papagaio**. English: **Parrot**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down. When the rival plays a card that is not legendary, you get a copy of it in your hand. His card works normally.*

- Trigger: the rival plays any card that is not legendary (the rarity printed on the card).
- Effect: his card works as usual; then a copy of it enters your hand.
- Spent after it fires once *(to be confirmed)*.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): the rival plays a card; the parrot brings you a copy.
  Before: his card being played. After: his card's result on the board; a copy in your hand.
- **Armed** (`armed`): the card goes face down.
  Before: your hand. After: a face-down card set.
- **Rival view** (`rival`): the rival sees his card copied.
  Before: as in Triggered. After: as in Triggered.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 rival plays Carousel on a5-b6 (edge) [edge]; P2 rival plays Carousel on f2-g3, next to the white king [king_adjacent]
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Parrot.** A parrot flies in from your side and perches on the board's edge while the rival's card plays, cocks its head, and flies back with a copy of the card in its beak. Climax: the copy peeling off the original in a flash of green feathers. Sound: wingbeats, a squawk tuned like the rival card's first cue.
2. **Carbon copy.** A sheet of carbon paper slides under the rival's card; when he plays it, a copy is peeled off and slides to you. Sound: paper rustle.
3. **Mimic.** A colourful bird mimics the rival card's sound, and the copy forms from feathers. Sound: a mimicked cue.

Closest reference in kind: Chinelada (a flight with a camera follow).
Avoid: covering the rival card's own effect: the parrot plays around it, before and after.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `parrot`: a parrot flying and perched (1 x 1)
- `feather`: a green feather (0.2)
- `card_copy`: a card copy (0.6 x 0.9)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The rival card's effect plays untouched; the parrot acts before and after it.
- [ ] The copy travels to your hand.
- [ ] Videos: `dart run tool/capture.dart parrot` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart parrot slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
