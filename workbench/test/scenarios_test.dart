// Every card brief's scenario.json, checked with the workbench's own reader
// (the one the capture uses) and op interpreter: the moments resolve, each
// position's ops turn fen_before into exactly fen_after, the kings named are
// on the boards, a hands block has what the hand strip needs.
import 'dart:convert';
import 'dart:io';

import 'package:card_fx_workbench/board/chess_square.dart';
import 'package:card_fx_workbench/fx/fx_contract.dart';
import 'package:card_fx_workbench/fx/fx_ops.dart';
import 'package:card_fx_workbench/fx/fx_scenario_file.dart';
import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter_test/flutter_test.dart';

/// The FEN boards of a position, as text, for a readable diff.
String _diff(Map<String, String> got, Map<String, String> want) => [
  for (final q in {...got.keys, ...want.keys}.toList()..sort())
    if (got[q] != want[q]) '$q: ops give ${got[q] ?? '-'}, fen_after has ${want[q] ?? '-'}',
].join('; ');

void main() {
  final files = Directory('../cards')
      .listSync()
      .whereType<Directory>()
      .map((d) => File('${d.path}/scenario.json'))
      .where((f) => f.existsSync())
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  test('there are card scenarios', () => expect(files, isNotEmpty));

  for (final file in files) {
    final id = file.parent.uri.pathSegments.where((s) => s.isNotEmpty).last;
    test('$id: scenario.json reads, resolves and its ops give fen_after', () {
      final scenarios = readScenarios(file.path);
      final j = jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
      final moments = (j['moments'] as List).cast<Map<String, Object?>>();
      final byKey = {for (final m in moments) m['key'] as String: m};
      final problems = <String>[];

      // Moments that reuse another one: before = its boards before, after =
      // its boards after, replay = the same positions.
      for (final m in moments) {
        final src = m['same_as'] as String?;
        if (src == null) continue;
        final from = byKey[src];
        if (from == null) {
          problems.add('${m['key']}: same_as "$src" is not a moment');
          continue;
        }
        final a = (m['positions'] as List).cast<Map>();
        final b = (from['positions'] as List).cast<Map>();
        if (a.length != b.length) {
          problems.add('${m['key']}: ${a.length} positions, "$src" has ${b.length}');
          continue;
        }
        for (var i = 0; i < a.length; i++) {
          final (fb, fa) = switch (m['use']) {
            'before' => (b[i]['fen_before'], b[i]['fen_before']),
            'after' => (b[i]['fen_after'], b[i]['fen_after']),
            'replay' => (b[i]['fen_before'], b[i]['fen_after']),
            _ => (null, null),
          };
          if (fb == null) problems.add('${m['key']}: unknown use "${m['use']}"');
          if (a[i]['fen_before'] != fb || a[i]['fen_after'] != fa) {
            problems.add('${m['key']}/${a[i]['id']}: boards differ from '
                '"$src" (use ${m['use']})');
          }
        }
      }

      final raw = [
        for (final m in moments)
          for (final p in (m['positions'] as List).cast<Map<String, Object?>>()) p,
      ];
      expect(scenarios.length, raw.length);
      for (var i = 0; i < scenarios.length; i++) {
        final sc = scenarios[i];
        final p = raw[i];
        try {
          final got = applyOps(sc.before, sc.ops);
          if (!mapEquals(got, sc.after)) {
            problems.add('${sc.name}: ${_diff(got, sc.after)}');
          }
        } on FormatException catch (e) {
          problems.add('${sc.name}: ${e.message} "${e.source}"');
        }
        final kings = (p['kings'] as Map?)?.cast<String, Object?>() ?? {};
        for (final (moment, board) in [('before', sc.before), ('after', sc.after)]) {
          final k = (kings[moment] as Map?)?.cast<String, Object?>() ?? {};
          for (final (side, white) in [('white', true), ('black', false)]) {
            if (k[side] != kingSquare(board, white: white)) {
              problems.add('${sc.name}: kings.$moment.$side is ${k[side]}, '
                  'the board has ${kingSquare(board, white: white)}');
            }
          }
        }
        if (sc.cards != null &&
            sc.handSize(FxHand.owner) == 0 &&
            sc.handSize(FxHand.rival) == 0) {
          problems.add('${sc.name}: cards block ${sc.cards!.keys.toList()} '
              'names no hand size (owner_hand, owner_hand_before, rival_hand)');
        }
      }
      // ignore: avoid_print
      print('$id: ${moments.length} moments, ${scenarios.length} positions'
          '${problems.isEmpty ? '' : ' | PROBLEMS: ${problems.join(' || ')}'}');
      expect(problems, isEmpty);
    });
  }
}
