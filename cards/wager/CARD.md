# Wager (Aposta) — card id `wager`

> Bet on your move: a capture pays two cards, a miss costs one.

## 1. Name
Portuguese: **Aposta**. English: **Wager**. When it is played: **With your move (the card comes together with an ordinary move)**.

## 2. The rule
Card text: *With your move: if the move captures a piece, you draw 2 cards; if it does not, you discard 1 card of your choice from your hand.*

- Win: your move captures (en passant counts): you draw two cards.
- Lose: it does not capture: you discard one card of your choice; with an empty hand nothing happens *(to be confirmed)*.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Win** (`win`): the move captures; two cards come.
  Before: your move. After: the capture; two cards drawn.
- **Lose** (`lose`): the move does not capture; one card goes.
  Before: your move. After: the move; one card discarded.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `win`: P1 Ra1xa7 on the edge [edge]; P2 Nf3xg5 beside the black king [king_adjacent]
- `lose`: P1 Ra1-a6 on the edge [edge]; P2 Nf3-g5 beside the black king [king_adjacent]

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Poker chips.** A stack of chips slides from your side onto the moving piece's path before the move; on a win the chips burst up in a fountain and two cards are dealt to you; on a loss a croupier's rake sweeps the chips away and one card slides off your hand. Climax: the chip fountain (win) or the rake's sweep (loss), two squares wide. Sound: chip clatter, a dealer's tap.
2. **Race ticket.** A betting slip is torn in half on a loss, stamped on a win. Sound: paper tear, a stamp.
3. **Coin purse.** A purse opens: cards fly out on a win, one card is paid into it on a loss. Sound: coins.

Closest reference in kind: Carrossel (a festive climax of its own).
Avoid: written words or numbers on chips.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `chip_stack`: a stack of chips (0.5)
- `chip`: a single chip (0.15)
- `croupier_rake`: a rake (1.2 x 0.3)
- `card_back`: a card back (0.6 x 0.9)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] Win and loss are told apart at a glance.
- [ ] The move itself plays first and stays readable.
- [ ] Videos: `dart run tool/capture.dart wager` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart wager carousel`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
