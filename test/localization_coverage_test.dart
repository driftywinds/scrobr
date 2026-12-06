import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:scrobr/l10n/fr.dart';

void main() {
  test('every literal tr() key has a French translation', () {
    final pattern = RegExp(r'''tr\(\s*(["'])(.*?)\1''', dotAll: true);
    final keys = <String>{};
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final text = entity.readAsStringSync();
      for (final match in pattern.allMatches(text)) {
        keys.add(match.group(2)!);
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
