# Nap (Soneca) — card id `nap`

> Your army takes a nap and wakes up with a new card.

## 1. Name
Portuguese: **Soneca**. English: **Nap**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, you move no piece: you pass your turn and draw a card. It cannot be played with your king in check.*

- When: on your turn, only if your king is not in check.
- Changes: no piece moves; you draw one card; the turn passes.
- The game's usual hand limit applies to the drawn card *(to be confirmed)*.
- Lasts: instant.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): your side dozes and a card arrives.
  Before: your army awake. After: the same board; one more card in your hand.
- **Rival view** (`rival`): the rival sees your side nap.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 quiet backdrop [-]; P2 crowded backdrop [-]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Lullaby night.** Your half of the board dims to moonlight; your pieces sway and settle as if dozing; a crescent moon rises behind your back rank and a card drifts down from it like a leaf into your hand (the climax, a soft glow over a square wide); morning light returns. Sound: a music box.
2. **Hammock.** A hammock swings between two of your pieces; a card falls out of it into your hand. Sound: creak, a yawn-like horn.
3. **Alarm clock.** An alarm clock at your side rings; your pieces jolt awake as a card pops from it. Sound: tick, ring.

Closest reference in kind: Tempo Parado (the whole board reacts).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `crescent_moon`: a crescent moon (1.5)
- `card_back`: a card back (0.6 x 0.9)
- `sparkle`: a soft sparkle (0.2)
- `hammock`: a hammock (2 x 0.6)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The drawn card travels into your hand and the hand count changes at the end.
- [ ] No piece leaves its square.
- [ ] Videos: `dart run tool/capture.dart nap` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart nap timestop`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
