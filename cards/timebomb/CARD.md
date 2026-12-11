# Time Bomb (Bomba-Relógio) — card id `timebomb`

> A ticking bomb in plain sight: three turns to get away from it.

## 1. Name
Portuguese: **Bomba-Relógio**. English: **Time Bomb**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, plant a visible bomb on an empty square. At the end of your third turn after this one, every piece on the bomb's square and the 8 around it leaves the board, of either colour, except kings.*

- Choose: one empty square. Both players see the bomb and its countdown.
- Countdown: three of your turns; at the end of the third it goes off.
- Blast: the bomb's square and the 8 around it; every piece there leaves the board except kings (queens too, unlike Short Fuse). A piece standing on the bomb square by then is caught too.
- The blast may open a line to a king; it still happens *(to be confirmed)*. A piece protected by a card (this kit's Vault) stays.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Explodes** (`explodes`): the countdown ends.
  Before: pieces around the bomb. After: the nine squares empty except kings.
- **Planted** (`planted`): the bomb is set down on the square.
  Before: an empty square. After: the bomb with its clock.
- **Tick** (`tick`): each of your turns, the clock advances.
  Before: the clock. After: the clock one step on.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `explodes`: P1 bomb on h3 (edge), the white king on g1 just outside [edge,king_adjacent]; P2 bomb on d5 with the black king on d6 inside: the king stays [king_adjacent]
- `planted`: from `explodes`: the boards before its action, unchanged.
- `tick`: from `explodes`: the boards before its action, unchanged.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Alarm-clock bomb.** A hand from your side sets down a round black bomb with a brass alarm clock strapped to it; at each of your turns the hands jump; at the end the bells ring, the bomb swells and bursts: a flash, a smoke dome three squares wide, pieces flung outward on arcs, a scorch mark that fades. Sound: ticking, bells, a deep boom.
2. **Buried mine.** A mine is pressed into the square with a blinking light that blinks faster each turn. Sound: beeps, a muffled blast.
3. **Clockwork.** A ball of brass gears spins faster each turn until it bursts. Sound: gear clicks, a metallic bang.

Closest reference in kind: Meteoro (the biggest climax).
Avoid: a lit fuse (Short Fuse's look).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `clock_bomb`: a bomb with an alarm clock (1 x 1)
- `smoke_dome`: a dome of smoke (3)
- `scorch`: a scorch mark (3 x 3)
- `debris`: debris (0.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The bomb and its countdown are readable from both sides.
- [ ] Kings inside the blast visibly withstand it and stay.
- [ ] Videos: `dart run tool/capture.dart timebomb` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart timebomb meteor`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
