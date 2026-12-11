# Thin Ice (Gelo Fino) — card id `thinice`

> Frost turns one square into a sheet of ice: whoever lands on it keeps sliding.

## 1. Name
Portuguese: **Gelo Fino**. English: **Thin Ice**. When it is played: **With your move (the card comes together with an ordinary move)**.

## 2. The rule
Card text: *With your move, an empty square becomes ice for two of your turns. A piece that lands on the ice slides one more square in the same direction, if that square is empty. Then the ice melts.*

- Choose: one empty square anywhere *(to be confirmed: anywhere, or not next to a king)*.
- Trigger: a piece of either colour that ends a move on the ice slides one more square in the direction it travelled (file, rank or diagonal), if that square is on the board and empty. Sliding never captures.
- Knights have no straight direction and do not slide *(to be confirmed)*. Kings do not slide *(to be confirmed)*, as the game's other board effects leave kings out.
- No slide when the next square is occupied or off the board: the piece just stops on the ice.
- The slide may not leave the sliding side's king in check (then the piece stays on the ice) *(to be confirmed)*; a pawn does not slide onto the last rank *(to be confirmed)*.
- Ends: the ice melts after its first slide or at the end of your second turn after this one, whichever comes first *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Placed** (`placed`): your move is made and frost spreads over the chosen square.
  Before: an empty square. After: an ice sheet on it.
- **Slide** (`slide`): a piece lands on the ice and skids one more square.
  Before: the piece arriving on the ice. After: the piece one square beyond it (or stopped on the ice when blocked); the ice gone.
- **Melts** (`melts`): the ice cracks and melts (after a slide or when time runs out).
  Before: ice on the square. After: a plain square.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `placed`: P1 ice on h5 at the edge [edge]; P2 ice on d7 next to the black king [king_adjacent]
- `slide`: P1 black rook lands on h5 and slides to h4 [edge]; P2 white rook lands on d5 and slides to d6, beside the black king [edge,king_adjacent]; P3 next square blocked: the rook stops on the ice [edge,king_adjacent]
- `melts`: from `placed`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Frozen pond.** Frost crystals bloom from the centre of the square to its corners; a piece that lands leans back, turns half a spin, skids and stops with a spray of ice shavings 1.5 squares wide. Sound: freezing crackle, the scrape of the skid, a soft crunch at the stop.
2. **Cracking ice.** The ice is thin: hairline cracks run when the piece lands, it slides off just before the sheet breaks into floes that sink and melt. Sound: creaks, a sharp crack on the contact frame.
3. **Curling.** A curling broom sweeps the ice ahead of the piece, which glides like a stone with a slow turn and stops. Sound: broom sweeps, a hollow glide.

Closest reference in kind: Lança (a short dash) and Tempo Parado (a cold colour change).
Avoid: frost drawn over the piece; the ice belongs to the square, the piece stays a normal drawn piece.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `ice_sheet`: an ice sheet with highlights (1 x 1)
- `frost_crystal`: a frost crystal (0.4)
- `ice_shavings`: shaving particles (0.1)
- `crack_lines`: cracks over a square (1 x 1)
- `puddle`: melt water (0.8)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The slide moves differently from the move before it (skid, lean or spin) and ends eased.
- [ ] The blocked case shows the piece wobble on the ice and stop.
- [ ] Videos: `dart run tool/capture.dart thinice` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart thinice lance`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
