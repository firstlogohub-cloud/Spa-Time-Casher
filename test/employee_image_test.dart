// Employee images: get_all_employees sends e.g.
//   {"id": 853, "photo": "", "photo_url": null}
// which used to reach CachedNetworkImage and throw
// "Invalid argument(s): No host specified in URI".
//
// The network image is replaced through CustomAvatar.networkImageBuilder so
// no test waits on a real download (CachedNetworkImage needs plugins that
// widget tests don't have and can hang the run).
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spatime_cashier/core/utils/image_url.dart';
import 'package:spatime_cashier/core/widget/custom_avatar.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';

const _base = 'https://spa-timenew.spa-time.net/mdq';

void main() {
  group('resolveImageUrl', () {
    test('null, empty, whitespace and "null" give no URL', () {
      for (final raw in [null, '', '   ', '\n', 'null', 'NULL']) {
        expect(resolveImageUrl(raw, baseUrl: _base), isNull, reason: '$raw');
      }
    });

    test('a full URL is kept', () {
      const url =
          'https://spa-timenew.spa-time.net/uploads/employees/images/man_default.png';
      expect(resolveImageUrl(url, baseUrl: _base), url);
      expect(resolveImageUrl('  $url  ', baseUrl: _base), url);
    });

    test('a relative path resolves against the host root, not /mdq', () {
      expect(
        resolveImageUrl('uploads/employees/images/853.png', baseUrl: _base),
        'https://spa-timenew.spa-time.net/uploads/employees/images/853.png',
      );
      expect(
        resolveImageUrl('/uploads/employees/images/853.png', baseUrl: _base),
        'https://spa-timenew.spa-time.net/uploads/employees/images/853.png',
      );
    });

    test('URLs that would throw or cannot be an image give no URL', () {
      for (final raw in [
        'http://',
        'https:///uploads/a.png',
        'https://spa-timenew.spa-time.net/uploads/', // seen live: no file
        'file:///tmp/a.png',
        'ftp://host/a.png',
        'data:image/png;base64,AAAA',
      ]) {
        expect(resolveImageUrl(raw, baseUrl: _base), isNull, reason: raw);
      }
    });

    test('firstImageUrl falls back from photo_url to photo', () {
      expect(
        firstImageUrl([null, 'uploads/employees/images/853.png'], baseUrl: _base),
        'https://spa-timenew.spa-time.net/uploads/employees/images/853.png',
      );
      expect(firstImageUrl(['', '  '], baseUrl: _base), isNull);
    });
  });

  group('CustomAvatar', () {
    late List<String> requested;
    late AvatarNetworkImageBuilder original;
    late bool failLoad;

    setUp(() {
      requested = [];
      failLoad = false;
      original = CustomAvatar.networkImageBuilder;
      CustomAvatar.networkImageBuilder = (url, placeholder, error) {
        requested.add(url);
        return Builder(
          builder: (context) =>
              failLoad ? error(context) : const SizedBox(key: Key('network')),
        );
      };
    });

    tearDown(() => CustomAvatar.networkImageBuilder = original);

    Future<void> pump(WidgetTester tester, EmployeeData employee) =>
        tester.pumpWidget(
          ScreenUtilInit(
            designSize: const Size(375, 812),
            builder: (_, __) => MaterialApp(
              home: Scaffold(
                body: CustomAvatar(
                  imageUrl: employee.photoUrl,
                  fallbackUrls: [employee.photo],
                ),
              ),
            ),
          ),
        );

    testWidgets('employee without a profile image shows the default image',
        (tester) async {
      await pump(tester, const EmployeeData(id: 853));

      expect(find.byType(DefaultEmployeeImage), findsOneWidget);
      expect(requested, isEmpty);
      expect(tester.takeException(), isNull);
    });

    testWidgets('employee 853 as sent live (photo "", photo_url null) shows '
        'the default image and never builds a network image', (tester) async {
      await pump(tester, const EmployeeData(id: 853, photo: '', photoUrl: null));

      expect(find.byType(DefaultEmployeeImage), findsOneWidget);
      expect(requested, isEmpty);
      expect(tester.takeException(), isNull);
    });

    testWidgets('whitespace image URL shows the default image', (tester) async {
      await pump(tester, const EmployeeData(id: 853, photo: '  ', photoUrl: ' '));

      expect(find.byType(DefaultEmployeeImage), findsOneWidget);
      expect(requested, isEmpty);
    });

    testWidgets('invalid image URL shows the default image', (tester) async {
      await pump(
        tester,
        const EmployeeData(id: 853, photoUrl: 'http://', photo: 'file:///x.png'),
      );

      expect(find.byType(DefaultEmployeeImage), findsOneWidget);
      expect(requested, isEmpty);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a valid URL that fails to load falls back to the default '
        'image', (tester) async {
      failLoad = true;
      await pump(
        tester,
        const EmployeeData(
          id: 853,
          photoUrl: 'https://spa-timenew.spa-time.net/uploads/employees/x.png',
        ),
      );

      expect(requested, hasLength(1));
      expect(find.byType(DefaultEmployeeImage), findsOneWidget);
    });

    testWidgets('a relative photo is loaded from the server host',
        (tester) async {
      await pump(
        tester,
        const EmployeeData(id: 853, photo: 'uploads/employees/images/853.png'),
      );

      expect(requested.single, endsWith('/uploads/employees/images/853.png'));
      expect(Uri.parse(requested.single).host, isNotEmpty);
      expect(find.byKey(const Key('network')), findsOneWidget);
    });
  });
}
