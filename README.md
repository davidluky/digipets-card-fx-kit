# DigiPets card effects kit

A small kit for building the **board effects of new chess cards** for the
DigiPets chess game. It is not the game: it holds a tiny Flutter workbench (a
chess board on which one effect plays by itself and is filmed), the effect
contract, a few shared drawing helpers, one complete worked example (the
Carousel), the quality bar, reference films of the game's best effects, and
one folder per card with its brief.

Point your coding AI at `AGENTS.md`. Humans: read `BAR.md` and
`CONTRIBUTING.md`, look at `reference/`, pick a card in `cards/STATUS.md`.

Requirements: Flutter **3.32.0 or newer** (tested with 3.32.0 and 3.44.6;
the game is built with 3.32.0) and ffmpeg on the PATH.

```
cd workbench
flutter pub get
flutter test                          # the harness and the checks on every effect
dart run tool/capture.dart carousel   # films the example -> build/capture/
```

## License

All rights reserved. This is not open source: the kit, its art, its sounds and
the card designs may be used only to build and send a contribution to this
repository. See `LICENSE`.

## Resumo em português

Licença: todos os direitos reservados. Não é código aberto: o kit só pode ser
usado para criar e enviar uma contribuição a este repositório (veja `LICENSE`).


Kit para criar os **efeitos de tabuleiro de cartas novas** do xadrez do
DigiPets. Não é o jogo: tem uma bancada Flutter mínima (um tabuleiro onde o
efeito toca sozinho e é filmado), o contrato do efeito, ajudantes de desenho,
um exemplo completo (o Carrossel), o padrão de qualidade (`BAR.md`), vídeos de
referência e uma pasta por carta. Aponte a sua IA para o `AGENTS.md`, escolha
uma carta em `cards/STATUS.md`, siga o `CONTRIBUTING.md` e abra um pull request
com os vídeos.
