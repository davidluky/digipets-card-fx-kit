// Renders the stage to pixels inside a widget test (used by the generic
// checks and by the capture tool).
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:card_fx_workbench/board/chess_board_view.dart';
import 'package:card_fx_workbench/fx/fx_contract.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _boundary = ValueKey('fx-capture');

/// Sets a [px] wide screen ([height] tall, default square) at ratio 1.
void fxScreen(WidgetTester tester, double px, [double? height]) {
  tester.view.physicalSize = Size(px, height ?? px);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Widget fxFramed(Widget child) => Directionality(
  textDirection: TextDirection.ltr,
  child: RepaintBoundary(
    key: _boundary,
    child: ColoredBox(color: const Color(0x00000000), child: child),
  ),
);

/// Decodes every piece and every sprite of [fx] so frames draw at once.
Future<void> fxPrecache(WidgetTester tester, ChessFxEffect fx) async {
  await tester.pumpWidget(fxFramed(const SizedBox.expand()));
  final context = tester.element(find.byKey(_boundary));
  await tester.runAsync(() async {
    for (final a in [
      ...chessPieceAssets,
      for (final n in fx.sprites) '${fx.spriteDir}/$n.png',
    ]) {
      await precacheImage(AssetImage(a), context);
    }
  });
}

/// Pumps [stage] and returns its pixels (RGBA bytes, row by row).
Future<Uint8List> fxPixels(WidgetTester tester, Widget stage) async {
  await tester.pumpWidget(fxFramed(stage));
  final box = tester.renderObject<RenderRepaintBoundary>(find.byKey(_boundary));
  final bytes = await tester.runAsync(() async {
    final ui.Image img = await box.toImage(pixelRatio: 1);
    final data = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
    img.dispose();
    return data!.buffer.asUint8List();
  });
  return bytes!;
}

/// Pumps [stage] and returns its PNG bytes.
Future<Uint8List> fxPng(WidgetTester tester, Widget stage) async {
  await tester.pumpWidget(fxFramed(stage));
  final box = tester.renderObject<RenderRepaintBoundary>(find.byKey(_boundary));
  final bytes = await tester.runAsync(() async {
    final ui.Image img = await box.toImage(pixelRatio: 1);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    img.dispose();
    return data!.buffer.asUint8List();
  });
  return bytes!;
}

/// The mean colour change between two frames, 0 (same) .. 1.
double fxChange(Uint8List a, Uint8List b) {
  var sum = 0;
  for (var i = 0; i < a.length; i += 4) {
    sum += (a[i] - b[i]).abs() + (a[i + 1] - b[i + 1]).abs() +
        (a[i + 2] - b[i + 2]).abs();
  }
  return sum / (a.length / 4 * 3 * 255);
}

/// The mean opacity (0..1) of the centre half of [square] in [rgba]
/// ([px] wide, squares of [s]).
double fxCoverage(Uint8List rgba, int px, double s, Offset centre) {
  final x0 = (centre.dx - s / 4).round(), x1 = (centre.dx + s / 4).round();
  final y0 = (centre.dy - s / 4).round(), y1 = (centre.dy + s / 4).round();
  var sum = 0, n = 0;
  for (var y = y0; y < y1; y++) {
    for (var x = x0; x < x1; x++) {
      if (x < 0 || y < 0 || x >= px || y >= px) continue;
      sum += rgba[(y * px + x) * 4 + 3];
      n++;
    }
  }
  return n == 0 ? 0 : sum / (n * 255);
}
