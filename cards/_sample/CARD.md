# Carousel (Carrossel) - the worked example, card id `carousel`

> The fair comes to the board: a 2 by 2 block turns like a merry-go-round.

## 1. Name
Portuguese: **Carrossel**. English: **Carousel**. Played instead of a move.

## 2. The rule
Choose a 2 by 2 block of squares. Every piece in it moves one square
clockwise (as the owner sees the board); an empty square stays empty. The
turn ends.

## 3. Moments that need an effect
- **Played** (`played`): the block turns. Before: the four squares. After:
  each piece one square further clockwise.
- **Rival view** (`rival`): the same turn seen from the other side.

## 4. Scenarios (`scenario.json`)
- `played`: P1 a block in the middle with one empty square; P2 the corner
  block beside the white king [edge, king_adjacent]
- `rival`: the same positions in the rival view.

## 5. Identity
The direction built: a carousel canopy drops over the block, its rim lights
come on, the pieces ride it on arcs and land one by one with a pop; the
climax is the lights flaring, a gold ring and a burst of confetti. Closest
reference in kind: the punch (bodies on arcs with tilt and scale).

## 6. Art
- `carousel_canopy`: the canopy seen from above, eight gold knobs on its rim (2 squares)
- `carousel_arrow`: a curved arrow (0.5)
- `carousel_confetti`: a burst of confetti (up to 2.7)

## 7. Acceptance
- [x] The seven mandatory ingredients of `BAR.md`.
- [x] Own identity.
- [x] Videos: `dart run tool/capture.dart carousel`, `--view rival`,
      `--intensity short`; `dart run tool/side_by_side.dart carousel carousel`.
- [x] `flutter test` green with the generic checks.
