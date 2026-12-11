# Armistice (Armistício) — card id `armistice`

> A truce falls over the board: nobody may capture until your next turn.

## 1. Name
Portuguese: **Armistício**. English: **Armistice**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving: until your next turn, nobody may capture any piece, by move or by card. Check and moves without capture still apply.*

- Lasts: from now until your next turn starts (the rival's whole next turn).
- Changes: no captures by anyone: ordinary captures, en passant, and cards that capture or remove pieces.
- Check still applies. If the rival's king is in check, it must escape without capturing; if no such escape exists, it is mate *(to be confirmed)*.
- Pieces may still move next to each other and attack freely.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): both armies lower their weapons.
  Before: pieces that could capture each other. After: the same board, at peace.
- **Truce held (rival view)** (`active`): the rival moves without capturing.
  Before: a capture available. After: a quiet move instead.
- **Truce ends** (`ends`): your next turn starts and the truce lifts.
  Before: the board at peace. After: ordinary board.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 rook a8 faces the a5 knight [edge]; P2 knight d6 next to the black king [king_adjacent]
- `active`: P1 Ra8-a6 instead of taking a5 [edge]; P2 Ke7-e6 instead of taking d6 [king_adjacent]
- `ends`: from `active`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **White flags.** White flags rise from both back ranks; a dove flies from your side across the board; every piece bows slightly as it passes; climax: the dove's flight through a soft white flash, feathers drifting over two squares. Sound: wing flaps and a soft choir chord.
2. **Treaty seal.** A parchment unrolls over the middle of the board, a quill signs it, a wax seal stamps it (the climax), and it rolls up to the side. Sound: quill scratch, a firm stamp.
3. **Laying down arms.** A ring of light passes over each piece in turn and each lowers its weapon with a glint. Sound: soft metal clinks in sequence.

Closest reference in kind: Tempo Parado (the whole board reacts).
Avoid: a bell (the game already has a truce bell card); any words on the parchment.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `white_flag`: a white flag on a pole (0.6 x 1.2)
- `dove`: a dove in flight (0.8 x 0.6)
- `feather`: a feather (0.2)
- `parchment`: a treaty scroll (3 x 1.5)
- `wax_seal`: a red seal (0.6)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The truce stays readable during the rival's turn without hiding pieces.
- [ ] The end of the truce has its own eased beat.
- [ ] Videos: `dart run tool/capture.dart armistice` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart armistice timestop`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
