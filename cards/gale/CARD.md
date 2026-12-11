# Gale (Ventania) — card id `gale`

> A gust sweeps one rank: everything skids one square and the last piece is blown off the board.

## 1. Name
Portuguese: **Ventania**. English: **Gale**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, choose a rank. Every piece on it, except kings, slides one square to the right. The piece on the last square leaves the board. Both kings must be out of check afterwards.*

- Choose: one rank (1 to 8) holding at least one piece that can slide.
- Direction: the right of the player who plays the card: towards the h-file for White, towards the a-file for Black *(to be confirmed)*.
- Changes: every piece of both colours on that rank, except kings, slides one square that way at the same time. The piece on the last square in that direction leaves the board, whatever its colour.
- Kings do not move and are never blown off. A piece whose next square holds a king stays, and so does any piece right behind it *(to be confirmed)*.
- Both kings must be out of check after the gust, or the card cannot be played on that rank; the gust may not give check *(to be confirmed)*, like the other cards of the game.
- Pawns slide sideways and stay pawns. Lasts: instant.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the gust crosses the chosen rank.
  Before: the rank with its pieces. After: every non-king piece one square further; the last one gone.
- **Rival view** (`rival`): the same gust from the rival's side (the wind still comes from the player's left).
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 rank 4: rook b4 and pawn d4 slide, the h4 knight is blown off [edge]; P2 rank 7 with the black king on f7: the e7 bishop is stopped by the king; the h7 pawn is blown off [edge,king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Wind god.** A puffed cloud face rises behind the edge the wind comes from (behind the pieces it pushes) and blows; streaks cross the rank, pieces skid with a tilt and settle; the last piece is lifted and tumbles off the board, spinning away. Climax: the cartwheel off the edge with a burst of leaves. Sound: a deep breath in, a long gust, a hollow whoosh.
2. **Storm front.** The board darkens, rain falls sideways along the rank, a weather vane spins at the upwind edge; pieces lean and skid; the edge piece is swept off. Sound: gust, rain hiss, a thud as it leaves.
3. **Autumn leaves.** A swirl of leaves enters from the upwind edge and rolls along the rank, nudging each piece; the last one is carried off with the leaves. Sound: rustle and a rising gust.

Closest reference in kind: Rocky (the body that flies off) and Relâmpago (travel across the board along a line).
Avoid: wind coming from the side the pieces go to; flat slides without tilt.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `wind_cloud_face`: a puffed cloud face blowing (2 x 2)
- `wind_streak`: a wind line (2 x 0.2)
- `leaf`: a leaf particle (0.25)
- `weather_vane`: a spinning vane (0.8 x 1.2)
- `skid_dust`: dust under a skidding piece (0.5)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] Pieces on the rank move together but staggered (nearest to the wind first), each with tilt and an eased stop.
- [ ] A piece blocked by a king visibly strains against the wind and stays on its square.
- [ ] Videos: `dart run tool/capture.dart gale` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart gale rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
