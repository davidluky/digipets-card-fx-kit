// Everything a pull request must pass, in one command:
//   dart run tool/check.dart
// 1. the art sync: for every card folder under lib/cards/ and every
//    assets/fx/<id>/ line of pubspec.yaml, the sprites art.md lists are
//    copied from ../cards/<id>/art/ into assets/fx/<id>/ (generated: do not
//    commit it);
// 2. flutter analyze (no errors, no warnings);
// 3. flutter test (the harness, the card scenarios and the generic checks
//    on every effect of lib/cards/registry.dart).
import 'dart:io';

import 'src/common.dart';

Future<void> main(List<String> args) async {
  requireWorkbench();
  final ids = <String>{
    for (final d in Directory('lib/cards').listSync().whereType<Directory>())
      d.uri.pathSegments.where((s) => s.isNotEmpty).last,
    for (final m in RegExp(r'assets/fx/([A-Za-z0-9_]+)/')
        .allMatches(File('pubspec.yaml').readAsStringSync()))
      m[1]!,
  };
  for (final id in ids) {
    syncArt(id);
  }
  await run([...flutterCommand(), 'analyze', '--no-fatal-infos']);
  await run([...flutterCommand(), 'test']);
}
