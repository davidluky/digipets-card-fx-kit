# Pickpocket (Punga) — card id `pickpocket`

> Quick fingers reach across the board and lift one card from the rival's hand.

## 1. Name
Portuguese: **Punga**. English: **Pickpocket**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, look at the rival's hand and choose one card from it. It passes to your hand and leaves his. You cannot take another Pickpocket.*

- Choose: one card of the rival's hand that is not a Pickpocket. The approved text lets you see his hand; picking blind, among face-down cards, was also suggested *(to be confirmed)*: the effect must work both ways.
- If his hand is empty or holds only Pickpockets, the card cannot be played *(to be confirmed)*.
- The board does not change. Lasts: instant.
- The two hands sit outside the board: the rival's along the top edge, yours along the bottom (the rival view swaps them). If the workbench has no hand strip, draw card backs entering and leaving at those edges.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): a hand reaches over and lifts one card from the rival's hand.
  Before: his hand of cards along the top. After: his hand one card shorter, yours one longer; the board as it was.
- **Rival view** (`rival`): the rival sees one of his cards lifted away.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 quiet backdrop [-]; P2 crowded backdrop [-]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Sleight of hand.** A gloved hand slips in from your edge of the board, fans the rival's cards with one finger, pinches one, flips it up so it turns in the air with a glint (the climax, over a square wide) and tucks it into a sleeve on the way back. Sound: cloth rustle, a soft flick, a muffled pocket pat.
2. **Fishing line.** A hook on a line is cast from your side over the board, snags one card from his hand and is reeled back; the card swings on the line. Sound: reel clicks, a line whistle.
3. **Magpie.** A magpie flies from your side, lands on the rival's hand, picks the shiny card and flies back with it. Sound: wingbeats and a chatter.

Closest reference in kind: Chinelada (an object travelling in an arc, followed by the camera).
Avoid: a card that appears in your hand without leaving his.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `glove_hand`: a gloved hand reaching (1.2 x 1.5)
- `card_back`: a card back (0.6 x 0.9)
- `card_glint`: a glint on a card (0.5)
- `fishing_hook`: hook and line (0.4)
- `magpie`: a magpie in flight (1 x 0.8)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The card leaves the rival's hand on screen and arrives in yours; in a blind pick only its back shows in the player view.
- [ ] The board stays readable: the hand passes over it, never covers a king for more than a few frames.
- [ ] Videos: `dart run tool/capture.dart pickpocket` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart pickpocket slipper`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
