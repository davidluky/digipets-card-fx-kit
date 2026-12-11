# Smoke Grenade (Granada de Fumaça) — card id `smoke`

> Smoke rolls over the rival's half: he no longer sees where your pieces stand.

## 1. Name
Portuguese: **Granada de Fumaça**. English: **Smoke Grenade**. When it is played: **Instead of your move *(to be confirmed: the idea does not say when it is played)***.

## 2. The rule
Card text: *Throw smoke over the rival's half of the board. For a number of turns still to be set, he does not see your pieces in his half: he sees the squares, not what stands on them. If one of his pieces touches one of your hidden pieces, he loses his piece and the smoke clears.*

- Area: the rival's half (ranks 5 to 8 when you play White). Your pieces there are hidden from him; he still sees the squares and his own pieces. You see everything through a thin haze.
- Duration: a number of turns not set yet *(to be confirmed)*; the effect does not depend on it.
- Touch: if one of his moves ends on, or passes through, a square holding one of your hidden pieces, his moving piece leaves the board, yours stays, and the smoke clears for good *(to be confirmed: the exact meaning of 'touch')*.
- His king never leaves the board: a king that touches a hidden piece goes back and the smoke clears *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Thrown** (`thrown`): one of your pieces lobs the grenade into his half and the smoke rolls out.
  Before: a clear board. After: smoke over his half.
- **Smoke (rival view)** (`fog`): the rival plays in the smoke.
  Before: smoke. After: smoke.
- **Bump** (`bump`): his piece runs into a hidden piece: it is lost and the smoke clears.
  Before: his piece moving into the smoke. After: his piece gone; the board clear.
- **Clears** (`clears`): the turns run out and the smoke lifts.
  Before: smoke. After: clear.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `thrown`: P1 smoke over ranks 5-8; a knight hidden on h6 (edge) [edge]; P2 smoke over ranks 5-8; a knight hidden on g6 by the black king [-]
- `fog`: from `thrown`: the boards after its action, unchanged in the rival view.
- `bump`: P1 Rh8 runs down the h-file into the hidden h6 knight [edge]; P2 Bf7-g6 lands on the hidden knight beside the black king [king_adjacent]
- `clears`: from `thrown`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Smoke grenade.** One of your pieces pulls a pin and lobs a grenade in an arc into the rival's half; it bounces once, hisses, and grey-violet smoke rolls out in billows that fill the half; your pieces there fade. At a bump, a cough of smoke bursts from the square, his piece tumbles out, and the smoke is drawn away in a swirl. Climax: the smoke wall rising four squares wide. Sound: a pin ping, a bounce, a long hiss; a muffled thump at the bump.
2. **Sea fog.** Fog rolls in from the top edge with a foghorn and settles over his half. Sound: foghorn, lapping water.
3. **Ink cloud.** An ink cloud spreads like an octopus's, dark and soft. Sound: a deep bloop.

Closest reference in kind: Tempo Parado (half the board changes) and Chinelada (a thrown object).
Avoid: hiding his own pieces or the squares; only your pieces in his half disappear for him.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `grenade`: a smoke grenade (0.4)
- `pin_ring`: the pin (0.15)
- `smoke_billow`: smoke billows (1.5-3)
- `haze_overlay`: a half-board haze (8 x 4)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The grenade comes from one of your pieces.
- [ ] In the rival view your hidden pieces are invisible while the squares stay readable; in the player view they show through a haze.
- [ ] Videos: `dart run tool/capture.dart smoke` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart smoke slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
