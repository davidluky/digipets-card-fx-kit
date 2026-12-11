// Copies a card's reference art into the workbench:
//   dart run tool/sync_art.dart <card id>
// ../cards/<id>/art/*.png -> assets/fx/<id>/ (tool/capture.dart does it too).
// Your effect then names a sprite by its file name: fxSpriteAsset(id, name).
import 'dart:io';

import 'src/common.dart';

void main(List<String> args) {
  requireWorkbench();
  if (args.isEmpty) {
    stderr.writeln('usage: dart run tool/sync_art.dart <card id>');
    exit(2);
  }
  syncArt(args.first);
}
