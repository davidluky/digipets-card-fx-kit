# Vault (Cofre) — card id `vault`

> Your rook becomes a steel vault: no enemy card can take it off the board.

## 1. Name
Portuguese: **Cofre**. English: **Vault**. When it is played: **Equipment: attached to one of your pieces, instead of your move, like the game's other equipment *(to be confirmed)***.

## 2. The rule
Card text: *Equip one of your rooks. While the vault is on it, the rook cannot be captured or removed by an enemy card. It can still be captured by an ordinary move.*

- Choose: one of your rooks.
- Protects against: any enemy card that would capture the rook or take it off the board (a blast, a removal, a capture by card). Cards that only move it (push, pull, swap) still work *(to be confirmed)*.
- An ordinary capturing move takes the rook as usual; the vault goes with it.
- Lasts: while the rook is on the board. In an area blast the vaulted rook stays while the other pieces go.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Equipped** (`equipped`): the rook becomes a vault.
  Before: an ordinary rook. After: the same rook, redrawn as a vault rook.
- **Protected** (`protected`): an enemy blast card goes off around the rook (for example this kit's Time Bomb): the rook stays.
  Before: pieces around the rook. After: the neighbours gone, the rook standing.
- **Taken by a move** (`broken`): an ordinary capture takes the rook and the vault.
  Before: the vault rook. After: the capturer on its square.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `equipped`: P1 vault on the a1 rook in the corner [edge]; P2 vault on the e2 rook beside the king [king_adjacent]
- `protected`: P1 enemy Time Bomb on b2: a2, c2, c3 go, the a1 rook stays [edge]; P2 enemy Time Bomb on d3: d2, c2, e4 go, the e2 rook stays [king_adjacent]
- `broken`: P1 bishop takes a1 [edge]; P2 queen takes e2 with check [king_adjacent]

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Bank vault.** Steel bands and a round dial become part of the rook's body (one drawn piece); a door swings shut and bolts slide in one after the other (the climax, a ring of light over a square wide). When a blast reaches it, the rook rings like a bell and debris bounces off it. Sound: a heavy hinge, bolts, a deep clunk.
2. **Safe dial.** A combination dial spins and clicks on the rook's front, the stone darkens to gunmetal; blasts spark off it. Sound: dial clicks, a latch.
3. **Armour plates.** Riveted plates fly in from your back rank and lock onto the rook one by one; hits ring off them. Sound: rivet hammering.

Closest reference in kind: Rocky (an impact and a reaction) for the protected moment; the equip is a short transformation.
Avoid: a padlock and key (another card's look) and any icon laid over the rook.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `vault_rook`: the rook redrawn with steel bands and a dial, one piece (1 x 1.2)
- `vault_door`: a round vault door (1 x 1)
- `bolt`: a sliding bolt (0.2)
- `spark`: impact spark (0.1)
- `debris`: blast debris (0.2)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] The equipped rook is ONE drawn piece and still reads as a rook from both sides.
- [ ] In Protected, the blast visibly reaches the rook and bounces off while the other pieces leave.
- [ ] Videos: `dart run tool/capture.dart vault` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart vault rocky`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
