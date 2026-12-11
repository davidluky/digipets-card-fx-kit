// Writes the frames of one effect at 60 fps as PNG files, and its sound cues,
// for every position of the card's scenario.json (or one of them). Run it
// through tool/capture.dart, which passes these --dart-define values:
//   FX_ID, FX_VIEW (empty: each position's own view; or player|rival),
//   FX_INTENSITY (full|short|minimal), FX_POSITION (empty: all; or
//   <moment>-<id>), FX_OUT (a folder), FX_PX (frame width, default 720).
import 'dart:convert';
import 'dart:io';

import 'package:card_fx_workbench/cards/registry.dart';
import 'package:card_fx_workbench/fx/fx_contract.dart';
import 'package:card_fx_workbench/fx/fx_scenario_file.dart';
import 'package:card_fx_workbench/fx/fx_stage.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test/support/fx_render.dart';

const _id = String.fromEnvironment('FX_ID', defaultValue: 'carousel');
const _view = String.fromEnvironment('FX_VIEW');
const _intensity = String.fromEnvironment('FX_INTENSITY', defaultValue: 'full');
const _position = String.fromEnvironment('FX_POSITION');
const _out = String.fromEnvironment('FX_OUT', defaultValue: 'build/capture/frames');
const _px = int.fromEnvironment('FX_PX', defaultValue: 720);
// FX_EFFECT: play this registered effect on FX_ID's positions instead.
const _effect = String.fromEnvironment('FX_EFFECT');

void main() {
  testWidgets('capture $_id', (t) async {
    final card = fxCard(_effect.isEmpty ? _id : _effect);
    if (card == null) {
      fail('No effect "${_effect.isEmpty ? _id : _effect}" in '
          'lib/cards/registry.dart (known: ${fxCards.map((c) => c.id).join(', ')})');
    }
    final fx = card.effect;
    final all = readScenarios(
      _effect.isEmpty ? card.scenarioPath : '../cards/$_id/scenario.json',
    );
    final picked = [
      for (final sc in all)
        if (_position.isEmpty || sc.name == _position) sc,
    ];
    if (picked.isEmpty) {
      fail('No position "$_position" (known: ${all.map((s) => s.name).join(', ')})');
    }
    final intensity = ChessObserverIntensity.values.byName(_intensity);
    final scale = intensity == ChessObserverIntensity.full ? 1 : fx.shortShare;
    final index = <Map<String, Object?>>[];
    for (final sc in picked) {
      final view = _view.isEmpty ? sc.view : FxView.values.byName(_view);
      final dir = Directory('$_out/${sc.name}-${view.name}')
        ..createSync(recursive: true);
      final n = fx.playMs(intensity, sc);
      final frames = (n * 60 / 1000).ceil() + 1;
      final hands = sc.cards != null;
      fxScreen(t, _px.toDouble(), hands ? _px * 10 / 8 : _px.toDouble());
      await fxPrecache(t, fx);
      for (var k = 0; k < frames; k++) {
        final png = await fxPng(
          t,
          FxStage(
            key: UniqueKey(),
            effect: fx,
            scenario: sc,
            view: view,
            intensity: intensity,
            sampleMs: (k * 1000 / 60).clamp(0, n).toDouble(),
          ),
        );
        File('${dir.path}/f_${k.toString().padLeft(5, '0')}.png')
            .writeAsBytesSync(png);
      }
      index.add({
        'position': sc.name,
        'label': sc.label,
        'view': view.name,
        'dir': dir.path,
        'frames': frames,
        'lengthMs': n,
        'cues': [
          for (final c in fx.cues(sc, intensity))
            {'name': c.name, 'ms': (c.ms * scale).round()},
        ],
        'contactsMs': [for (final c in fx.contactMs(sc)) (c * scale).round()],
      });
    }
    File('$_out/capture.json').writeAsStringSync(
      const JsonEncoder.withIndent('  ').convert(index),
    );
  }, timeout: const Timeout(Duration(minutes: 30)));
}
