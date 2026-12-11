# Reference films

Captures of the game's best effects, cropped to the board, 60 fps, each with
a sheet at 12 frames per second and the time (ms) on each frame. Use the
names with `dart run tool/side_by_side.dart <card id> <name>`.

| name | what to learn from it |
|---|---|
| `slipper` | the aim line, a long eased flight with turns, the prop's shadow, the camera push-in and shake at the impact. Its comic word burst belongs to it alone. |
| `timestop` | a whole-board colour change and a big themed object (a clock) as the climax; no camera. |
| `rocky` | timing: a 153 ms recoil, the contact at 234 ms, the victim on an arc with tilt and scale. The card's face shows first (about 2000 ms). |
| `sunsetcut` | a cinema cut: panels, a painted sky, a slash, a 600 ms still. The card's face shows first. |
| `lightning` | storm, bolt, flash, the electrocuted neighbour. Cut from a montage: its first and last frames may belong to the effects before and after it. |
| `meteor` | aim on the king, the fall, the ring, a title held about 2900 ms. Cut from a montage (same note). |
| `lance` | coil, dash, impact, splinters, all in 1400 ms. Cut from a montage (same note). |
| `carousel` | the worked example as the game plays it (the card's face first, about 1400 ms). |

## Contact instants (for `side_by_side --at`)

The ms of each film's sharpest change: the frame that differs most from
the one before it (measured on 90 x 90 grey frames). For most films it is
the hit or the flash; for `rocky` and `sunsetcut` it may be the card face
leaving or a panel cut, so check it on the sheet.

| film | contact ms |
|---|---|
| `slipper` | 2133 |
| `timestop` | 1800 |
| `rocky` | 1933 |
| `sunsetcut` | 3933 |
| `lightning` | 1517 |
| `meteor` | 1267 |
| `lance` | 450 |
| `carousel` | 3300 |
