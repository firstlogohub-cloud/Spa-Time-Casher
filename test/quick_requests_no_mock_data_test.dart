import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

final _mockWords = RegExp(r'\b(mock|fake|dummy|lorem|sample|stub)\w*', caseSensitive: false);
final _literalCoordinate = RegExp(r'LatLng\(\s*-?\d');

Iterable<(String, int, String)> _codeLines(List<String> roots) sync* {
  for (final root in roots) {
    final files = Directory(root)
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .where((f) => !f.path.endsWith('.g.dart') && !f.path.endsWith('.freezed.dart'));
    for (final file in files) {
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final code = lines[i].split('//').first;
        if (code.trim().isEmpty) continue;
        yield (file.path, i + 1, code);
      }
    }
  }
}

void main() {
  const roots = ['lib/features/bookings/features/quick_requests'];

  test('Quick request code holds no mock or sample data', () {
    final hits = [
      for (final (path, line, code) in _codeLines(roots))
        if (_mockWords.hasMatch(code)) '$path:$line  ${code.trim()}',
    ];
    expect(hits, isEmpty);
  });

  test('no hardcoded map coordinates', () {
    final hits = [
      for (final (path, line, code) in _codeLines(roots))
        if (_literalCoordinate.hasMatch(code)) '$path:$line  ${code.trim()}',
    ];
    expect(hits, isEmpty);
  });
}
