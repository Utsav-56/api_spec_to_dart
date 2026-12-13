import 'dart:convert';
import 'dart:io';

import 'package:openapi_to_json_schema/openapi_to_json_schema.dart';
import 'package:path/path.dart' as p;

const _jsonEncoder = JsonEncoder.withIndent('  ');

Future<void> main(List<String> args) async {
  var mode = SchemaGenerationMode.normal;
  final positional = <String>[];

  for (final arg in args) {
    if (arg == '--mode=dart' || arg == '--dart') {
      mode = SchemaGenerationMode.dartCode;
    } else if (arg == '--mode=normal') {
      mode = SchemaGenerationMode.normal;
    } else {
      positional.add(arg);
    }
  }

  final inputPath = positional.isNotEmpty
      ? positional[0]
      : p.join('.', 'openapi.json');
  final outputDir = positional.length > 1
      ? positional[1]
      : p.join('.', 'schemas');

  final rawDoc = await _readJsonFile(inputPath);
  final denormalizer = OpenApiSchemaDenormalizer(rawDoc);
  final results = denormalizer.convertAllComponents(mode: mode);

  final outDir = Directory(outputDir);
  if (await outDir.exists()) {
    await outDir.delete(recursive: true);
  }
  await outDir.create(recursive: true);

  for (final entry in results.entries) {
    final modelName = entry.key;
    final generated = entry.value;

    if (generated.cyclicWarnings.isNotEmpty) {
      stderr.writeln(
        '[circular-ref] $modelName handled cycle(s): ${generated.cyclicWarnings.join(', ')}',
      );
    }

    await _writeJsonFile(
      p.join(outputDir, '$modelName.json'),
      generated.schema,
    );
  }

  stdout.writeln(
    'Generated ${results.length} standalone Draft 7 schemas (${mode.name}) in $outputDir',
  );
}

Future<JsonMap> _readJsonFile(String filePath) async {
  final content = await File(filePath).readAsString();
  final decoded = jsonDecode(content);
  if (decoded is! Map<String, dynamic>) {
    throw FormatException('Expected a JSON object in $filePath');
  }
  return decoded;
}

Future<void> _writeJsonFile(String filePath, JsonMap data) async {
  await File(filePath).writeAsString('${_jsonEncoder.convert(data)}\n');
}
