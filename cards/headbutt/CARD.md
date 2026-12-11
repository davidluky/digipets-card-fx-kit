# Headbutt (Cabeçada) — card id `headbutt`

> Your pawn lowers its head and charges the piece in front of it.

## 1. Name
Portuguese: **Cabeçada**. English: **Headbutt**. When it is played: **With your move (the card comes together with an ordinary move)**.

## 2. The rule
Card text: *With your move: this move, one of your pawns may capture the enemy piece right in front of it, moving onto its square. Not against the king.*

- Choose: one of your pawns with an enemy piece (not the king) on the next square of its file.
- The pawn captures straight ahead and takes that square; this is your move.
- Otherwise the usual pawn rules apply: reaching the last rank it promotes *(to be confirmed)*; your king must be out of check after it.
- It may give check like any move *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the pawn butts the piece in front of it.
  Before: the pawn facing the piece. After: the pawn on the piece's square.
- **Rival view** (`rival`): the headbutt from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 a5 pawn butts the a6 knight (edge) [edge]; P2 f6 pawn butts the f7 knight in front of the black king [king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Ram.** The pawn lowers its head, scrapes the board twice, charges one square and butts the piece, which flies backwards on an arc and off the board; the pawn shakes its head and settles. Climax: the impact flash at the forehead, over a square wide. Sound: a scrape, a hollow knock.
2. **Battering ram.** The pawn grabs a short log and rams it forward. Sound: a wooden boom.
3. **Sumo charge.** The pawn stamps twice and charges shoulder first. Sound: two stamps, a slap of bodies.

Closest reference in kind: Rocky (a hit and a body that flies).
Avoid: Rocky's punch and its burst: this is a head, with its own impact shape.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `scrape_dust`: dust from scraping (0.4)
- `impact_flash`: a forehead impact flash (1.2)
- `log_ram`: a short log (0.8 x 0.3)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The charge is preceded by a readable wind-up (head lowered, scrape).
- [ ] The butted piece flies away from the pawn, along the file.
- [ ] Videos: `dart run tool/capture.dart headbutt` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart headbutt rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
