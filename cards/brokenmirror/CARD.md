# Broken Mirror (Espelho Partido) — card id `brokenmirror`

> A mirror rises in the middle of the board and shatters: pieces facing each other through it trade places.

## 1. Name
Portuguese: **Espelho Partido**. English: **Broken Mirror**. When it is played: **Instead of your move (you move no piece this turn)**.

## 2. The rule
Card text: *Instead of moving, each of your pieces trades places with the enemy piece on the square symmetric to it through the centre of the board, if neither is a king. Both kings must be out of check afterwards.*

- Symmetric through the centre means half a turn of the board: a1 with h8, b2 with g7, c4 with f5, e2 with d7.
- Changes: every pair (your piece, enemy piece on the symmetric square) trades at the same time. A piece whose symmetric square is empty, holds its own colour or a king stays.
- Both kings must be out of check afterwards and the trades may not give check *(to be confirmed)*; otherwise the card cannot be played *(to be confirmed: or only that pair is skipped)*.
- Pawns keep their colour's direction from the new square (rank 2 lands on rank 7).
- Lasts: instant.

Points marked *(to be confirmed)* are the most careful reading of the card; the effect does not depend on them.

## 3. Moments that need an effect
- **Played** (`played`): the mirror rises, pairs pass through it, it shatters.
  Before: the board. After: every pair traded.
- **Rival view** (`rival`): the same from the rival's side.
  Before: as in Played. After: as in Played.

## 4. Scenarios (`scenario.json`)
White is always the card's owner. Each position has the FEN before and after, the action, what moved,
what was captured or removed, both kings and tags (`edge`, `king_adjacent`).
- `played`: P1 three pairs including the a1-h8 corners [edge]; P2 three pairs, the black king next to c7 [edge,king_adjacent]
- `rival`: from `played`: the same positions and actions, replayed in the rival view.

## 5. Identity (pick one direction or invent a better one from the same theme)
1. **Tall mirror.** A tall standing mirror rises across the centre; each pair walks into it from both sides and comes out as the other; climax: the mirror cracks and bursts into spinning shards that catch the light, three squares wide. Sound: a glassy hum, a sharp shatter on the contact frame, tinkling shards.
2. **Funhouse.** The board bends as in a curved mirror, the pairs stretch toward the centre and snap to their new squares as the glass breaks. Sound: a warped tone, a crack.
3. **Frozen lake.** The centre turns into reflecting ice; each piece's reflection rises out of it, the ice cracks and the reflections become real. Sound: deep ice groans, a crack.

Closest reference in kind: Corte do Entardecer (a cinematic cut) and the shatter of Lança.
Avoid: teleports: every pair travels through the centre point.

## 6. Art (reference sprites the team will draw in `art/`; sizes in board squares)
- `standing_mirror`: a tall mirror (2.5 x 3)
- `shard`: glass shards (0.2-0.5)
- `crack_overlay`: cracks (3 x 3)
- `glint`: a glint (0.3)

## 7. Acceptance
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video: anticipation before the action; one
      marked contact or climax frame with the sound's hit on it; the struck thing reacts as a body; secondary motion
      on everything that travels; eased arrival and exit; a climax element at least about 1.2 squares wide; own sound,
      one track per intensity (full, short, reduced motion: end pose, no camera, one sound).
- [ ] Own identity: no comic word burst; the climax comes from this card's theme; whatever pushes is behind what it
      pushes and whatever is thrown comes from a piece; a piece the card changes is ONE drawn piece.
- [ ] Every pair crosses through the centre, not by teleport.
- [ ] Pieces that stay show a brief reflection and remain.
- [ ] Videos: `dart run tool/capture.dart brokenmirror` for every moment and position of `scenario.json`, in the player view
      and with `--view rival`; `--intensity short` for the main moment; `dart run tool/side_by_side.dart brokenmirror sunsetcut`.
- [ ] `flutter test` green, with the kit's generic checks (declared length, kings untouched, short and reduced
      intensities, mono 22 050 Hz cues, contact frames change the screen); every position ends with every piece
      exactly on its `fen_after` square.
