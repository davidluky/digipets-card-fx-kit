# Helicopter (Helicóptero) — card id `helicopter`

> Your rook grows rotors and flies anywhere on the board.

## 1. Name
Portuguese: **Helicóptero**. English: **Helicopter**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, one of your rooks flies to any empty square of the board. The rook may not give check when it lands, and your king must stay out of check.*

- Choose: one of your rooks and any empty square.
- The rook may not give check on landing; your king must be out of check afterwards (a pinned rook can only fly along its pin line).
- Lasts: instant.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the rook lifts off, flies and lands.
  Before: the rook at its square. After: the rook on the chosen square.
- **Rival view** (`rival`): the flight from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 a1 to h8, corner to corner [edge]; P2 b2 to d7, beside the black king without check [king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Rotor rook.** Rotor blades unfold from the rook's top (part of its drawing) and spin up; dust blows off the square, the rook lifts with a tilt, flies a curve with its shadow on the board, and lands with downwash that makes the neighbours wobble. Climax: the landing gust ring two squares wide. Sound: rotor whine rising, chopping, a soft landing thump.
2. **Hot-air balloon.** A balloon inflates above the rook and floats it over. Sound: burner roar.
3. **Jetpack.** Twin jets fire under the rook. Sound: a jet hiss.

Closest reference in kind: Chinelada (a flight with a shadow and a camera follow).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `rotor_rook`: the rook with rotor blades, one drawn piece (1.4 x 1.3)
- `rotor_blur`: spinning blade blur (1.4)
- `downwash_ring`: a landing gust ring (2)
- `dust`: dust (0.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The flight has lift-off, travel and landing beats, with the shadow tracking the rook.
- [ ] The neighbours of the landing square wobble and settle.
- [ ] Videos: `dart run tool/capture.dart helicopter` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart helicopter slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
