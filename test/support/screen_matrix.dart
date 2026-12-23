// One language, screen size and text size for a real screen. Overflow errors
// are never filtered here: any overflow fails the test that hit it.
//
// To save screenshots, pass an absolute folder and run with --update-goldens:
//   flutter test --update-goldens --dart-define=L10N_SHOTS=/some/folder <test>
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class ScreenCase {
  const ScreenCase(this.code, this.width, this.height, this.scale);

  final String code;
  final double width;
  final double height;
  final double scale;

  String get label => '$code ${width.toInt()}x${height.toInt()} text x$scale';
}

const _sizes = [Size(320, 568), Size(360, 640), Size(414, 896)];
const _scales = [1.0, 1.3];

final screenCases = [
  for (final code in const ['ar', 'en'])
    for (final size in _sizes)
      for (final scale in _scales)
        ScreenCase(code, size.width, size.height, scale),
];

ScreenCase? activeCase;

/// A test of [name] for every language, screen width and text size.
void forEachScreenCase(
  String name,
  Future<void> Function(WidgetTester tester) body,
) {
  for (final screenCase in screenCases) {
    testWidgets('$name (${screenCase.label})', (tester) async {
      activeCase = screenCase;
      addTearDown(() => activeCase = null);
      await body(tester);
    });
  }
}

Locale caseLocale(Locale normal) {
  final code = activeCase?.code;
  return code == null ? normal : Locale(code);
}

void applyScreenCase(WidgetTester tester, Size normal) {
  final screenCase = activeCase;
  tester.view.physicalSize = screenCase == null
      ? normal * 3
      : Size(screenCase.width * 3, screenCase.height * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// For MaterialApp.builder, to apply the case's text size.
Widget caseTextScale(BuildContext context, Widget? child) {
  final screenCase = activeCase;
  if (screenCase == null) return child!;
  return MediaQuery(
    data: MediaQuery.of(
      context,
    ).copyWith(textScaler: TextScaler.linear(screenCase.scale)),
    child: child!,
  );
}

/// Fails when a label does not fit inside its button. Buttons have a fixed
/// height here, so the text would be clipped without any overflow error.
void expectButtonLabelsFit(WidgetTester tester) {
  for (final element in find.byType(ButtonStyleButton).evaluate()) {
    final button = tester.getRect(find.byElementPredicate((e) => e == element));
    final labels = find.descendant(
      of: find.byElementPredicate((e) => e == element),
      matching: find.byType(Text),
    );
    for (final label in labels.evaluate()) {
      final box = label.renderObject! as RenderBox;
      final rect = box.localToGlobal(Offset.zero) & box.size;
      final text = (label.widget as Text).data;
      expect(
        rect.top >= button.top - 0.5 && rect.bottom <= button.bottom + 0.5,
        isTrue,
        reason: '"$text" is $rect in a button at $button',
      );
    }
  }
}

const _shotFolder = String.fromEnvironment('L10N_SHOTS');

/// Checks the labels, then saves a screenshot when asked to, for the largest
/// and the smallest layouts.
Future<void> screenShot(WidgetTester tester, String name) async {
  expectButtonLabelsFit(tester);
  final screenCase = activeCase;
  if (_shotFolder.isEmpty || screenCase == null) return;
  final large = screenCase.width == 414 && screenCase.scale == 1.0;
  final small = screenCase.width == 320 && screenCase.scale == 1.3;
  if (!large && !small) return;
  final size = large ? 'large' : 'small';
  await expectLater(
    find.byType(MaterialApp).first,
    matchesGoldenFile('$_shotFolder/$name.${screenCase.code}.$size.png'),
  );
}
