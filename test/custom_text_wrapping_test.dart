// Regression test: CustomText used to force TextOverflow.ellipsis even without
// maxLines, which limits Flutter text to one line and cut dialogs, errors and
// ticket comments. Overflow errors are not suppressed here.
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/widget/custom_app_bar.dart';
import 'package:spatime_cashier/core/widget/custom_text.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/widgets/time_schedule.dart';

const _long =
    'هذا نص عربي طويل يوضح رسالة خطأ كاملة يجب أن يقرأها المستخدم حتى النهاية '
    'دون أن يقص النص بعد السطر الأول من الرسالة';
const _style = TextStyle(fontSize: 14, height: 1);

Future<void> _pump(WidgetTester tester, Widget child) => tester.pumpWidget(
  ScreenUtilInit(
    designSize: const Size(414, 896),
    builder: (_, __) => MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(body: child),
      ),
    ),
  ),
);

Widget _box(Widget child) =>
    Align(alignment: Alignment.topCenter, child: SizedBox(width: 200, child: child));

void main() {
  testWidgets('text without maxLines wraps instead of stopping at one line', (
    tester,
  ) async {
    await _pump(tester, _box(const CustomText(_long, style: _style)));

    expect(tester.getSize(find.byType(CustomText)).height, greaterThan(14 * 2));
    final text = tester.widget<Text>(find.byType(Text));
    expect(text.maxLines, isNull);
    expect(text.overflow, isNull);
  });

  testWidgets('CustomText.label wraps too', (tester) async {
    await _pump(
      tester,
      _box(const CustomText.label(title: _long, textStyle: _style)),
    );

    expect(tester.getSize(find.byType(CustomText)).height, greaterThan(14 * 2));
  });

  testWidgets('maxLines still gets an ellipsis', (tester) async {
    await _pump(
      tester,
      _box(const CustomText(_long, style: _style, maxLines: 2)),
    );

    final text = tester.widget<Text>(find.byType(Text));
    expect(text.overflow, TextOverflow.ellipsis);
    expect(tester.getSize(find.byType(CustomText)).height, 14 * 2);
  });

  testWidgets('an explicit overflow is respected', (tester) async {
    await _pump(
      tester,
      _box(
        const CustomText(
          _long,
          style: _style,
          maxLines: 1,
          overflow: TextOverflow.fade,
        ),
      ),
    );

    expect(tester.widget<Text>(find.byType(Text)).overflow, TextOverflow.fade);
  });

  testWidgets('a long app bar title stays on one line inside the toolbar', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(414, 896),
        builder: (_, __) => MaterialApp(
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(appBar: CustomAppBar(title: _long)),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final title = tester.widget<Text>(find.text(_long));
    expect(title.maxLines, 1);
    expect(title.overflow, TextOverflow.ellipsis);
  });

  testWidgets('a time slot chip stays on one line', (tester) async {
    await _pump(
      tester,
      _box(const TimeSlotChip(time: _long, timeActive: true)),
    );

    expect(tester.takeException(), isNull);
    expect(tester.widget<Text>(find.byType(Text)).maxLines, 1);
  });
}
