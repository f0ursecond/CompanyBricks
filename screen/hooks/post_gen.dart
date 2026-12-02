import 'dart:io';

import 'package:mason/mason.dart';
import 'package:path/path.dart' as p;

const _marker = '// mason:providers';

/// Registers the generated cubit inside the `MultiBlocProvider` in
/// `lib/main.dart`, right below `// mason:providers`.
void run(HookContext context) {
  final logger = context.logger;

  final rawName = context.vars['name'] as String?;
  if (rawName == null || rawName.trim().isEmpty) return;

  final pascal = rawName.pascalCase;
  final snake = rawName.snakeCase;

  final libDir = _ancestorNamed(Directory.current, 'lib');
  if (libDir == null) {
    logger.warn('post_gen: no lib/ directory above ${Directory.current.path}. main.dart not updated.');
    return;
  }

  final cubitFile = File(p.join(Directory.current.path, snake, 'cubit', '${snake}_cubit.dart'));
  if (!cubitFile.existsSync() || !p.isWithin(libDir.path, cubitFile.path)) {
    logger.warn('post_gen: ${cubitFile.path} is not inside lib/. main.dart not updated.');
    return;
  }

  final mainFile = File(p.join(libDir.path, 'main.dart'));
  if (!mainFile.existsSync()) {
    logger.warn('post_gen: ${mainFile.path} not found. main.dart not updated.');
    return;
  }

  final packageName = _packageName(libDir.parent);
  if (packageName == null) {
    logger.warn('post_gen: package name not found in pubspec.yaml. main.dart not updated.');
    return;
  }

  final source = mainFile.readAsStringSync();
  final eol = source.contains('\r\n') ? '\r\n' : '\n';

  final importPath = p.posix.joinAll(
    p.split(p.relative(cubitFile.path, from: libDir.path)),
  );
  final importLine = "import 'package:$packageName/$importPath';";
  final providerLine =
      'BlocProvider(create: (context) => ${pascal}Cubit()),';

  final hasMarker =
      RegExp('^[ \t]*${RegExp.escape(_marker)}[ \t]*\$', multiLine: true)
          .hasMatch(source);
  if (!hasMarker) {
    logger.err('post_gen: marker `$_marker` not found in ${mainFile.path}.');
    return;
  }

  var updated = source;

  if (!updated.contains('${snake}_cubit.dart')) {
    updated = _insertImport(updated, eol, importLine);
  }

  if (!updated.contains('${pascal}Cubit()')) {
    updated = _insertProvider(updated, eol, providerLine);
  }

  if (updated == source) {
    logger.info('post_gen: ${pascal}Cubit already registered in main.dart.');
    return;
  }

  mainFile.writeAsStringSync(updated);

  final result = Process.runSync(
    'dart',
    ['format', mainFile.path],
    runInShell: true,
  );
  if (result.exitCode != 0) {
    logger.warn('post_gen: dart format failed on ${mainFile.path}: ${result.stderr}');
  }

  logger.success('post_gen: registered ${pascal}Cubit in ${mainFile.path}.');
}

String _insertImport(String source, String eol, String importLine) {
  final lines = source.split(eol);
  final lastImport = lines.lastIndexWhere((line) => line.startsWith('import '));
  final index = lastImport == -1 ? 0 : lastImport + 1;
  lines.insert(index, importLine);
  return lines.join(eol);
}

String _insertProvider(String source, String eol, String providerLine) {
  final match = RegExp('^([ \t]*)${RegExp.escape(_marker)}[ \t]*\$', multiLine: true)
      .firstMatch(source)!;
  final indent = match.group(1)!;
  final replacement = '${match.group(0)}$eol$indent$providerLine';
  return source.replaceRange(match.start, match.end, replacement);
}

Directory? _ancestorNamed(Directory start, String name) {
  var dir = start.absolute;
  while (true) {
    if (p.basename(dir.path) == name) return dir;
    final parent = dir.parent;
    if (parent.path == dir.path) return null;
    dir = parent;
  }
}

String? _packageName(Directory projectRoot) {
  final pubspec = File(p.join(projectRoot.path, 'pubspec.yaml'));
  if (!pubspec.existsSync()) return null;
  final match = RegExp(r'^name:\s*([A-Za-z0-9_]+)', multiLine: true)
      .firstMatch(pubspec.readAsStringSync());
  return match?.group(1);
}
