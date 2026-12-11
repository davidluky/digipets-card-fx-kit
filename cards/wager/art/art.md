# art/ of card `wager`

Reference props drawn by us in the game's style (thick dark outline, flat cel shading, one highlight and one shadow tone). Do not redraw them: a volunteer who needs another prop asks in the pull request. No shadow is baked in (the effect draws it). Native size about 512 px on the longest side; transparent PNG; no text chunks.

## `chip_stack.png` (375 x 512 px)
- what: a stack of betting chips (drawn to show at 0.7; the brief says 0.5)
- size on the board: longest side 0.7 squares
- anchor: centre of the base of the stack, on the path
- redraw by the volunteer: nothing

## `croupier_rake.png` (512 x 208 px)
- what: a croupier's rake (1.2 x 0.3, drawn about 4:1)
- size on the board: longest side 1.2 squares
- anchor: centre of the crossbar, sweeping over the chips
- redraw by the volunteer: nothing

Not drawn: `chip` (0.15): a particle, drawn by code (reuse the chips of `chip_stack`); `card_back` (0.6 x 0.9): the workbench draws the cards.

`sheet.png`: the props at 96 px per square (top) and at 44 px per square (bottom), each on a cream and on a green square (capped at 3 squares), followed by two props of the game for scale.
