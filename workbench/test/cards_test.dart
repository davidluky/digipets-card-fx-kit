// Runs the generic checks on every effect of lib/cards/registry.dart: the
// worked examples and every volunteer card.
import 'package:card_fx_workbench/cards/registry.dart';

import 'support/fx_checks.dart';

void main() {
  for (final card in fxCards) {
    genericChecks(card);
  }
}
