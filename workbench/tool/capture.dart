// THE PROOF: captures one effect on the workbench board, for EVERY moment
// and position of the card's scenario.json.
//
//   dart run tool/capture.dart <card id> [--view rival] [--intensity short]
//       [--position <moment>-<id>] [--effect <registered effect id>]
//
// Without --view each position plays in its own view (the "rival" moments
// are seen from the rival's side); --view player|rival forces one view.
// Writes, in build/capture/, for each position:
//   <card>-<moment>-<id>[-rival][-short].mp4   60 fps, 720 px wide, sound
//   <card>-<moment>-<id>[...]_sheet12.png      12 fps, time (ms) on each
// and a copy of the first one as <card>[-rival][-short].mp4 (+ its sheet).
// It first copies the card's reference art (cards/<id>/art/*.png) into
// assets/fx/<id>/ (see tool/sync_art.dart).
// --effect hello plays the hello example on the card's positions (to see
// them before your effect exists).
// Needs flutter and ffmpeg on the PATH ($FLUTTER may name another flutter).
import 'dart:convert';
import 'dart:io';

import 'src/common.dart';

Future<void> main(List<String> args) async {
  requireWorkbench();
  final (pos, flags) = parseArgs(args);
  if (pos.isEmpty) {
    stderr.writeln('usage: dart run tool/capture.dart <card id> '
        '[--view rival] [--intensity short|minimal] [--position moment-id]');
    exit(2);
  }
  final id = pos.first;
  final view = flags['view'] ?? '';
  final intensity = flags['intensity'] ?? 'full';
  final position = flags['position'] ?? '';
  final effect = flags['effect'] ?? '';
  if (effect.isEmpty) syncArt(id);
  final out = Directory('build/capture/$id-frames-$intensity');
  if (out.existsSync()) out.deleteSync(recursive: true);

  await run([
    ...flutterCommand(),
    'test',
    'tool/capture_frames_test.dart',
    '--dart-define=FX_ID=$id',
    '--dart-define=FX_VIEW=$view',
    '--dart-define=FX_INTENSITY=$intensity',
    '--dart-define=FX_POSITION=$position',
    '--dart-define=FX_OUT=${out.path}',
    if (effect.isNotEmpty) '--dart-define=FX_EFFECT=$effect',
  ]);

  final index = (jsonDecode(File('${out.path}/capture.json').readAsStringSync())
          as List)
      .cast<Map>();
  for (var p = 0; p < index.length; p++) {
    final e = index[p];
    final pos = e['position'] as String;
    final name = captureName(
      '$id-$pos${effect.isEmpty ? '' : '-$effect'}',
      // a position of the moment named "rival" is already the rival's view
      pos.startsWith('rival-') ? 'player' : e['view'] as String,
      intensity,
    );
    final (mp4, sheet) = await _encode(e, name);
    stdout.writeln('$mp4  (${e['frames']} frames at 60 fps, '
        '${(e['cues'] as List).length} sounds, contacts ${e['contactsMs']} ms)');
    if (p == 0) {
      final main = captureName(
        effect.isEmpty ? id : '$id-$effect',
        view.isEmpty ? 'player' : view,
        intensity,
      );
      File(mp4).copySync('build/capture/$main.mp4');
      File(sheet).copySync('build/capture/${main}_sheet12.png');
      stdout.writeln('MAIN CAPTURE for the pull request: build/capture/$main.mp4 '
          '(a copy of the first position, $pos)');
    }
  }
}

Future<(String, String)> _encode(Map e, String name) async {
  final dir = e['dir'] as String;
  final frames = e['frames'] as int;
  final cues = (e['cues'] as List).cast<Map>();
  final mp4 = 'build/capture/$name.mp4';
  final sheet = 'build/capture/${name}_sheet12.png';
  final audioIn = <String>[];
  final mix = StringBuffer();
  for (var i = 0; i < cues.length; i++) {
    audioIn.addAll(['-i', 'assets/sounds/${cues[i]['name']}.ogg']);
    mix.write('[${i + 1}:a]adelay=delays=${cues[i]['ms']}:all=1[a$i];');
  }
  for (var i = 0; i < cues.length; i++) {
    mix.write('[a$i]');
  }
  if (cues.isNotEmpty) mix.write('amix=inputs=${cues.length}:normalize=0[a]');
  await run([
    'ffmpeg', '-hide_banner', '-loglevel', 'error', '-y',
    '-framerate', '60', '-i', '$dir/f_%05d.png',
    ...audioIn,
    if (cues.isNotEmpty) ...['-filter_complex', mix.toString(), '-map', '0:v', '-map', '[a]'],
    '-t', (frames / 60).toStringAsFixed(4),
    '-c:v', 'libx264', '-pix_fmt', 'yuv420p', '-crf', '18', '-r', '60',
    if (cues.isNotEmpty) ...['-c:a', 'aac', '-b:a', '128k'],
    mp4,
  ], quiet: true);
  final rows = ((frames / 5 + 1) / 6).ceil();
  await run([
    'ffmpeg', '-hide_banner', '-loglevel', 'error', '-y',
    '-framerate', '60', '-i', '$dir/f_%05d.png',
    '-vf',
    'fps=12,drawtext=text=\'%{eif\\:t*1000\\:d} ms\':x=10:y=10:fontsize=40:'
        'fontcolor=white:box=1:boxcolor=black@0.6:boxborderw=6,'
        'scale=240:-1,tile=6x$rows:padding=4:color=white',
    '-frames:v', '1', '-update', '1',
    sheet,
  ], quiet: true);
  return (mp4, sheet);
}
