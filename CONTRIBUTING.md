# Contributing

## Claim a card

1. Find a card with status `open` in `cards/STATUS.md`.
2. Open an issue with the "Claim a card" template. A maintainer sets the
   status to `claimed` (one card per person at a time; a claim with no pull
   request after 14 days goes back to `open`).

## Build it

Follow `AGENTS.md`. Work only in `workbench/lib/cards/<id>/`,
`workbench/assets/`, `cards/<id>/`, one line of `lib/cards/registry.dart` and
one line of `pubspec.yaml`.

## Pull request checklist

- [ ] `dart run tool/check.dart` is green (analyze and every test).
- [ ] The storyboard is at the top of the effect file (beats with their ms).
- [ ] The seven mandatory ingredients of `BAR.md`, each visible in the video.
- [ ] Own identity: no comic word burst; the climax comes from the card's
      theme; props come from somebody and push from behind; a changed piece is
      one drawn piece.
- [ ] Videos attached: every position (`dart run tool/capture.dart <id>`),
      the rival view (`--view rival`), Curta (`--intensity short`), and one
      side by side with the closest reference.
- [ ] Sounds: mono, 22 050 Hz, Ogg; each hit on its contact frame; made by
      you or free to use (say where they come from).
- [ ] No text in sprites or paint; sprites read at 44 px.

## Your contribution

Your work is a donation: by opening a pull request you agree that the team
may use, change and ship it in the game, and you confirm that you have the
right to give it (your own code, sounds and drawings, or material free for
this use). You are credited by the name you write in the pull request.

This repository is not open source. `LICENSE` has the exact terms: all rights
reserved; you may use the kit only to build and send a contribution here.
