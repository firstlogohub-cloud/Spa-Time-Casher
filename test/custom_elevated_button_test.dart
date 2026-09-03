import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/widget/custom_elevated_button.dart';

void main() {
  Widget buildTestableWidget(Widget child) {
    return MediaQuery(
      data: const MediaQueryData(),
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, __) => MaterialApp(
          home: Scaffold(
            body: child,
          ),
        ),
      ),
    );
  }

  testWidgets('renders button with title', (WidgetTester tester) async {
    await tester.pumpWidget(
      buildTestableWidget(
        CustomElevatedButton(
          title: 'Click Me',
          onPress: () {},
        ),
      ),
    );

    expect(find.text('Click Me'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('triggers onPress callback when tapped', (WidgetTester tester) async {
    bool isTapped = false;

    await tester.pumpWidget(
      buildTestableWidget(
        CustomElevatedButton(
          title: 'Tap Me',
          onPress: () {
            isTapped = true;
          },
        ),
      ),
    );

    await tester.tap(find.text('Tap Me'));
    await tester.pump();

    expect(isTapped, isTrue);
  });

  testWidgets('shows loading indicator and does not trigger onPress when isLoading is true', (WidgetTester tester) async {
    bool isTapped = false;

    await tester.pumpWidget(
      buildTestableWidget(
        CustomElevatedButton(
          title: 'Loading Button',
          isLoading: true,
          onPress: () {
            isTapped = true;
          },
        ),
      ),
    );

    expect(find.text('Loading Button'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Attempt to tap the progress indicator/button area
    await tester.tap(find.byType(CircularProgressIndicator));
    await tester.pump();

    expect(isTapped, isFalse);
  });
}
