// Reads a card's scenario.json (see cards/README.md for the format).
import 'dart:convert';
import 'dart:io';

import 'fx_contract.dart';

/// Every position of every moment in [path], in file order.
List<FxScenario> readScenarios(String path) {
  final j = jsonDecode(File(path).readAsStringSync()) as Map<String, Object?>;
  final ownerWhite = (j['owner'] as String? ?? 'white') == 'white';
  return [
    for (final m in (j['moments'] as List).cast<Map<String, Object?>>())
      for (final p in (m['positions'] as List? ?? []).cast<Map<String, Object?>>())
        FxScenario.fromJson(
          p,
          moment: m['key'] as String? ?? '',
          momentTitle: m['title'] as String? ?? '',
          ownerWhite: ownerWhite,
        ),
  ];
}
