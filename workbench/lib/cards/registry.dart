// Every effect the workbench knows. To add your card: put its code in
// lib/cards/<id>/<id>_fx.dart and add ONE line below. The generic checks
// (flutter test) and the capture tool find it here.
import '../examples/carousel/carousel_fx.dart';
import '../examples/hello/hello_fx.dart';
import '../fx/fx_contract.dart';

class FxCardEntry {
  const FxCardEntry(this.effect, {this.scenario});
  final ChessFxEffect effect;

  /// The scenario file, relative to workbench/ (default
  /// ../cards/<id>/scenario.json).
  final String? scenario;

  String get id => effect.id;
  String get scenarioPath => scenario ?? '../cards/$id/scenario.json';
}

const List<FxCardEntry> fxCards = [
  FxCardEntry(CarouselFx(), scenario: '../cards/_sample/scenario.json'),
  FxCardEntry(HelloFx(), scenario: '../cards/_sample/scenario.json'),
  // Add your card here, e.g.: FxCardEntry(MyCardFx()),
];

FxCardEntry? fxCard(String id) {
  for (final e in fxCards) {
    if (e.id == id) return e;
  }
  return null;
}
