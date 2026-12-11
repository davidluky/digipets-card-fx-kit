# Deadbolt (Ferrolho) — card id `deadbolt`

> A hidden bolt on one square: the first enemy piece that tries to enter is shut out and loses its turn.

## 1. Name
Portuguese: **Ferrolho**. English: **Deadbolt**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down with your move, on an empty square you choose. When the rival moves a piece to that square, the move does not happen and he loses his turn.*

- Choose: one empty square *(to be confirmed: anywhere)*. The rival does not see it.
- Trigger: the rival's first move that ends on that square; passing over it does nothing.
- Effect: the piece goes back to where it started, nothing is captured, and the rival's turn ends without a move.
- A king move also triggers it *(to be confirmed)*, but never a move that answers a check, since his king would stay in check *(to be confirmed)*.
- Spent after it fires; it waits until then *(to be confirmed)*.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): a rival piece tries to enter the square and is shut out.
  Before: the piece moving toward the square. After: the piece back on its start square; the bolt gone.
- **Armed** (`armed`): earlier, the bolt is set with your move; only you see a faint mark.
  Before: an empty square. After: a faint mark in the player view, nothing in the rival view.
- **Rival view** (`rival`): the rival's piece is shut out, seen from his side.
  Before: as in Triggered. After: as in Triggered.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 rook tries h8-h4 on the edge [edge,king_adjacent]; P2 knight tries b4-d3 beside the white king [king_adjacent]
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Barrel bolt.** A heavy wooden door rises from the square's far edge the instant the piece arrives; an iron barrel bolt slams across it; the piece bumps the door, squashes and is pushed back to its start; the door sinks. Climax: the bolt's shot with a burst of wood dust over a square wide. Sound: an iron clack, a dull thump.
2. **Turnstile.** A turnstile locks with a clank; the piece hits the bar, bounces back on an arc. Sound: ratchet, clank.
3. **Portcullis.** A portcullis drops in front of the piece; it skids, recoils and walks back. Sound: chain rattle, iron slam.

Closest reference in kind: Rocky (a hit and a body reaction).
Avoid: a padlock and key (another card's look).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `door_panel`: a wooden door (1 x 1.2)
- `barrel_bolt`: an iron bolt (0.8 x 0.2)
- `wood_dust`: dust particles (0.1)
- `bolt_mark`: faint floor mark, player view only (1 x 1)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The piece really starts its move toward the square and returns to its exact start.
- [ ] In the rival view nothing marks the square before it fires.
- [ ] Videos: `dart run tool/capture.dart deadbolt` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart deadbolt rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
