// Shared by the tool scripts: running flutter and ffmpeg, reading flags.
import 'dart:io';

/// The flutter command: $FLUTTER if set (a path or a command line), else
/// "flutter" from the PATH.
List<String> flutterCommand() {
  final env = Platform.environment['FLUTTER'];
  if (env != null && env.trim().isNotEmpty) return env.trim().split(RegExp(r'\s+'));
  return ['flutter'];
}

/// Runs [cmd], streaming its output; exits the script if it fails.
Future<void> run(List<String> cmd, {bool quiet = false}) async {
  stdout.writeln('> ${cmd.join(' ')}');
  final p = await Process.start(
    cmd.first,
    cmd.sublist(1),
    runInShell: Platform.isWindows,
    mode: quiet ? ProcessStartMode.normal : ProcessStartMode.inheritStdio,
  );
  if (quiet) {
    final err = StringBuffer();
    p.stdout.drain<void>().ignore();
    p.stderr.transform(const SystemEncoding().decoder).listen(err.write);
    final code = await p.exitCode;
    if (code != 0) {
      stderr.writeln(err);
      stderr.writeln('FAILED ($code): ${cmd.first}');
      exit(code);
    }
    return;
  }
  final code = await p.exitCode;
  if (code != 0) {
    stderr.writeln('FAILED ($code): ${cmd.join(' ')}');
    exit(code);
  }
}

/// --name value flags and positional arguments.
(List<String>, Map<String, String>) parseArgs(List<String> args) {
  final pos = <String>[];
  final flags = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    if (args[i].startsWith('--')) {
      final name = args[i].substring(2);
      final eq = name.indexOf('=');
      if (eq > 0) {
        flags[name.substring(0, eq)] = name.substring(eq + 1);
      } else {
        flags[name] = i + 1 < args.length ? args[++i] : '';
      }
    } else {
      pos.add(args[i]);
    }
  }
  return (pos, flags);
}

/// A capture's name: <base>[-rival][-short|-minimal].
String captureName(String base, String view, String intensity) => [
  base,
  if (view == 'rival') view,
  if (intensity != 'full') intensity,
].join('-');

/// Copies the card's reference sprites into assets/fx/<id>/ (a generated
/// folder: do not commit it): only the PNG files that ../cards/<id>/art/art.md
/// names (never sheet.png, never art.md). The folder is created even when
/// the card has no art yet, so pubspec.yaml can list it.
void syncArt(String id) {
  final dest = Directory('assets/fx/$id')..createSync(recursive: true);
  final md = File('../cards/$id/art/art.md');
  final listed = md.existsSync()
      ? RegExp(r'`([A-Za-z0-9_.-]+\.png)`')
            .allMatches(md.readAsStringSync())
            .map((m) => m[1]!)
            .where((n) => n != 'sheet.png')
            .toSet()
      : <String>{};
  for (final name in listed) {
    final f = File('../cards/$id/art/$name');
    if (!f.existsSync()) {
      stderr.writeln('art: $name is listed in art.md but missing');
      continue;
    }
    f.copySync('${dest.path}/$name');
    stdout.writeln('art: $name -> ${dest.path}/');
  }
  final pubspec = File('pubspec.yaml').readAsStringSync();
  if (!pubspec.contains('assets/fx/$id/')) {
    stderr.writeln('Add "    - assets/fx/$id/" under flutter: assets: in '
        'pubspec.yaml, or the sprites will not load.');
  }
}

/// Checks that the workbench is the current folder.
void requireWorkbench() {
  if (!File('pubspec.yaml').existsSync() ||
      !File('pubspec.yaml').readAsStringSync().contains('card_fx_workbench')) {
    stderr.writeln('Run this from the workbench/ folder.');
    exit(2);
  }
}
