# The bar: what an excellent card effect has

Read from the game's seven best effects (films in `reference/`, sheets with
the time on each frame next to them). In this file **a size is in board
squares** and **a time is in ms**.

| film | what it is | sheet |
|---|---|---|
| `slipper` | a slipper is thrown at a piece: aim line, a 1400 ms flight with 2.5 turns, a comic burst | ![](reference/slipper_sheet12.png) |
| `timestop` | time stops: the board drains to grey, a big clock, the mover's army turns gold | ![](reference/timestop_sheet12.png) |
| `rocky` | a punch: a 153 ms recoil, the contact at 234 ms, the victim flies on an arc | ![](reference/rocky_sheet12.png) |
| `sunsetcut` | a sword cut: a painted sunset, three panels slide in, a slash, a 600 ms still | ![](reference/sunsetcut_sheet12.png) |
| `lightning` | a chain of lightning: storm clouds, a bolt, an electrocuted neighbour | ![](reference/lightning_sheet12.png) |
| `meteor` | a meteor mate: aim on the king, the fall, a ring, a title held ~2900 ms | ![](reference/meteor_sheet12.png) |
| `lance` | a pawn's lance: a coil, a dash, an impact with splinters | ![](reference/lance_sheet12.png) |
| `carousel` | the worked example of this kit | ![](reference/carousel_sheet12.png) |

The `carousel` film starts with the card's face (about 1400 ms); the effect
follows. The films are cropped to the board.

## 1. Mandatory: all seven references have these

1. **Anticipation before the action**, long enough to read. The floor is the
   punch's 153 ms recoil; the lance coils 380 ms, the slipper winds up 700,
   the time stop drains 700, the meteor aims ~950, the lightning storms 1100,
   the sunset cut takes 1800.
2. **One marked contact or climax instant**, readable in a single frame: a
   flash (the lightning: the whole board white at 72 % for 90 ms; the slipper:
   the struck square white for 120 ms; the meteor and the lance: the whole
   board), a burst (the punch's eight rays), or a dead stop with a jolt (the
   time stop: 3 px for 120 ms). **The sound's hit sits on that frame.**
3. **The struck thing reacts as a body**: it flies on an arc with tilt and
   scale (the punch: 0.32 rad, 1.12x, a -0.06 squash on landing), squashes
   (1.2 wide, 0.7 tall), splits, is electrocuted and bursts, shatters; the
   neighbours wobble (700 ms); the whole army turns gold.
4. **Everything that travels has secondary motion**: rotation, squash or
   stretch, an arc. Never a flat linear slide, never a hard cut between two
   drawings (no reference swaps frames; all motion is eased curves).
5. **Eased arrival and exit**: nothing pops; there is an out beat (the punch
   settles 135 ms; the camera eases back 1000 ms; the colour returns 700 ms;
   the clouds lift 600 ms).
6. **A climax element at least ~1.2 squares wide** (the punch's burst, the
   smallest of the seven); five of seven reach 2.4 squares or more (the
   burst 2.4, sparks 2.4, the clock ~3.5, the panels 8, the title ~7.5). It
   is a SOLID thing of about 1.2 squares or more: a body, a cloud, a wall, a
   wave, a burst of rays. A thin ring or a line does not count by itself, at
   any diameter.
7. **Its own sound, one track per intensity, synced to the beats**, and the
   Short and reduced-motion versions (reduced motion: the end pose, no
   camera, one sound).

Length is not the bar: 900 ms to 5000 ms are all excellent.

## 2. Signatures: optional, chosen by the story, numbers from the references

Optional means optional. Not every effect needs a camera push-in or a held
slow beat: several of the game's best effects have neither. Use one only when
your card's story asks for it; an effect that reads clearly on the whole board
at normal speed is just as good.

| ingredient | shown best by | number |
|---|---|---|
| camera push-in toward the action | slipper, lance, lightning | 1.15x / 1.12x / 1.12x; in ~600 ms, out 440-1000 ms. Rule: every actor of the beat stays on screen while pushed in |
| board shake at contact | lance, lightning, slipper, meteor | 9 px 240 ms / 7 px / 6 px 180 ms / 450 ms |
| whole-board colour change | time stop, sunset cut, lightning, meteor | grey 62 % in 700 ms; sunset; darkness |
| letterbox / cinema cut | sunset cut, lightning | panels 1200 ms |
| hold on the climax | sunset cut, slipper, meteor | 600 ms still; ~1100 ms; ~2900 ms; hit-stop 100-200 ms |
| aim mark before the act | slipper (dotted line), meteor (red glow + shadow) | the whole turn / ~950 ms |
| title plate | meteor (forged letters), lightning (banner) | ~7.5 squares wide |
| prop shadow on the board | slipper | |
| trail, speed lines | slipper, meteor, lance | |
| particles | stars and birds, petals (at most 7), sparks, rocks, splinters | |
| electrocution flips | lightning | 6 flips, 2-3 px jitter |
| slow motion | none uses a time-scale | slowness is a long eased flight (1400 ms) or a still (600 ms) |
| sprite-sheet frame animation | none uses it | code-drawn paint or placed art moved by curves |

The shared helpers in `workbench/lib/fx/` carry these numbers (camera push
1.15x, shake 6 px for 180 ms, square flash 120 ms).

## 3. Own identity

- **A comic word burst belongs to one effect of the game** (the slipper). No
  other effect ends with one.
- **The climax comes from the card's own theme.** The carousel's climax is
  its canopy, lights, ring and confetti; a pool card would end in a pocket
  and the clack of balls; a trapdoor card on a stage trap; a key card on a
  padlock. Invent new things that look excellent, fluid, beautiful and fun.
- **Every action makes physical sense.** What pushes is BEHIND what is
  pushed, on the line of travel (a cue aimed down that sends a piece up was
  rejected). What is thrown comes FROM somebody (a key that appears "from
  nowhere" was rejected: the king must throw it).
- **A piece changed by a card is ONE drawn piece**, never a piece with an
  image laid over it (a knight with a cloak pasted on it was rejected).

## 4. What gets a pull request rejected

- Any of the seven mandatory ingredients missing from the video.
- A comic word burst; a climax borrowed from another effect.
- A red `flutter test` or a weakened check.
- Text in a sprite or in paint.
- A king covered, a piece not on its `fen_after` square at the end.
- A prop that comes from nowhere or moves against physics.
- Files changed outside the card's folders without a reason.
- No videos, or videos that are not the workbench's own captures.
