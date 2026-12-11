# Short Fuse (Pavio Curto) — card id `shortfuse`

> A pawn with a lit fuse: three turns later it goes off with everything around it.

## 1. Name
Portuguese: **Pavio Curto**. English: **Short Fuse**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your pawns. At the end of your third turn after this one, it explodes: it and every piece touching it leave the board, except kings and queens.*

- Countdown: three of your turns after the one you equip it; it explodes at the end of the third. The fuse is visible to both players *(to be confirmed)*.
- Blast: the pawn and every piece of either colour on the 8 squares around it leave the board, except kings and queens.
- If the pawn is captured or removed first, or promotes, the fuse goes out *(to be confirmed)*.
- If the blast opens a line to a king, it still happens *(to be confirmed)*. At the edge fewer squares touch it.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Explodes** (`explodes`): the fuse reaches the pawn.
  Before: the pawn and its neighbours. After: all of them gone except kings and queens.
- **Lit** (`equipped`): the fuse is lit on the pawn.
  Before: an ordinary pawn. After: the pawn with a burning fuse.
- **Tick** (`tick`): each of your turns, the fuse burns shorter.
  Before: a longer fuse. After: a shorter fuse.
- **Fizzles** (`fizzles`): the pawn is captured before the end: the fuse goes out.
  Before: the lit pawn. After: the capturer on its square, a wisp of smoke.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `explodes`: P1 a3 pawn on the edge; the b4 queen survives [edge]; P2 f6 pawn next to the black king, which survives with the queen [king_adjacent]
- `equipped`: from `explodes`: the boards before its action, unchanged.
- `tick`: from `explodes`: the boards before its action, unchanged.
- `fizzles`: P1 Nb5xa3 [edge]; P2 e7xf6 beside the black king [king_adjacent]

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Firework.** The pawn is redrawn as one piece with a short fuse on top; each tick the spark crawls lower; at the end the pawn shudders, sparks spray, and it bursts like a firework shell: a flash and a ring of coloured sparks three squares wide; the neighbours are flung outward on arcs. Sound: fuse hiss, a whistle, a deep boom with crackle.
2. **Powder keg.** The pawn wears a small keg as part of its body; the blast throws planks and smoke. Sound: hiss, boom.
3. **Rocket.** The pawn lifts a little on a jet of sparks and bursts in the air above its square. Sound: a rising whoosh, a boom.

Closest reference in kind: Meteoro (the biggest climax).
Avoid: clock faces and ticking (this kit's Time Bomb).

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `fuse_pawn`: a pawn with a fuse, one drawn piece (1 x 1.3)
- `fuse_spark`: the burning spark (0.2)
- `firework_ring`: a ring of sparks (3)
- `smoke_puff`: smoke (0.8)
- `debris`: debris (0.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] Kings and queens in the blast visibly withstand it (they rock and settle).
- [ ] Each removed piece is flung outward from the pawn, never sucked in.
- [ ] Videos: `dart run tool/capture.dart shortfuse` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart shortfuse meteor`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
