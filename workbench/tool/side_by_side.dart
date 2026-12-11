// Puts a reference video on the left and your effect's capture on the right.
//
//   dart run tool/side_by_side.dart <card id> <reference name> [--view rival]
//       [--intensity short] [--position n]
//
// <reference name> is a file of ../reference/ without .mp4 (for example
// carousel-game). Run tool/capture.dart first. Writes
// build/capture/<name>-vs-<reference>.mp4 (60 fps, 960 px tall, with
// your capture's sound). --position <moment>-<id> picks a position's capture.
// --at <ms>: the ms of YOUR effect's main contact in your capture; the tool
// shifts your film so it lands on the reference's contact (the table in
// reference/README.md). Without --at both films start together.
import 'dart:io';

import 'src/common.dart';

Future<void> main(List<String> args) async {
  requireWorkbench();
  final (pos, flags) = parseArgs(args);
  if (pos.length < 2) {
    stderr.writeln('usage: dart run tool/side_by_side.dart <card id> '
        '<reference name> [--at <ms>] [--view rival] [--intensity short] [--position moment-id]');
    exit(2);
  }
  final position = flags['position'] ?? '';
  final name = captureName(
    position.isEmpty ? pos[0] : '${pos[0]}-$position',
    flags['view'] ?? 'player',
    flags['intensity'] ?? 'full',
  );
  final ref = '../reference/${pos[1]}.mp4';
  final mine = 'build/capture/$name.mp4';
  for (final f in [ref, mine]) {
    if (!File(f).existsSync()) {
      stderr.writeln('Missing $f'
          '${f == mine ? ' (run tool/capture.dart first)' : ''}');
      exit(2);
    }
  }
  final out = 'build/capture/$name-vs-${pos[1]}.mp4';
  var shift = 0; // ms added before my film (negative: cut from its start)
  if (flags['at'] != null) {
    final row = RegExp('^\\| `${pos[1]}` \\| (\\d+) \\|', multiLine: true)
        .firstMatch(File('../reference/README.md').readAsStringSync());
    if (row == null) {
      stderr.writeln('No contact ms for ${pos[1]} in reference/README.md');
      exit(2);
    }
    shift = int.parse(row[1]!) - int.parse(flags['at']!);
    stdout.writeln('contact: reference ${row[1]} ms, yours ${flags['at']} ms, '
        'shift ${shift} ms');
  }
  final hasAudio = Process.runSync('ffprobe', [
    '-v', 'error', '-select_streams', 'a', '-show_entries', 'stream=index',
    '-of', 'csv=p=0', mine,
  ], runInShell: Platform.isWindows).stdout.toString().trim().isNotEmpty;
  final v = shift >= 0
      ? 'tpad=start_duration=${shift / 1000}:start_mode=clone,'
      : 'trim=start=${-shift / 1000},setpts=PTS-STARTPTS,';
  final a = shift >= 0
      ? '[1:a]adelay=delays=$shift:all=1[au]'
      : '[1:a]atrim=start=${-shift / 1000},asetpts=PTS-STARTPTS[au]';
  await run([
    'ffmpeg', '-hide_banner', '-loglevel', 'error', '-y',
    '-i', ref, '-i', mine,
    '-filter_complex',
    '[0:v]fps=60,scale=-2:960,setsar=1[l];'
        '[1:v]${v}fps=60,scale=720:-2,pad=720:960:0:(oh-ih)/2:color=black,setsar=1[r];'
        '[l][r]hstack=inputs=2:shortest=0[v]${hasAudio ? ';$a' : ''}',
    '-map', '[v]', if (hasAudio) ...['-map', '[au]'],
    '-c:v', 'libx264', '-pix_fmt', 'yuv420p', '-crf', '20', '-r', '60',
    '-c:a', 'aac',
    out,
  ]);
  stdout.writeln(out);
}
