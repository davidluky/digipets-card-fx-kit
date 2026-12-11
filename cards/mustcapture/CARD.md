# Must Capture (Tem que Comer) — card id `mustcapture`

> Dinner is served: on his next turn the rival has to take something.

## 1. Name
Portuguese: **Tem que Comer**. English: **Must Capture**. When it is played: **With your move (the card comes together with an ordinary move)**.

## 2. The rule
Card text: *With your move: on the rival's next turn, if he has any legal capturing move, he must capture. He chooses which capture.*

- Changes: the rival's next turn only. If one or more legal captures exist, he must play one of them; any piece may capture, the king included.
- He cannot replace the capture with a card that turn *(to be confirmed)*.
- If he has no legal capture, he plays normally. En passant counts as a capture.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): your move is made and the rival's capturers turn toward their prey.
  Before: the board before your move. After: your move made; the possible captures marked.
- **Forced capture** (`forced`): the rival captures.
  Before: as after Played. After: the capture made.
- **Fades** (`expires`): after the capture (or with none available) the marks fade.
  Before: marks. After: ordinary board.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 a2-a4 offers the pawn to b5 [edge]; P2 Nf3-g5 next to the black king [king_adjacent]
- `forced`: P1 b5xa4 [edge]; P2 Kxg5 [edge,king_adjacent]
- `expires`: from `forced`: the boards after its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Dinner gong.** A gong rings from your side; small plates with silver covers slide under every piece that could be taken; the rival's capturers lean toward them; climax: the cover lifting over the chosen prey with a puff of steam as the capture lands. Sound: gong, cutlery clink.
2. **Hunger threads.** Each piece that can capture is pulled toward its prey by a thin glowing thread that tightens. Sound: a low growl swelling.
3. **Hunting horn.** A horn sounds from your edge; paw prints run from each capturer to its prey. Sound: horn call.

Closest reference in kind: Tempo Parado (the whole board reacts).
Avoid: any written word.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `dinner_gong`: a gong on a stand (1 x 1.2)
- `cloche`: a silver plate cover (0.8)
- `plate`: a plate (0.9)
- `steam`: steam puff (0.4)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The marks show every capture available to the rival.
- [ ] The forced capture lands on the sound's hit.
- [ ] Videos: `dart run tool/capture.dart mustcapture` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart mustcapture timestop`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
