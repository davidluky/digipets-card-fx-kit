# Pawns Only (Só Peões) — card id `pawnsonly`

> Only the pawns march this turn: the rival's officers are held back.

## 1. Name
Portuguese: **Só Peões**. English: **Pawns Only**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving: on the rival's next turn he may only move pawns. He cannot move other pieces nor play cards that come with a move. If his king is in check, the card does not apply.*

- Changes: on his next turn the rival must move a pawn; his other pieces, king included, stay still, and he cannot play a card that comes with a move.
- Cards played instead of a move are also forbidden *(to be confirmed)*.
- If his king is in check when his turn starts, the card does not apply and he plays normally.
- If he has no legal pawn move, he plays normally *(to be confirmed)*.
- Lasts: the rival's next turn only.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the rival's pieces other than pawns are held back.
  Before: his army. After: his officers marked as held back; the pawns ready.
- **Pawn move** (`forced`): the rival moves a pawn while his officers wait.
  Before: as after Played. After: one pawn moved.
- **Released** (`expires`): the officers are free again.
  Before: officers held back. After: the ordinary army.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 officers on the back rank [edge]; P2 officers around the black king [edge]
- `forced`: P1 a7-a5 on the edge [edge]; P2 f7-f5 next to the king [king_adjacent]
- `expires`: from `forced`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Parade drill.** A drum roll; a velvet rope on brass posts unrolls along the rival's officers, who step back half a square and stand to attention; his pawns brighten and mark time. Climax: the rope snapping taut across the board on a drum hit. Sound: snare roll, a whistle.
2. **Night watch.** Dusk falls over the rival's officers; only his pawns are lit, each by a small lantern. Sound: crickets, a lantern creak.
3. **Chalk line.** A thick chalk line is drawn in front of the officers by a rolling marker from your side; they lean back from it. Sound: chalk scrape.

Closest reference in kind: Tempo Parado (the whole board and its pieces react).
Avoid: covering the held-back pieces; they stay readable all turn.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `velvet_rope`: a rope between posts (8 x 0.3)
- `rope_post`: a brass post (0.3 x 0.7)
- `drum`: a snare drum (0.8)
- `lantern`: a small lantern (0.4 x 0.6)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The held-back state is visible during the whole rival turn in a quiet loop.
- [ ] The release has its own eased out beat.
- [ ] Videos: `dart run tool/capture.dart pawnsonly` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart pawnsonly timestop`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
