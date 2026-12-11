# Cards

One folder per card: `cards/<id>/`.

| file | what it is |
|---|---|
| `CARD.md` | the brief: names, the rule in plain words, the moments that need an effect, identity directions, the art list, the acceptance |
| `scenario.json` | the positions the effect must play on (the capture plays every one) |
| `art/` | reference sprites drawn by the team (transparent PNG) and `art.md` (what each is, its size in squares) |
| `checks.json` | optional: `{"kings_may_be_covered": true, "why": "..."}` for a card that animates the kings |

`_sample/` is the worked example (the Carousel) in exactly this format.
`STATUS.md` lists every card and its status (open / claimed / in review / done).

## scenario.json

```
{
 "card": "<id>", "owner": "white",
 "ops_legend": { "e2-e4": "...", "xd5": "...", "+Qe5": "...", "=Qh3": "...",
                 "a1<>h8": "...", "rot:a3": "...", "gale:4:right": "...", "mirror": "..." },
 "moments": [
  { "key": "played", "title": "...", "when": "...",
    "same_as": "<another moment>", "use": "before|replay",   (optional)
    "positions": [
     { "id": "P1", "label": "...", "view": "player|rival",
       "fen_before": "...", "fen_after": "...",
       "action": { "by": "white|black", "what": "...", "choices": {...}, "ops": ["a8-a4"] },
       "moved": [["a8", "a4", "black rook"]], "captured": [], "removed": [], "placed": [], "changed": [],
       "kings": { "before": {"white": "g1", "black": "g8"}, "after": {...} },
       "focus_squares": ["a2", "a4", "a8"], "tags": ["edge", "king_adjacent"],
       "cards": { "rival_hand": 4, "owner_hand": 3, "taken_index": 2 }     (cards that use hands)
     } ] } ] }
```

White is always the card's owner. The `ops_legend` in each file explains the
notation; the effect shows the result, never the notation.
