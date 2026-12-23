// Proves Cairo is what the real theme and shared widgets resolve, not only what
// the app declares. Every rendered text and text field is read back, so a
// widget that sets another family or escapes the theme fails. The default test
// font config aliases Roboto to Cairo, so this checks the resolved family name.
import 'dart:io';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spatime_cashier/core/theme/app_theme.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/core/widget/custom_text_field.dart';
import 'package:spatime_cashier/features/auth/presentation/screens/login_screen.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

const _iconFamilies = {'MaterialIcons', 'CupertinoIcons'};

({Set<String?> families, int count}) _readFonts(WidgetTester tester) {
  final families = <String?>{};
  var count = 0;
  for (final widget in tester.allWidgets) {
    if (widget is RichText) {
      final root = widget.text.style?.fontFamily;
      if (_iconFamilies.contains(root)) continue;
      count++;
      families.add(root);
      widget.text.visitChildren((span) {
        final family = span.style?.fontFamily;
        if (family != null) families.add(family);
        return true;
      });
    } else if (widget is EditableText) {
      count++;
      families.add(widget.style.fontFamily);
    }
  }
  return (families: families, count: count);
}

void _expectOnlyCairo(WidgetTester tester, String where) {
  final read = _readFonts(tester);
  expect(read.count, greaterThan(0), reason: '$where shows no text');
  expect(read.families, {'Cairo'}, reason: where);
}

Future<void> _pump(WidgetTester tester, String code, Widget home) async {
  tester.view.physicalSize = const Size(414, 896) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        path: 'unused-codegen-loader',
        startLocale: Locale(code),
        saveLocale: false,
        assetLoader: const CodegenLoader(),
        child: ScreenUtilInit(
          designSize: const Size(414, 896),
          builder: (context, _) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            theme: AppTheme.lightTheme,
            home: home,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  test('the real app uses the real theme', () {
    expect(
      File('lib/app/app.dart').readAsStringSync(),
      contains('theme: AppTheme.lightTheme'),
    );
  });

  test('no Google Fonts package and no font download in the app', () {
    expect(File('pubspec.lock').readAsStringSync(), isNot(contains('google_fonts')));
    final live = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));
    for (final file in live) {
      final source = file.readAsStringSync();
      expect(source, isNot(contains('GoogleFonts')), reason: file.path);
      expect(source, isNot(contains('fonts.googleapis')), reason: file.path);
      expect(source, isNot(contains('fonts.gstatic')), reason: file.path);
    }
  });

  testWidgets('the check would catch another family', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Text('x', style: TextStyle(fontFamily: 'Rubik')),
      ),
    );
    expect(_readFonts(tester).families, {'Rubik'});
  });

  for (final code in const ['ar', 'en']) {
    testWidgets('every text style of the real theme is Cairo ($code)', (
      tester,
    ) async {
      await _pump(tester, code, const Scaffold(body: SizedBox()));
      final theme = Theme.of(tester.element(find.byType(Scaffold)));
      for (final textTheme in [theme.textTheme, theme.primaryTextTheme]) {
        for (final style in [
          textTheme.displayLarge,
          textTheme.displayMedium,
          textTheme.displaySmall,
          textTheme.headlineLarge,
          textTheme.headlineMedium,
          textTheme.headlineSmall,
          textTheme.titleLarge,
          textTheme.titleMedium,
          textTheme.titleSmall,
          textTheme.bodyLarge,
          textTheme.bodyMedium,
          textTheme.bodySmall,
          textTheme.labelLarge,
          textTheme.labelMedium,
          textTheme.labelSmall,
        ]) {
          expect(style?.fontFamily, 'Cairo');
        }
      }
    });

    testWidgets('the real login screen uses only Cairo ($code)', (tester) async {
      await _pump(tester, code, const LoginScreen());
      _expectOnlyCairo(tester, 'login');
    });

    testWidgets('shared widgets use only Cairo ($code)', (tester) async {
      final controller = TextEditingController(text: '123');
      addTearDown(controller.dispose);
      await _pump(
        tester,
        code,
        Scaffold(
          appBar: CustomAppBar(title: 'Bar'),
          body: Column(
            children: [
              const CustomText('Text'),
              const CustomText.label(title: 'Label'),
              const CustomElevatedButton(title: 'Button'),
              CustomTextField(controller: controller),
              ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
              TextButton(onPressed: () {}, child: const Text('Plain')),
              OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
              const ListTile(title: Text('Tile'), subtitle: Text('Subtitle')),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'One'),
              BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Two'),
            ],
          ),
        ),
      );
      _expectOnlyCairo(tester, 'shared widgets');
    });

    testWidgets('dialogs, pickers, sheets and snack bars use Cairo ($code)', (
      tester,
    ) async {
      await _pump(tester, code, const Scaffold(body: SizedBox()));
      final context = tester.element(find.byType(Scaffold));

      Future<void> check(String name, void Function() open) async {
        open();
        await tester.pumpAndSettle();
        _expectOnlyCairo(tester, name);
        Navigator.of(context, rootNavigator: true).pop();
        await tester.pumpAndSettle();
      }

      await check('dialog', () {
        showDialog<void>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Title'),
            content: const TextField(),
            actions: [TextButton(onPressed: () {}, child: const Text('OK'))],
          ),
        );
      });
      await check('date picker', () {
        showDatePicker(
          context: context,
          initialDate: DateTime(2026, 11, 8),
          firstDate: DateTime(2026),
          lastDate: DateTime(2027),
        );
      });
      await check('time picker', () {
        showTimePicker(
          context: context,
          initialTime: const TimeOfDay(hour: 9, minute: 5),
        );
      });
      await check('bottom sheet', () {
        showModalBottomSheet<void>(
          context: context,
          builder: (_) => const ListTile(title: Text('Sheet')),
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Snack')),
      );
      await tester.pump(const Duration(milliseconds: 500));
      _expectOnlyCairo(tester, 'snack bar');
      ScaffoldMessenger.of(context).clearSnackBars();
    });
  }
}
