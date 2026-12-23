import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:spatime_cashier/main.dart' as app;

const _user = String.fromEnvironment('QR_CASHIER_USER');
const _password = String.fromEnvironment('QR_CASHIER_PASSWORD');
const _phase = String.fromEnvironment('QR_PHASE', defaultValue: 'discover');

String _mask(String s) => s
    .replaceAll(RegExp(r'[^\s@]+@[^\s@]+'), '<email>')
    .replaceAll(RegExp(r'\d{6,}'), '<num>');

List<String> visibleTexts(WidgetTester t) {
  final out = <String>{};
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = w.data ?? w.textSpan?.toPlainText();
    if (s != null && s.trim().isNotEmpty) out.add(_mask(s.trim()));
  }
  for (final e in find.byType(RichText).evaluate()) {
    final s = (e.widget as RichText).text.toPlainText().trim();
    if (s.isNotEmpty) out.add(_mask(s));
  }
  return out.take(60).toList();
}

Future<void> shot(WidgetTester t, String name) async {
  await t.pump();
  // ignore: avoid_print
  print('@@SHOT $name');
  // ignore: avoid_print
  print('@@TEXTS $name: ${visibleTexts(t).join(' | ')}');
  await pumpFor(t, const Duration(seconds: 3));
}

Future<void> pumpFor(WidgetTester t, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await t.pump(const Duration(milliseconds: 200));
  }
}

Future<Finder> waitAny(WidgetTester t, List<Finder> fs,
    {Duration timeout = const Duration(seconds: 60), String? label}) async {
  final end = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(end)) {
    await t.pump(const Duration(milliseconds: 250));
    for (final f in fs) {
      if (f.evaluate().isNotEmpty) return f;
    }
  }
  await shot(t, 'timeout_${label ?? 'wait'}');
  throw TestFailure('timeout waiting for ${label ?? fs}');
}

Future<void> tapText(WidgetTester t, String text, {String? label}) async {
  final f = await waitAny(t, [find.text(text)], label: label ?? text);
  await t.ensureVisible(f.last);
  await t.pump();
  await t.tap(f.last, warnIfMissed: true);
  await pumpFor(t, const Duration(milliseconds: 800));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('cashier quick request on device ($_phase)', (t) async {
    final errors = <String>[];
    final prev = FlutterError.onError;
    FlutterError.onError = (d) {
      final m = d.exceptionAsString().split('\n').first;
      errors.add(m);
      // ignore: avoid_print
      print('@@FLUTTER_ERROR ${_mask(m)}');
    };
    app.main();
    await waitAny(t, [find.text('Login'), find.text('Bookings')],
        timeout: const Duration(seconds: 90), label: 'launch');
    await shot(t, '01_launch');
    if (find.text('Bookings').evaluate().isEmpty) {
      final fields = find.byType(TextField);
      await t.enterText(fields.at(0), _user);
      await t.enterText(fields.at(1), _password);
      await t.testTextInput.receiveAction(TextInputAction.done);
      await pumpFor(t, const Duration(milliseconds: 500));
      await shot(t, '02_login_filled');
      await tapText(t, 'Login', label: 'login_button');
    }
    await waitAny(t, [find.text('Bookings')], label: 'home');
    await shot(t, '03_home');
    await tapText(t, 'Bookings');
    await tapText(t, 'Quick Requests');
    await pumpFor(t, const Duration(seconds: 6));
    await shot(t, '04_queue');
    FlutterError.onError = prev;
    // ignore: avoid_print
    print('@@ERRORS ${errors.length}');
  }, timeout: const Timeout(Duration(minutes: 40)));
}
