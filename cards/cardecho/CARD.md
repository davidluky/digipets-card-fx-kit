# Card Echo (Eco de Carta) — card id `cardecho`

> A card you already used answers once more, like an echo off a canyon wall.

## 1. Name
Portuguese: **Eco de Carta**. English: **Card Echo**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, repeat the effect of one of your cards already used in this game, following its rules. You cannot repeat another Card Echo.*

- Choose: one card you played earlier in this game (not a Card Echo), then its targets as that card asks.
- Only cards played instead of a move can be echoed *(to be confirmed: also cards that come with a move, traps, equipment?)*.
- The echoed card follows all its own rules; with no legal target now, Card Echo cannot be played.
- Effect: Card Echo wraps the echoed card's own effect: an opening that calls the old card back, the echoed card's effect (slightly tinted), and a closing beat. Test it with this kit's Carousel example.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the echo opens, the echoed card's effect plays, the echo closes.
  Before: the board; the old card in your used pile. After: the board as the echoed card leaves it.
- **Rival view** (`rival`): the echo from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 echo of Carousel on the a3-b4 square (edge) [edge]; P2 echo of Carousel on f2-g3, next to the white king [king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Canyon echo.** The used card rises from your side as a translucent copy; its first sound rings out and comes back twice, quieter; rings of sound travel over the board to the target, and the ghost card bursts into rings two squares wide as the echoed effect starts. Sound: the echoed card's first cue, repeated with delay.
2. **Gramophone.** A needle drops on a record at the board's side; the old card's moment replays in sepia, colour returns as it lands. Sound: crackle, then the cue.
3. **Afterimage.** A faded photo of the first time the card was used slides over the target square and dissolves into the new effect. Sound: a camera shutter, a whoosh.

Closest reference in kind: Tempo Parado (the whole board reacts) for the opening and closing.
Avoid: changing the echoed effect beyond a tint.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `ghost_card`: a translucent card (0.8 x 1.2)
- `sound_ring`: a ring of sound (1-3)
- `record_disc`: a gramophone record (1)
- `photo_frame`: a faded photo (2 x 1.5)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The opening and closing frame the Carousel example without breaking it.
- [ ] The echoed effect's pieces end exactly as that card's rule says.
- [ ] Videos: `dart run tool/capture.dart cardecho` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart cardecho timestop`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
