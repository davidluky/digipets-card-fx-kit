# AGENTS.md: building one card effect

You are building the **board effect** of one chess card: the animation (code,
sprites, sounds) that plays on the board when the card is used. You do not
need the game. Everything you need is in this repository. Read this file
whole, then `BAR.md`.

## The workflow

1. **Pick a card** whose status is `open` in `cards/STATUS.md`. Open a
   "claim a card" issue (see CONTRIBUTING.md).
2. **Read its brief**: `cards/<id>/CARD.md` (the rule, the moments that need
   an effect, three identity directions, the art list, the acceptance) and
   `cards/<id>/scenario.json` (the positions your effect must play on).
3. **Watch the references**: `reference/*.mp4` and their 12 fps sheets
   (`*_sheet12.png`, the time in ms on each frame). The brief names the
   closest one. Watch the worked example too:
   `workbench/lib/examples/carousel/carousel_fx.dart` and `reference/carousel.mp4`.
4. **Write a storyboard** before any code: the beats with their ms (the
   anticipation, the contact, the climax, the out), what moves, what the
   camera does, which sound lands on which frame. Put it at the top of your
   effect file as a comment, like the Carousel's.
5. **Build** in `workbench/lib/cards/<id>/<id>_fx.dart` (one class extending
   `ChessFxEffect`), add one line to `workbench/lib/cards/registry.dart`, put
   your sounds in `workbench/assets/sounds/` (see "Sounds") and use the
   sprites of `cards/<id>/art/` (see "Art").
   Branch on `scenario.moment` (the brief's moment key: `played`, `hidden`,
   `slip` ...), never on "ops is empty"; give each moment its own length with
   `lengthMsFor`.
6. **Capture**: `dart run tool/capture.dart <id>`, then with `--view rival`,
   `--intensity short` and `--intensity minimal`; and
   `dart run tool/side_by_side.dart <id> <reference> --at <ms of your contact>`.
   Look at every sheet frame by frame, the reduced-motion one too, and LISTEN
   to the sounds. The capture prints the MAIN CAPTURE for the pull request:
   `build/capture/<id>.mp4` (the first position of the first moment); attach
   it first, then the others.
7. **Self-review** against `BAR.md` (the seven mandatory ingredients, own
   identity) and the ten mistakes below. Fix, capture again.
8. **Check**: `dart run tool/check.dart` must be green. It first copies the
   art (`sync_art` for every card folder under `lib/cards/`), then runs
   `flutter analyze` and `flutter test` (the generic checks on your effect).
   Run it, not a bare `flutter analyze`: until the art is copied, a pubspec
   line `- assets/fx/<id>/` is a warning.
9. **Open the pull request** with the template filled in and the videos
   attached (drag the mp4 files into the pull request text; do not commit
   them).

All commands run in `workbench/`, with `dart run tool/...` (not `flutter
run`). The first run needs the network: `flutter pub get` downloads the
packages. `flutter pub get` may rewrite `workbench/pubspec.lock`: do not
commit it. Set your git name and e-mail before the first commit
(`git config user.name ...`, `git config user.email ...`).
All commands run in `workbench/`. Flutter 3.32.0 or newer (tested with 3.32.0
and 3.44.6); ffmpeg on the PATH.

Day one, before writing anything: `dart run tool/capture.dart <id> --effect hello`
films every position of your card with the hello effect, so you see the boards.

## The contract (workbench/lib/fx/fx_contract.dart)

An effect is a pure function of ONE clock. The workbench owns the clock, the
board, the hands of cards, the camera and the sound.

| name | what it is |
|---|---|
| `ChessFxEffect` | your class: `id`, `lengthMs`, `sprites`, `hides`, `hidesCards`, `cues`, `contactMs`, `drive`, `layers` |
| `lengthMs`, `lengthMsFor(scenario)` | the length at full intensity, ms; `lengthMsFor` gives one moment its own length (a trap being set 1100, its firing 2800; default `lengthMs`). Curta plays the same beats in `shortShare` (0.55) of the time |
| `ChessObserverIntensity` | `full`, `short` (Curta), `minimal` (reduced motion: the end pose, no camera, ONE sound) |
| `FxFrame` | one frame: `ms` (0..lengthMs, always on the full-length timeline), `s` (square size, px), `at(square)`, `frac(square)`, `whiteAtBottom`, `view`, `scenario`, `still`, `camera`, `wobble(square, turn:, shift:)`, `cardRect(hand, index)` |
| `FxScenario` | one position of scenario.json: `moment` (the moment's key) and `momentTitle`, `id` (P1, P2 ...), `view`, `before`/`after` (square -> piece letter), `ops`, `moved`, `squares` (the focus squares), `choices` (the brief's `action.choices` map, e.g. `{"peel": "a4", "intended": "a8-a2"}`: the card's CARD.md and scenario.json name its keys), `whiteKing`, `blackKing`, `tags`, `cards` |
| `hides(scenario)` | squares whose real piece the board hides during the effect; you draw those pieces yourself. The board shows the position AFTER the card |
| `cues(scenario, intensity)` | `FxCue(name, ms)`: `assets/sounds/<name>.ogg`, mono, 22 050 Hz, each hit on its contact frame |
| `contactMs(scenario)` | the ms of each contact (a hit, a landing, the climax); the screen must change on that very frame |
| `drive(frame)` | called each tick before `layers`: `frame.camera?.set(zoom, focus, shake)`, `frame.wobble(...)` |
| `layers(frame)` | your drawing: `Positioned` sprites and pieces, `Positioned.fill(CustomPaint(painter: ChessFxPaint(...)))` |

Helpers (use these before writing your own with the same job):
`chessCardSquareCenter(square, s, whiteAtBottom)` (a square's centre where
you have no frame, e.g. in `hides`) in `board/chess_square.dart`;
`chessPieceShare` (a piece is 0.889 of a square wide) in
`board/chess_board_view.dart`;
`fxSprite` (its width argument is the sprite's LONGEST side; a wide or tall
image keeps its proportions), `fxSpriteAsset`, `fxPiece` (a piece with scale, tilt, squash),
`fxCard` (a hand card, face or back, with flip and tilt) in `fx_sprites.dart`;
`fxSpan`, `fxSwell`, `fxEaseIO`, `fxEaseOut`, `fxEaseArrive`, `fxFit` in
`fx_motion.dart`; `chessFxCameraPush`, `chessFxCameraShake`,
`chessFxCameraPushZoom` (1.15x), `ChessFxCamera` in `chess_fx_camera.dart`;
`chessFxAimDots`, `chessFxShadowRect`, `chessFxShadowColor`,
`chessFxHitFlash`, `chessFxSpeedLines`, `ChessFxVignette`, `ChessFxPaint` in
`chess_fx_cinema.dart`.

Coordinates: px, (0, 0) at the board's top-left corner as the watcher sees
it. `f.at('e4')` is a square's centre. Never compute squares yourself: the
rival sees the board turned around, and `f.at` knows it.

### Hello effect (compiles; it is `lib/examples/hello/hello_fx.dart`)

```dart
// HELLO EFFECT: the first square's piece hops; on landing a flash and a ring.
import 'package:flutter/material.dart';

import '../../board/chess_board_view.dart';
import '../../fx/chess_fx_cinema.dart';
import '../../fx/fx_contract.dart';
import '../../fx/fx_motion.dart';
import '../../fx/fx_sprites.dart';

class HelloFx extends ChessFxEffect {
  const HelloFx();
  static const _hit = 500; // the contact: landing, flash, ring, sound
  @override String get id => 'hello';
  @override int get lengthMs => 1100;
  @override
  Set<String> hides(FxScenario s) => s.squares.take(1).toSet();
  @override
  List<FxCue> cues(FxScenario s, ChessObserverIntensity i) => [
    FxCue('chess_carousel_pop', i == ChessObserverIntensity.minimal ? 0 : _hit + .0),
  ];
  @override
  List<int> contactMs(FxScenario s) => const [_hit];
  @override
  List<Widget> layers(FxFrame f) {
    if (f.scenario.squares.isEmpty) return const []; // nothing to hop
    final q = f.scenario.squares.first, c = f.at(q), ms = f.ms;
    final hop = fxSwell(ms, 150, _hit) * f.s * .4; // up and down, lands fast
    final squash = fxSwell(ms, _hit, _hit + 180), ring = fxSpan(ms, _hit, _hit + 500);
    final paint = ChessFxPaint((canvas, _) {
      chessFxHitFlash(canvas, c, f.s, ms - _hit, Paint());
      if (ms < _hit || ring >= 1) return;
      canvas.drawCircle(c, f.s * (.5 + fxEaseOut(ring)), Paint()..style = PaintingStyle.stroke
        ..strokeWidth = f.s * .12 * (1 - ring)..color = Colors.amber.withValues(alpha: 1 - ring));
    });
    return [
      Positioned.fill(child: CustomPaint(painter: paint)),
      fxPiece(f.scenario.after[q], c - Offset(0, hop), f.s * chessPieceShare,
          sx: 1 + .2 * squash, sy: 1 - .3 * squash),
    ];
  }
}
```

## Scenarios, hands, art, kings

- `cards/<id>/scenario.json`: every moment (played, armed, triggered,
  expires, rival ...) with two or three positions: `fen_before`, the
  `action` with its `ops` (the notation is explained in the file's
  `ops_legend`), `fen_after`, both kings, `tags` (edge, king_adjacent).
  The capture plays EVERY position. Your effect must end with every piece
  exactly on its `fen_after` square (a generic check verifies it).
- Hands: when a position has a `cards` block (owner_hand, rival_hand,
  taken_index ...), the stage draws the two hands as placeholder cards: the
  watcher's own hand below the board, the other one above. Address a card
  with `f.cardRect(FxHand.rival, i)`, hide it from the strip with
  `hidesCards`, and draw it yourself with `fxCard(...)` (take a card, show a
  card, move it from one hand to the other).
- Art: the team draws reference sprites in `cards/<id>/art/` (transparent
  PNGs, each named in `art.md`; `sheet.png` is an overview, not a sprite).
  `dart run tool/sync_art.dart <id>` (run by the check and by the capture)
  copies the PNGs `art.md` names into `workbench/assets/fx/<id>/`. That
  folder is GENERATED and git-ignored: do not commit it. Add
  `- assets/fx/<id>/` to `pubspec.yaml`, list the names in `sprites`, and use
  them by name: `fxSprite(fxSpriteAsset(id, 'banana_peel'), centre, width)`.
  A prop you need that is not there: draw it in code, or ask in the pull
  request.
- Kings: nothing may cover a king's square for more than 7 frames (120 ms).
  Kings your effect hides (`hides`) are yours to animate. A card that
  animates the kings in another way declares it in
  `cards/<id>/checks.json`: `{"kings_may_be_covered": true, "why": "..."}`.

## Views: who is watching

- `player`: the card's OWNER watches (the board as the owner sees it; the
  owner's hand below).
- `rival`: the OTHER player watches. The board is turned around AND hidden
  information stays hidden: a trap set face down shows nothing to the rival
  until it fires; a card taken from the rival's hand shows its back to the
  owner. Read `f.view` for this.
- `--view rival` replays every position of the card from the rival's side
  (the positions of a moment named `rival` are already the rival's view).
- You may draw what the brief's `choices` describe (an aim line to the move
  the piece intended), but the effect must END on the `fen_after` board.

## Sounds

- Name them `chess_<id>_<what>.ogg` (e.g. `chess_bananapeel_squeak.ogg`), in
  `workbench/assets/sounds/`: mono, 22 050 Hz, Ogg Vorbis.
- From any wav: `ffmpeg -i in.wav -ac 1 -ar 22050 -c:a libvorbis -q:a 4 chess_<id>_<what>.ogg`
- A simple synthesised hit (a 120 ms falling thump):
  `ffmpeg -f lavfi -i "sine=frequency=180:duration=0.12" -af "afade=t=out:st=0:d=0.12,volume=4" -ac 1 -ar 22050 -c:a libvorbis chess_<id>_hit.ogg`
  (no libvorbis in your ffmpeg? `-c:a vorbis -strict -2` uses the built-in encoder.)
- Listen to your sounds; if your tools cannot play audio, say so in the pull
  request.

## Camera

A push-in must keep every actor of the beat on screen: the piece that moves,
what it hits, what it throws. Push toward the middle of the action, not one
end of it, or push less. The tests print a `WARNING ... camera:` line (not a
failure) when a focus square or a piece you draw leaves the screen while the
camera is pushed in.

## Side by side

The reference films start with their own lead-in (the card's face, a pause).
`dart run tool/side_by_side.dart <id> <reference> --at <ms>`, where `<ms>` is
your effect's main contact in your capture, shifts your film so the two
contacts meet; each reference's contact ms is in `reference/README.md`.

## The generic checks (`flutter test`, on every effect in the registry)

The clock ends at the declared length (and at its Curta share); every
intensity and view plays without throwing; reduced motion plays at most one
sound; every sound cue exists and is mono 22 050 Hz Ogg; every sprite exists
and its folder is in pubspec.yaml; no king is covered for more than 7 frames;
each contact frame changes the screen at least as much as the frame before it;
every position ends with every piece on its `fen_after` square. Lengths are
per position (`lengthMsFor`). The camera check only warns.

## The ten most likely mistakes

1. **A comic word burst** ("POW!", "PLAFT!"). It belongs to one effect of the
   game only. Your climax comes from your card's own theme.
2. **Hard cuts between two drawings.** Nothing appears or vanishes in one
   frame except a flash; everything eases in and out (`fxEaseOut`, `fxSwell`).
3. **Sounds off the contact frame.** The cue's ms is the contact's ms
   (`fxEaseArrive` makes a hit arrive at speed exactly then).
4. **Covering a king** with a sprite, a cloud or a glow for more than a blink.
5. **An effect that only works at full intensity.** Curta must read in 55 % of
   the time; reduced motion is the end pose with one sound and no camera.
6. **A prop that comes from nowhere or points the wrong way.** What is thrown
   comes from a piece; what pushes is behind what it pushes, on the line of
   travel.
7. **An image laid over a piece.** A piece changed by a card is ONE drawn
   piece (`fxPiece` with tint, scale, squash), never a piece with a picture on it.
8. **Text baked in one language.** No words in sprites or paint: the game is
   played in several languages.
9. **Sprites that do not read at 44 px.** A square is about 44 px on a phone:
   strong silhouettes, thick outlines, few details.
10. **An effect longer than its story.** The references run 900 to 5000 ms;
    every beat must earn its time.

## What you may not do

Change anything outside `workbench/lib/cards/<id>/`, `workbench/assets/`,
`cards/<id>/`, the one registry line and the one pubspec line, unless the
pull request explains why. Do not add packages. Do not weaken a check.
