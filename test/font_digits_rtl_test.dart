// Phase 5 standards in Arabic and English: the Cairo font, Western digits,
// money and dates, plural grammar, Arabic wording and input direction.
// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:easy_localization/src/localization.dart';
import 'package:easy_localization/src/translations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:spatime_cashier/core/constants/font_license.dart';
import 'package:spatime_cashier/core/constants/font_manager.dart';
import 'package:spatime_cashier/core/utils/display_format.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/core/widget/custom_text_field.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

void _use(String code) => Localization.load(
  Locale(code),
  translations: Translations(CodegenLoader.mapLocales[code]!),
);

final _easternDigits = RegExp('[٠-٩۰-۹]');

final _weights = {
  FontWeight.w300: 'Cairo-Light.ttf',
  FontWeight.w400: 'Cairo-Regular.ttf',
  FontWeight.w500: 'Cairo-Medium.ttf',
  FontWeight.w600: 'Cairo-SemiBold.ttf',
  FontWeight.w700: 'Cairo-Bold.ttf',
  FontWeight.w800: 'Cairo-ExtraBold.ttf',
};

const _samples = {
  'ar': 'حجز الطلب السريع 1266 بقيمة 250.00 ر.س',
  'en': 'Quick Request booking 1266 for 250.00 SAR',
};

double _width(String text, FontWeight weight, double size, TextDirection dir) {
  final painter = TextPainter(
    text: TextSpan(
      text: text,
      style: TextStyle(fontFamily: 'Cairo', fontWeight: weight, fontSize: size),
    ),
    textDirection: dir,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

Future<void> _pumpField(WidgetTester tester, String code, Widget field) async {
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(414, 896),
      builder: (context, child) => MaterialApp(
        locale: Locale(code),
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Scaffold(body: Center(child: field)),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting();
  });
  tearDown(() => _use('en'));

  group('Cairo', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();

    test('is the only font family the app declares, with every weight', () {
      expect(RegExp(r'- family: (\w+)').allMatches(pubspec).map((m) => m[1]), [
        'Cairo',
      ]);
      final declared = RegExp(
        r'asset: assets/fonts/(Cairo-\w+\.ttf)\s+(?:weight: (\d+))?',
      ).allMatches(pubspec);
      final byName = {for (final m in declared) m[1]: m[2]};
      _weights.forEach((weight, file) {
        expect(byName[file], '${weight.value}', reason: file);
        expect(File('assets/fonts/$file').lengthSync(), greaterThan(0));
      });
    });

    test('the app theme uses it', () {
      expect(FontManager.fontFamily, 'Cairo');
    });

    test('the license ships with the app and is listed', () async {
      expect(
        File('assets/fonts/OFL.txt').readAsStringSync(),
        contains('SIL OPEN FONT LICENSE Version 1.1'),
      );
      expect(pubspec, contains('- assets/fonts/OFL.txt'));
      registerCairoLicense();
      final packages = await LicenseRegistry.licenses
          .expand((license) => license.packages)
          .toList();
      expect(packages, contains('Cairo'));
    });

    test('main starts with the license and Western digits', () {
      final main = File('lib/main.dart').readAsStringSync();
      expect(main, contains('registerCairoLicense();'));
      expect(main, contains('useWesternDigits();'));
    });

    for (final entry in _samples.entries) {
      final dir = entry.key == 'ar' ? TextDirection.rtl : TextDirection.ltr;

      test('every weight really differs (${entry.key})', () {
        final widths = _weights.keys
            .map((weight) => _width(entry.value, weight, 16, dir))
            .toSet();
        expect(widths.length, _weights.length);
      });

      testWidgets('all weights and sizes fit a narrow screen (${entry.key})', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320 * 3, 2400 * 3);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            home: Directionality(
              textDirection: dir,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    for (final weight in _weights.keys)
                      for (final size in const [11.0, 14.0, 18.0, 24.0, 32.0])
                        Row(
                          children: [
                            const Icon(Icons.star, size: 16),
                            Expanded(
                              child: Text(
                                entry.value,
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: weight,
                                  fontSize: size,
                                ),
                              ),
                            ),
                          ],
                        ),
                  ],
                ),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('Western digits', () {
    final moment = DateTime(2026, 11, 2, 14, 5);

    Future<void> loadRealDelegates(WidgetTester tester) async {
      await _pumpField(tester, 'ar', const SizedBox());
    }

    testWidgets('dates use 0-9 once the Arabic delegates have loaded', (
      tester,
    ) async {
      await loadRealDelegates(tester);
      DateFormat.useNativeDigitsByDefaultFor('ar', true);
      addTearDown(useWesternDigits);
      expect(
        DateFormat('hh:mm a', 'ar').format(moment),
        contains(_easternDigits),
        reason: 'this is what the app showed without the setting',
      );
      useWesternDigits();
      expect(DateFormat('hh:mm a', 'ar').format(moment), '02:05 م');
      expect(
        DateFormat('EEE d MMM', 'ar').format(moment),
        isNot(contains(_easternDigits)),
      );
      expect(DateFormat('d MMM yyyy', 'ar').format(moment), '2 نوفمبر 2026');
    });

    testWidgets('numbers and Material labels use 0-9', (tester) async {
      await loadRealDelegates(tester);
      expect(NumberFormat('#,##0.00', 'ar').format(1250.5), isNot(contains(_easternDigits)));
      final material = MaterialLocalizations.of(
        tester.element(find.byType(Scaffold)),
      );
      expect(material.formatDecimal(1266), isNot(contains(_easternDigits)));
      expect(material.formatMediumDate(moment), isNot(contains(_easternDigits)));
    });

    test('payload formats are unchanged in both languages', () {
      for (final code in const ['ar', 'en']) {
        _use(code);
        expect(DateFormat('yyyy-MM-dd').format(moment), '2026-11-02');
        expect(DateFormat('HH:mm:ss').format(moment), '14:05:00');
        expect('${moment.year}', '2026');
      }
    });

    test('Arabic-Indic and Persian digits become 0-9, nothing else changes', () {
      expect(toWesternDigits('٠١٢٣٤٥٦٧٨٩'), '0123456789');
      expect(toWesternDigits('۰۱۲۳۴۵۶۷۸۹'), '0123456789');
      expect(toWesternDigits('حجز #١٢٦٦ - 7'), 'حجز #1266 - 7');
      expect(toWesternDigits('Book 12'), 'Book 12');
    });

    testWidgets('CustomText shows server digits as 0-9', (tester) async {
      await _pumpField(tester, 'ar', const CustomText('حجز ١٢٦٦'));
      expect(find.text('حجز 1266'), findsOneWidget);
    });
  });

  group('money', () {
    for (final (code, sar) in const [('en', 'SAR'), ('ar', 'ر.س')]) {
      test('amounts show two decimals and the currency ($code)', () {
        _use(code);
        expect(formatMoney(250), '250.00 $sar');
        expect(formatMoney('1000'), '1000.00 $sar');
        expect(formatMoney(32.615), '32.62 $sar');
        expect(formatMoney('٢٥٠'), '250.00 $sar');
        expect(formatMoney(0), '0.00 $sar');
        expect(formatMoney(null), '—');
        expect(formatMoney(''), '—');
      });
    }

    test('text that is not a number is kept, not hidden', () {
      expect(formatAmount('free'), 'free');
      expect(formatAmount(null), '—');
    });
  });

  group('dates', () {
    test('one date form in English', () {
      _use('en');
      expect(displayDate('2026-11-02'), '2 Nov 2026');
      expect(displayDate('2026-11-02 14:05:00'), '2 Nov 2026 · 02:05 PM');
      expect(displayDate(DateTime(2026, 12, 31)), '31 Dec 2026');
    });

    test('one date form in Arabic, always with 0-9', () {
      _use('ar');
      expect(displayDate('2026-11-02'), '2 نوفمبر 2026');
      expect(displayDate('2026-11-02 14:05:00'), '2 نوفمبر 2026 · 02:05 م');
      expect(displayDate('٢٠٢٦-١١-٠٢'), '2 نوفمبر 2026');
    });

    test('empty and unreadable values are safe', () {
      expect(displayDate(null), '-');
      expect(displayDate('  '), '-');
      expect(displayDate('soon'), 'soon');
    });
  });

  group('plural grammar', () {
    test('Arabic picks the right form for each count', () {
      _use('ar');
      const expected = {
        0: '0 دقيقة',
        1: 'دقيقة واحدة',
        2: 'دقيقتان',
        3: '3 دقائق',
        10: '10 دقائق',
        11: '11 دقيقة',
        99: '99 دقيقة',
        100: '100 دقيقة',
        101: '101 دقيقة',
        103: '103 دقائق',
        111: '111 دقيقة',
      };
      expected.forEach((count, text) {
        expect(pluralText('minutes_count', count), text, reason: '$count');
      });
    });

    test('English has singular and plural', () {
      _use('en');
      expect(minutesText(1), '1 min');
      expect(minutesText(60), '60 min');
      expect(minutesText('45'), '45 min');
      expect(minutesText(null), '—');
    });

    test('every plural has all five forms in both languages', () {
      final en = CodegenLoader.mapLocales['en']!;
      final ar = CodegenLoader.mapLocales['ar']!;
      final bases = en.keys
          .where((key) => key.endsWith('_few'))
          .map((key) => key.substring(0, key.length - 4));
      expect(bases, isNotEmpty);
      for (final base in bases) {
        for (final form in const ['one', 'two', 'few', 'many', 'other']) {
          expect(en['${base}_$form'], isA<String>(), reason: '$base $form');
          expect(ar['${base}_$form'], isA<String>(), reason: '$base $form');
        }
      }
    });

    test('Arabic agreement in the cashier screens', () {
      _use('ar');
      expect(pluralText('quick_offers', 2), 'عرضان');
      expect(pluralText('quick_offers', 11), '11 عرضًا');
      expect(pluralText('quick_other_centers', 2), startsWith('مركزان آخران'));
      expect(pluralText('quick_slots', 3), startsWith('3 مواعيد'));
    });
  });

  group('Arabic wording', () {
    final arabic =
        json.decode(File('assets/translations/ar.json').readAsStringSync())
            as Map<String, dynamic>;

    test('no gendered customer wording and only Western digits', () {
      arabic.forEach((key, value) {
        final text = value as String;
        for (final banned in const ['العميلة', 'أخصائية', 'ستتلقين', '٪']) {
          expect(text, isNot(contains(banned)), reason: key);
        }
        expect(text, isNot(contains(_easternDigits)), reason: key);
      });
    });
  });

  group('text direction of fields', () {
    TextField inner(WidgetTester tester) =>
        tester.widget<TextField>(find.byType(TextField));

    testWidgets('a password reads left to right and is never rewritten', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await _pumpField(
        tester,
        'ar',
        SizedBox(
          width: 300,
          child: CustomTextField(controller: controller, isPassword: true),
        ),
      );
      expect(inner(tester).textDirection, TextDirection.ltr);
      expect(inner(tester).textAlign, TextAlign.end);
      await tester.enterText(find.byType(TextField), 'كلمة١٢٣');
      expect(controller.text, 'كلمة١٢٣');
    });

    testWidgets('the cashier code accepts Arabic digits and stores 0-9', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await _pumpField(
        tester,
        'ar',
        SizedBox(
          width: 300,
          child: CustomTextField(
            controller: controller,
            inputFormatters: const [WesternDigitsInputFormatter()],
          ),
        ),
      );
      await tester.enterText(find.byType(TextField), '١٢٣٤');
      expect(controller.text, '1234');
    });

    testWidgets('the price field filter keeps Arabic digits as 0-9', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await _pumpField(
        tester,
        'ar',
        TextField(
          controller: controller,
          inputFormatters: [
            const WesternDigitsInputFormatter(),
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(5),
          ],
        ),
      );
      await tester.enterText(find.byType(TextField), '٢٥٠');
      expect(controller.text, '250');
    });

    testWidgets('free text follows the language', (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await _pumpField(
        tester,
        'ar',
        SizedBox(width: 300, child: CustomTextField(controller: controller)),
      );
      expect(inner(tester).textDirection, isNull);
    });
  });
}
