import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:scrobr/l10n/fr.dart';

void main() {
  test('every literal tr() key has a French translation', () {
    final patterns = [
      RegExp(r'tr\(\s*"((?:[^"\\]|\\.)*)"'),
      RegExp(r"tr\(\s*'((?:[^'\\]|\\.)*)'"),
    ];
    final keys = <String>{};
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final text = entity.readAsStringSync();
      for (final pattern in patterns) {
        for (final match in pattern.allMatches(text)) {
          keys.add(_decode(match.group(1)!));
        }
      }
    }

    final missing =
        keys.where((key) => !frenchMessages.containsKey(key)).toList()..sort();

    expect(
      missing,
      isEmpty,
      reason: 'Missing French catalog entries:\n${missing.join('\n')}',
    );
  });
}

String _decode(String value) {
  return value
      .replaceAll(r'\"', '"')
      .replaceAll(r"\'", "'")
      .replaceAll(r'\n', '\n')
      .replaceAll(r'\r', '\r')
      .replaceAll(r'\t', '\t')
      .replaceAll(r'\\', '\\');
}
