# Riposte (Revide) — card id `riposte`

> Touch one of mine and the neighbour strikes back at once.

## 1. Name
Portuguese: **Revide**. English: **Riposte**. When it is played: **Trap: armed face down together with your move**.

## 2. The rule
Card text: *Arm face down with your move. When an enemy piece other than the king captures one of your pieces, one of your pieces next to the capture square, other than your king, captures it back. If more than one could, you choose.*

- Trigger: right after an enemy move that captures one of your pieces, if the capturer is not the king. A capture made by a card does not trigger it *(to be confirmed)*.
- Choose: one of your pieces on the 8 squares around the capture square, not your king. It moves onto the capture square and captures the capturer, whatever its normal movement *(to be confirmed: any neighbour, or only one that could capture there by its own move)*.
- Your king must be out of check after the strike back, so a pinned neighbour cannot be chosen. The strike back may not give check *(to be confirmed)*.
- If no neighbour can strike, nothing happens and the trap stays armed *(to be confirmed)*.
- After it fires the card is spent and your turn begins normally. At the edge or in a corner there are fewer neighbours; the rule is the same.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Triggered** (`triggered`): the rival captures one of your pieces and your neighbour strikes back.
  Before: the rival's piece arriving on the capture square. After: your neighbour stands on that square; both captured pieces are gone.
- **Armed** (`armed`): earlier, the card goes face down with your move.
  Before: your move about to be made. After: the move made and a face-down card set; the rival only sees that a trap is armed.
- **Rival view** (`rival`): the same strike back, seen from the rival's side.
  Before: as in Triggered. After: as in Triggered.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `triggered`: P1 bishop takes a3 at the edge; the b2 pawn strikes back [edge]; P2 queen takes f3 with check next to the white king; the e2 rook strikes back [king_adjacent]; P3 two neighbours: White chooses e4 over c4 [-]
- `armed`: from `triggered`: the boards before its action, unchanged.
- `rival`: from `triggered`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Fencing riposte.** A parry ring of steel flashes on the capture square; the chosen neighbour coils and lunges with a fencer's step; climax: two blades cross in a star of light over a square wide. Sound: a blade scrape, then a clean clang on the contact frame.
2. **Ambush.** The neighbour was waiting: a glint opens on it, it springs from a crouch like a released spring, the capturer is knocked off in an arc. Sound: a spring twang and a thud.
3. **Hornet nest.** The capture shakes the square; the neighbour stings back with a dart-like dash; small shock rings spread. Sound: a rising buzz cut short by the hit.

Closest reference in kind: Lança (a short dash) and Rocky (the hit and the body that flies off).
Avoid: a strike that starts anywhere but the chosen neighbour's square.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `blade_glint`: a short steel glint (0.8)
- `parry_ring`: a ring of steel light (1.2)
- `lunge_trail`: a streak behind the dash (1 x 0.3)
- `impact_star`: the crossing-blades star (1.4)
- `trap_card_back`: the face-down trap card (0.6 x 0.9)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The strike starts from the chosen neighbour's square and travels straight to the capture square.
- [ ] The captured capturer reacts as a body (flies off with tilt) and leaves the board.
- [ ] Videos: `dart run tool/capture.dart riposte` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart riposte lance`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
