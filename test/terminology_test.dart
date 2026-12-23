// Guards for Phase 4: terms agreed for both apps, clean labels, and no text
// hardcoded in the source. The shared glossary is repeated in the same test of
// the other app, so the two stay identical.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/generated/codegen_loader.g.dart';

Map<String, dynamic> _load(String code) =>
    json.decode(File('assets/translations/$code.json').readAsStringSync())
        as Map<String, dynamic>;

const _glossary = {
  'about': ('About', 'حول التطبيق'),
  'booking_number': ('Booking No.', 'رقم الحجز'),
  'booking_status_cancelled': ('Cancelled', 'ملغى'),
  'booking_status_pending': ('Pending', 'قيد الانتظار'),
  'cash': ('Cash', 'نقدًا'),
  'cashier_code': ('Cashier Code', 'كود الكاشير'),
  'date': ('Date', 'التاريخ'),
  'error_forbidden': ("You don't have permission to do this.", 'ليس لديك صلاحية لتنفيذ هذا الإجراء.'),
  'error_no_internet': ('No internet connection', 'لا يوجد اتصال بالإنترنت'),
  'error_order_not_found': ("This booking wasn't found.", 'لم يتم العثور على هذا الحجز.'),
  'error_timeout': ('The connection timed out. Please try again.', 'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.'),
  'error_unexpected': ('An unexpected error occurred. Please try again.', 'حدث خطأ غير متوقع. يرجى المحاولة مرة أخرى.'),
  'log_out': ('Log Out', 'تسجيل الخروج'),
  'login': ('Log In', 'تسجيل الدخول'),
  'mada': ('Mada card', 'بطاقة مدى'),
  'mobile_number': ('Mobile Number', 'رقم الجوال'),
  'my_ticket': ('My Tickets', 'تذاكري'),
  'ok': ('OK', 'حسنًا'),
  'password': ('Password', 'كلمة المرور'),
  'payment_method': ('Payment Method', 'طريقة الدفع'),
  'reply': ('Reply', 'رد'),
  'sar': ('SAR', 'ر.س'),
  'save': ('Save', 'حفظ'),
  'session_expired': ('Your session has expired. Please log in again.', 'انتهت جلستك. يرجى تسجيل الدخول مرة أخرى.'),
  'ticket_number': ('Ticket No.', 'رقم التذكرة'),
  'total': ('Total', 'الإجمالي'),
  'try_again': ('Try Again', 'حاول مرة أخرى'),
};

const _sourceRoots = ['lib'];

/// Text that is right as a literal: language names written in their own
/// language, and values compared against data rather than shown.
const _allowed = [
  'app/language/presentation/screens/languages_dialog.dart',
  'settings/screen/widget/settings_body.dart',
  'home/features/employees/presentation/widgets/time_schedule.dart',
];

Iterable<(String, int, String)> _liveLines() sync* {
  for (final root in _sourceRoots) {
    for (final file in Directory(root).listSync(recursive: true).whereType<File>()) {
      final path = file.path;
      if (!path.endsWith('.dart') ||
          path.endsWith('.g.dart') ||
          path.endsWith('.freezed.dart') ||
          path.endsWith('.config.dart')) {
        continue;
      }
      if (_allowed.any(path.endsWith)) continue;
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        // Comments are not text on screen, including those after code.
        final code = lines[i].split(' // ').first.trimLeft();
        if (code.startsWith('//') || code.startsWith('///')) continue;
        yield (path, i + 1, code);
      }
    }
  }
}

void main() {
  final en = _load('en');
  final ar = _load('ar');

  test('terms shared with the other app read the same in both', () {
    _glossary.forEach((key, value) {
      expect(en[key], value.$1, reason: key);
      expect(ar[key], value.$2, reason: key);
    });
  });

  test('Arabic follows the approved glossary', () {
    final replaced = RegExp(
      'السنتر|كلمة السر|المسار السريع|صالون|الموظف|وسيلة الدفع|البريدالالكتروني|'
      'نقدي|ملغي|لازم|غلط|جاري |الرجاء|كود ',
    );
    for (final entry in ar.entries) {
      // The approved wording for these keys, requested by the product owner.
      if (const {
        'cashier_code',
        'cashier_code_required',
        'error_cashier_code_after_session',
        'error_cashier_code_incorrect',
      }.contains(entry.key)) {
        continue;
      }
      expect(entry.value, isNot(contains(replaced)), reason: entry.key);
    }
  });

  test('tanween is written the same way everywhere', () {
    for (final entry in ar.entries) {
      expect(entry.value, isNot(contains('اً')), reason: entry.key);
    }
  });

  test('English follows the approved glossary', () {
    final replaced = RegExp(
      r'Quick Search|Quick order|quick order|Quick Order|Employee|\bClient\b|'
      r'Logout|Sign out|Tickting|Canceled|\bOk\b',
    );
    for (final entry in en.entries) {
      expect(entry.value, isNot(contains(replaced)), reason: entry.key);
    }
  });

  test('labels carry no punctuation or padding for the call site to fight', () {
    for (final map in [en, ar]) {
      for (final entry in map.entries) {
        final text = entry.value as String;
        expect(text, text.trim(), reason: 'padding in ${entry.key}');
        expect(text, isNot(endsWith(':')), reason: 'colon in ${entry.key}');
        expect(text, isNot(contains('/#')), reason: entry.key);
      }
    }
  });

  test('both languages use the same placeholders', () {
    final placeholder = RegExp(r'\{[a-zA-Z_]*\}');
    List<String> of(Object? text) =>
        placeholder.allMatches(text as String).map((m) => m[0]!).toList()..sort();
    // A plural form may spell its number out, like "عرض واحد".
    final pluralForm = RegExp(r'_(one|two|few|many|other)$');
    for (final key in en.keys.where((key) => !pluralForm.hasMatch(key))) {
      expect(of(ar[key]), of(en[key]), reason: key);
    }
  });

  test('every key in the code exists in both loaded languages', () {
    final source = File('lib/generated/locale_keys.g.dart').readAsStringSync();
    final declared = RegExp(r"static const (\w+) = '([^']*)';")
        .allMatches(source)
        .map((m) {
      expect(m[1], m[2], reason: 'name and value must match');
      return m[2]!;
    }).toSet();
    expect(declared, en.keys.toSet());
    for (final key in declared) {
      expect(CodegenLoader.mapLocales['en']![key], isNotEmpty, reason: key);
      expect(CodegenLoader.mapLocales['ar']![key], isNotEmpty, reason: key);
    }
  });

  test('no Arabic text is hardcoded in the source', () {
    final arabic = RegExp('[؀-ۿ]');
    final found = [
      for (final (path, line, code) in _liveLines())
        if (arabic.hasMatch(code)) '$path:$line: $code',
    ];
    expect(found, isEmpty, reason: found.join('\n'));
  });

  test('no English text is hardcoded in visible widgets or messages', () {
    final visible = RegExp(
      r'''(?:\b(?:title|label|message|msg|errorMessage|actionError|successMessage|hint|hintText|labelText|subTitle|text)\s*:\s*|\bText\(\s*|\breturn\s+)['"][A-Z][a-z]+[ '"]''',
    );
    final found = [
      for (final (path, line, code) in _liveLines())
        if (visible.hasMatch(code)) '$path:$line: $code',
    ];
    expect(found, isEmpty, reason: found.join('\n'));
  });

  test('the feature is called Quick Request everywhere', () {
    expect(en['quick_requests_tab'], 'Quick Requests');
    expect(ar['quick_requests_tab'], 'الطلبات السريعة');
    expect(en['quick_request_from_customer'], startsWith('Quick Request'));
    expect(ar['quick_request_from_customer'], startsWith('الطلب السريع'));
  });
}
