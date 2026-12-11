# Yellow Card (Cartão Amarelo) — card id `yellowcard`

> A booking for an enemy piece: one more tackle and it is sent off.

## 1. Name
Portuguese: **Cartão Amarelo**. English: **Yellow Card**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, mark an enemy piece other than the king. If it captures any piece during its owner's next six turns, it is sent off: it leaves the board right after the capture.*

- Choose: one enemy piece, not the king. The mark is visible to both players.
- Trigger: the marked piece captures within its owner's next six turns (by a move; a capture by card counts too *(to be confirmed)*).
- Effect: the capture stands; right after it the marked piece leaves the board, even if that opens a line to a king *(to be confirmed)*.
- Ends: when it is sent off, captured, or the six turns pass.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Booked** (`booked`): you show the card to the piece.
  Before: the piece. After: the piece marked.
- **Sent off** (`sentoff`): the booked piece captures and leaves the board.
  Before: the capture. After: the capture made and the capturer gone.
- **Expires** (`expires`): six turns pass without a capture; the mark is withdrawn.
  Before: the marked piece. After: unmarked.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `booked`: P1 the h8 rook is booked [edge]; P2 the f6 knight beside its king is booked [-]
- `sentoff`: P1 Ra8xa2 then sent off [edge]; P2 Ng4xf2 beside the white king, then sent off [king_adjacent]
- `expires`: from `booked`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Referee.** A referee's arm reaches in from your edge and raises a yellow card over the piece with a whistle blast; the piece stiffens. At the send-off the arm raises a red card, the piece turns and walks off the nearest edge, slumped, looking back once. Climax: the red card raised in a stadium flash. Sound: whistle, crowd swell.
2. **Penalty flag.** A yellow flag is thrown from one of your pieces and lands beside the target; at the send-off a second flag and the piece is escorted out. Sound: a flag flap, a whistle.
3. **Big screen.** A stadium screen above the board replays the foul before the piece leaves. Sound: crowd boo.

Closest reference in kind: Corte do Entardecer (a cinematic moment).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `yellow_card`: a yellow card (0.5 x 0.7)
- `red_card`: a red card (0.5 x 0.7)
- `referee_arm`: a referee's arm (1 x 1.5)
- `whistle`: a whistle (0.3)
- `penalty_flag`: a yellow flag (0.5)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The send-off walk is a body motion (steps, slump), ending off the board.
- [ ] The booking mark stays readable during the six turns.
- [ ] Videos: `dart run tool/capture.dart yellowcard` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart yellowcard sunsetcut`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
