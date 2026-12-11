// The workbench stage: the board and ONE effect over it, driven by one clock.
// Live (sampleMs == null): an AnimationController runs the effect once (or in
// a loop) and fires its sound cues. Sampled (sampleMs given): a fixed frame,
// for tests and the capture tool.
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../board/chess_board_view.dart';
import 'chess_fx_camera.dart';
import 'fx_contract.dart';
import 'fx_sprites.dart';

class FxStage extends StatefulWidget {
  const FxStage({
    super.key,
    required this.effect,
    required this.scenario,
    this.view = FxView.player,
    this.intensity = ChessObserverIntensity.full,
    this.sampleMs,
    this.showBoard = true,
    this.useCamera = true,
    this.loop = false,
    this.onDone,
    this.onCue,
  });

  final ChessFxEffect effect;
  final FxScenario scenario;
  final FxView view;
  final ChessObserverIntensity intensity;

  /// A fixed moment of the REAL clock in ms (0 .. effect.playMs(intensity));
  /// null plays live.
  final double? sampleMs;

  /// False draws the effect's layers alone (the king check uses it).
  final bool showBoard;
  final bool useCamera;
  final bool loop;

  /// Called once when the clock reaches the end (live only).
  final VoidCallback? onDone;

  /// Called when a sound cue starts (live only): name, real ms.
  final void Function(String cue, double ms)? onCue;

  @override
  State<FxStage> createState() => FxStageState();
}

class FxStageState extends State<FxStage> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _realMs),
  );
  final ChessFxCamera camera = ChessFxCamera();
  int _nextCue = 0;
  late List<FxCue> _cues;

  int get _realMs => widget.effect.playMs(widget.intensity, widget.scenario);

  double get _scale => widget.intensity == ChessObserverIntensity.full
      ? 1
      : widget.effect.shortShare;

  @override
  void initState() {
    super.initState();
    _cues = List.of(widget.effect.cues(widget.scenario, widget.intensity))
      ..sort((a, b) => a.ms.compareTo(b.ms));
    _c.addListener(_tick);
    _c.addStatusListener((s) {
      if (s != AnimationStatus.completed) return;
      widget.onDone?.call();
      if (widget.loop && mounted) {
        _nextCue = 0;
        _c.forward(from: 0);
      }
    });
    if (widget.sampleMs == null) _c.forward();
  }

  void _tick() {
    final real = _c.value * _realMs;
    while (_nextCue < _cues.length &&
        _cues[_nextCue].ms * _scale <= real + .5) {
      widget.onCue?.call(_cues[_nextCue].name, _cues[_nextCue].ms * _scale);
      _nextCue++;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _c.dispose();
    camera.dispose();
    super.dispose();
  }

  /// The effect's clock (full-length ms) at the real time [real].
  double effectMs(double real) =>
      widget.intensity == ChessObserverIntensity.minimal
      ? widget.effect.lengthMsFor(widget.scenario).toDouble()
      : (real / _scale)
          .clamp(0, widget.effect.lengthMsFor(widget.scenario))
          .toDouble();

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final fx = widget.effect;
      final sc = widget.scenario;
      final hands = sc.cards != null;
      final s = hands
          ? math.min(box.biggest.width / 8, box.biggest.height / 10)
          : box.biggest.shortestSide / 8;
      final wab = sc.whiteAtBottom(widget.view);
      final real = widget.sampleMs ?? _c.value * _realMs;
      final still = widget.intensity == ChessObserverIntensity.minimal;
      final cam = widget.useCamera && !still ? camera : null;
      final f = FxFrame(
        ms: effectMs(real),
        lengthMs: fx.lengthMsFor(sc),
        s: s,
        whiteAtBottom: wab,
        scenario: sc,
        intensity: widget.intensity,
        view: widget.view,
        camera: cam,
      );
      final done = widget.sampleMs == null && _c.isCompleted && !widget.loop;
      camera.rest();
      if (!done) fx.drive(f);
      final hiddenCards = done ? const <(FxHand, int)>{} : fx.hidesCards(sc);
      final board = Stack(
          clipBehavior: Clip.none,
          children: [
            if (widget.showBoard)
              Positioned.fill(
                child: ChessBoardView(
                  pieces: sc.after,
                  whiteAtBottom: wab,
                  hidden: done ? const {} : fx.hides(sc),
                  wobble: f.wobbles,
                ),
              ),
            if (widget.showBoard && hands)
              for (final h in FxHand.values)
                for (var i = 0; i < sc.handSize(h); i++)
                  if (!hiddenCards.contains((h, i)))
                    fxCard(
                      f.cardRect(h, i),
                      face: (h == FxHand.owner) == (widget.view == FxView.player),
                      key: ValueKey('hand-${h.name}-$i'),
                    ),
            if (!done) ...fx.layers(f),
          ],
      );
      final content = SizedBox(
        width: s * 8,
        height: s * (hands ? 10 : 8),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              key: const ValueKey('fx-board-area'),
              left: 0,
              top: hands ? s : 0,
              width: s * 8,
              height: s * 8,
              child: board,
            ),
          ],
        ),
      );
      return Align(
        alignment: Alignment.topLeft,
        child: cam == null
            ? content
            : ChessFxCameraTransform(
                zoom: cam.zoom,
                focus: cam.focus,
                shake: cam.shake,
                child: content,
              ),
      );
    },
  );
}
