// The workbench as an app: one card effect plays in a loop on the board.
//   flutter run -d windows|macos|linux --dart-define=FX_ID=carousel
// (create the desktop runner once with: flutter create --platforms=windows .)
// Tests and the capture tool do not need this file.
import 'package:flutter/material.dart';

import 'cards/registry.dart';
import 'fx/fx_contract.dart';
import 'fx/fx_scenario_file.dart';
import 'fx/fx_stage.dart';

void main() => runApp(const WorkbenchApp());

class WorkbenchApp extends StatefulWidget {
  const WorkbenchApp({super.key});

  @override
  State<WorkbenchApp> createState() => _WorkbenchAppState();
}

class _WorkbenchAppState extends State<WorkbenchApp> {
  static const _id = String.fromEnvironment('FX_ID', defaultValue: 'carousel');
  var _view = FxView.player;
  var _intensity = ChessObserverIntensity.full;
  var _position = 0;

  @override
  Widget build(BuildContext context) {
    final card = fxCard(_id) ?? fxCards.first;
    final scenarios = readScenarios(card.scenarioPath);
    final sc = scenarios[_position % scenarios.length];
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFF202020),
        body: Column(
          children: [
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: FxStage(
                    key: ValueKey('$_view $_intensity $_position'),
                    effect: card.effect,
                    scenario: sc,
                    view: _view,
                    intensity: _intensity,
                    loop: true,
                  ),
                ),
              ),
            ),
            Wrap(
              spacing: 8,
              children: [
                for (final v in FxView.values)
                  TextButton(
                    onPressed: () => setState(() => _view = v),
                    child: Text(v.name),
                  ),
                for (final i in ChessObserverIntensity.values)
                  TextButton(
                    onPressed: () => setState(() => _intensity = i),
                    child: Text(i.name),
                  ),
                TextButton(
                  onPressed: () => setState(() => _position++),
                  child: Text('position: ${sc.name}'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
