# Dribble (Drible) — card id `dribble`

> Your pawn slips past the blocking pawn like a footballer past a defender.

## 1. Name
Portuguese: **Drible**. English: **Dribble**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, one of your pawns and the enemy pawn right in front of it, on the same file, trade places: one passes the other and both go on.*

- Choose: one of your pawns with an enemy pawn on the next square of its file, toward the rival.
- Changes: the two pawns trade squares; nothing is captured.
- Both kings must be out of check afterwards and the dribble may not give check *(to be confirmed)*.
- Lasts: instant.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): your pawn passes the enemy pawn.
  Before: two pawns nose to nose. After: each on the other's square.
- **Rival view** (`rival`): the dribble from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 a4 and a5 on the edge [edge]; P2 e4 and e5 beside the white king on f5 [king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Football dribble.** Your pawn taps a small ball forward, rolls it past the other pawn on one side and spins around it on the other, collecting the ball beyond; the other pawn turns around, wobbling, and ends behind. Climax: the spin with a ball trail curving around the defender. Sound: ball taps, a crowd swell.
2. **Matador.** The enemy pawn lunges; your pawn sidesteps with a swirl and they pass. Sound: a guitar strum.
3. **Leapfrog.** Your pawn vaults over the other's head as it ducks. Sound: a hop and a landing.

Closest reference in kind: Lança (a short dash).
Avoid: stars around a head (another effect's particles).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `football`: a small ball (0.3)
- `ball_trail`: a curved trail (1 x 0.3)
- `grass_tuft`: grass kicked up (0.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The two pawns pass each other without overlapping at the contact frame.
- [ ] The defender reacts as a body (turns, wobbles).
- [ ] Videos: `dart run tool/capture.dart dribble` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart dribble lance`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
