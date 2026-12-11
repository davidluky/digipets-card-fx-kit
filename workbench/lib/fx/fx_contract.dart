// THE EFFECT CONTRACT. Every card effect is a [ChessFxEffect]: a pure
// function of ONE clock in ms, with a declared length, three intensities,
// its sounds as named cues at given times, and its contact instants. The
// workbench (fx_stage.dart) owns the clock, the board, the hands, the camera
// and the sound; the effect only answers "what is on screen at ms?".
import 'dart:ui' show Offset, Rect;

import 'package:flutter/widgets.dart' show Widget;

import '../board/chess_square.dart';
import 'chess_fx_camera.dart';

/// How much of an effect plays.
/// - full: the whole effect.
/// - short ("Curta"): the same beats in [ChessFxEffect.shortShare] of the
///   time (the clock runs faster; your code still sees full-length ms).
/// - minimal (reduced motion): the end pose only, no camera, one sound.
enum ChessObserverIntensity { full, short, minimal }

/// Who is watching: the card's owner (player) or the other side (rival).
enum FxView { player, rival }

/// The two hands of cards: the owner's and the rival's.
enum FxHand { owner, rival }

/// A sound: the file assets/sounds/[name].ogg (mono, 22 050 Hz), started at
/// [ms] on the full-length clock (the stage scales it for Curta).
class FxCue {
  const FxCue(this.name, this.ms);
  final String name;
  final double ms;

  @override
  String toString() => 'FxCue($name @ $ms ms)';
}

/// One position of a card's scenario.json (see cards/README.md): the board
/// before and after the card, what the card did, the kings, the hands.
class FxScenario {
  FxScenario({
    required this.beforeFen,
    required this.afterFen,
    this.moment = 'played',
    this.momentTitle = '',
    this.id = 'P1',
    this.label = '',
    this.view = FxView.player,
    this.casterWhite = true,
    this.by = 'white',
    this.ops = const [],
    this.choices = const {},
    this.squares = const [],
    this.moved = const [],
    this.captured = const [],
    this.tags = const [],
    this.cards,
  }) : before = fenPieces(beforeFen),
       after = fenPieces(afterFen);

  factory FxScenario.fromJson(
    Map<String, Object?> j, {
    String moment = '',
    String momentTitle = '',
    bool ownerWhite = true,
  }) {
    final action = (j['action'] as Map?)?.cast<String, Object?>() ?? const {};
    List<String> strings(Object? l) => [for (final x in l as List? ?? []) '$x'];
    return FxScenario(
      moment: moment,
      momentTitle: momentTitle,
      id: j['id'] as String? ?? 'P1',
      label: j['label'] as String? ?? '',
      view: (j['view'] as String? ?? 'player') == 'rival'
          ? FxView.rival
          : FxView.player,
      beforeFen: j['fen_before'] as String,
      afterFen: j['fen_after'] as String,
      casterWhite: ownerWhite,
      by: action['by'] as String? ?? (ownerWhite ? 'white' : 'black'),
      ops: strings(action['ops']),
      choices: (action['choices'] as Map?)?.cast<String, Object?>() ?? const {},
      squares: strings(j['focus_squares']),
      moved: [
        for (final m in j['moved'] as List? ?? [])
          (from: '${(m as List)[0]}', to: '${m[1]}', what: '${m[2]}'),
      ],
      captured: [for (final c in j['captured'] as List? ?? []) c],
      tags: strings(j['tags']),
      cards: (j['cards'] as Map?)?.cast<String, Object?>(),
    );
  }

  /// The MOMENT of the brief this position belongs to: its key (played,
  /// armed, hidden, slip, triggered, expires, rival ...) and its title.
  /// Branch on [moment] (never on "ops is empty").
  final String moment;
  final String momentTitle;

  /// The position id within the moment (P1, P2 ...).
  final String id;
  final String label;

  /// The view this position is meant to be seen from.
  final FxView view;

  final String beforeFen;
  final String afterFen;

  /// The side that owns the card (White in every brief).
  final bool casterWhite;

  /// The side that acts in this position ('white' or 'black').
  final String by;

  /// The board operations, in the notation of the brief's ops_legend.
  final List<String> ops;

  /// The brief's action.choices, as written in scenario.json: what the
  /// player chose and what the card prevented, e.g. {"peel": "a4",
  /// "intended": "a8-a2"}. Each CARD.md / scenario.json names its keys.
  final Map<String, Object?> choices;

  /// The squares the action is about (the brief's focus_squares).
  final List<String> squares;

  /// The pieces that moved: from, to, and a description.
  final List<({String from, String to, String what})> moved;

  /// What was captured, as the brief lists it.
  final List<Object?> captured;

  /// edge, king_adjacent, ...
  final List<String> tags;

  /// The hands of cards, for the cards that deal with them (owner_hand,
  /// rival_hand, taken_index ...), else null: no hands drawn.
  final Map<String, Object?>? cards;

  /// square -> piece letter, before and after the card.
  final Map<String, String> before;
  final Map<String, String> after;

  /// A short name: <moment>-<id>.
  String get name => '$moment-$id';

  /// How many cards each hand holds at the start (0 when not given).
  int handSize(FxHand h) {
    final c = cards;
    if (c == null) return 0;
    final v = h == FxHand.owner
        ? c['owner_hand'] ?? c['owner_hand_before']
        : c['rival_hand'];
    return v is int ? v : 0;
  }

  /// Where the kings are (after the card; before it if a king is gone).
  String? get whiteKing =>
      kingSquare(after, white: true) ?? kingSquare(before, white: true);
  String? get blackKing =>
      kingSquare(after, white: false) ?? kingSquare(before, white: false);

  /// The orientation of the board for [view].
  bool whiteAtBottom(FxView view) =>
      view == FxView.player ? casterWhite : !casterWhite;
}

/// One frame of an effect: everything it may read, and the hooks it may use.
/// Coordinates are in px with (0, 0) at the board's top-left corner; the
/// hands, when shown, lie one square above and below the board.
class FxFrame {
  FxFrame({
    required this.ms,
    required this.lengthMs,
    required this.s,
    required this.whiteAtBottom,
    required this.scenario,
    required this.intensity,
    this.view = FxView.player,
    this.camera,
  });

  /// The clock, 0 .. [lengthMs], on the FULL-length timeline at every
  /// intensity (at minimal it is [lengthMs]: the end pose).
  final double ms;
  final int lengthMs;

  /// The square size in logical px; the board is 8 * s wide.
  final double s;
  final bool whiteAtBottom;
  final FxScenario scenario;
  final ChessObserverIntensity intensity;
  final FxView view;

  /// The board camera (null at reduced motion: no camera then).
  final ChessFxCamera? camera;

  /// Reduced motion: draw the end pose, no camera.
  bool get still => intensity == ChessObserverIntensity.minimal;

  /// True when the stage draws the two hands of cards.
  bool get hands => scenario.cards != null;

  /// The centre of [square] in px, as this watcher sees the board.
  Offset at(String square) => chessCardSquareCenter(square, s, whiteAtBottom);

  /// [square]'s centre as a fraction of the stage (the camera's focus).
  Offset frac(String square) {
    final p = at(square);
    return hands
        ? Offset(p.dx / (8 * s), (p.dy + s) / (10 * s))
        : Offset(p.dx / (8 * s), p.dy / (8 * s));
  }

  /// The rect of card [index] (0 = leftmost) of hand [hand], in px. The
  /// watcher's own hand is below the board, the other one above.
  Rect cardRect(FxHand hand, int index) {
    final n = scenario.handSize(hand);
    final mine = (hand == FxHand.owner) == (view == FxView.player);
    final w = s * fxCardWidth, h = s * fxCardHeight, step = s * fxCardStep;
    final x = 4 * s + (index - (n - 1) / 2) * step;
    final y = mine ? 8.5 * s : -.5 * s;
    return Rect.fromCenter(center: Offset(x, y), width: w, height: h);
  }

  final Map<String, ({double turn, Offset shift})> wobbles = {};

  /// Makes the board's own piece on [square] wobble this frame ([turn] in
  /// radians about its foot, [shift] in px). Call it from drive().
  void wobble(String square, {double turn = 0, Offset shift = Offset.zero}) =>
      wobbles[square] = (turn: turn, shift: shift);
}

/// The placeholder cards of the hand strips (sizes in squares).
const double fxCardWidth = .7, fxCardHeight = .95, fxCardStep = .8;

/// A card's board effect.
abstract class ChessFxEffect {
  const ChessFxEffect();

  /// The card id (the folder name under lib/cards/ and cards/).
  String get id;

  /// The length at full intensity, ms.
  int get lengthMs;

  /// The length for one position, ms (default [lengthMs]): moments of
  /// different weight may differ (a trap being set 1100, its firing 2800).
  int lengthMsFor(FxScenario s) => lengthMs;

  /// Curta's share of the time.
  double get shortShare => .55;

  /// The clock's real length at [i] for [s] (Curta and reduced motion are
  /// short).
  int playMs(ChessObserverIntensity i, [FxScenario? s]) {
    final n = s == null ? lengthMs : lengthMsFor(s);
    return i == ChessObserverIntensity.full ? n : (n * shortShare).round();
  }

  /// Where the sprites are: assets/fx/<id>/ (generated from
  /// cards/<id>/art/ by tool/sync_art.dart).
  String get spriteDir => 'assets/fx/$id';

  /// The sprite file names (without .png) under assets/fx/<id>/ (copied
  /// there from cards/<id>/art/ by tool/sync_art.dart).
  List<String> get sprites => const [];

  /// Squares whose real piece the board hides for the whole effect (the
  /// effect draws those pieces itself). During the effect the board shows
  /// the position AFTER the card minus these squares.
  Set<String> hides(FxScenario s) => const {};

  /// Cards of the hands the strip hides for the whole effect (the effect
  /// draws them itself with fxCard), as (hand, index).
  Set<(FxHand, int)> hidesCards(FxScenario s) => const {};

  /// The sounds and when they start (full-length ms). At minimal: one cue.
  List<FxCue> cues(FxScenario s, ChessObserverIntensity i);

  /// The contact instants (full-length ms): a hit, a landing, the climax.
  /// Each one must change the screen on that very frame, with its sound.
  List<int> contactMs(FxScenario s);

  /// Called on every tick BEFORE [layers]: move the camera, wobble pieces.
  void drive(FxFrame f) {}

  /// What the effect draws over the board at [f]: Positioned widgets
  /// (sprites, pieces, cards) and Positioned.fill(CustomPaint(...)) layers.
  List<Widget> layers(FxFrame f);
}
