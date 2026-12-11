# Taunt (Provocação) — card id `taunt`

> Your piece taunts an enemy piece: it has to come out.

## 1. Name
Portuguese: **Provocação**. English: **Taunt**. When it is played: **With your move (the card comes together with an ordinary move)**.

## 2. The rule
Card text: *With your move, choose an enemy piece other than the king. On the rival's next turn he must move that piece, if it has any legal move.*

- Choose: one enemy piece, not the king.
- Changes: on his next turn, if that piece has a legal move, his move must be a move of that piece; he chooses where.
- If it has no legal move, he plays normally. If his king is in check and the piece cannot answer it, he plays any legal move *(to be confirmed)*.
- He cannot replace that move with a card *(to be confirmed)*. Lasts: one rival turn.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): your move is made and the taunt hits the target.
  Before: your move. After: the target marked.
- **Forced move** (`forced`): the taunted piece moves.
  Before: the target waiting. After: the target moved.
- **Rival view** (`rival`): the taunt seen by the rival.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 Ng1-f3 taunts the h8 rook [edge]; P2 e2-e3 taunts the f6 knight beside the black king [king_adjacent]
- `forced`: P1 Rh8-h5 [edge]; P2 Nf6-e4 [-]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Matador's cape.** A red cape unfurls from the piece you just moved and sways toward the target; the target paws the ground and steams. Climax: the cape's whip with a red flash 1.5 squares wide. Sound: a guitar flourish, a snort.
2. **Gauntlet.** Your moved piece throws a glove that lands at the target's base; the target bristles. Sound: a slap of leather.
3. **Beckon.** A beckoning glow pulses from your piece toward the target, which leans forward. Sound: a whistle.

Closest reference in kind: Chinelada (a thrown object with a camera follow).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `red_cape`: a red cape (1.2 x 1)
- `gauntlet`: a leather glove (0.5)
- `steam_puff`: steam (0.3)
- `dust_paw`: dust from pawing (0.3)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The taunt starts from the piece that moved and reaches the target.
- [ ] The target's mark stays readable until it moves.
- [ ] Videos: `dart run tool/capture.dart taunt` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart taunt slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
