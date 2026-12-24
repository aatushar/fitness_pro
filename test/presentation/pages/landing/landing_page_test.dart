import 'dart:io';

import 'package:fitness_pro/core/l10n/app_strings.dart';
import 'package:fitness_pro/presentation/blocs/locale/locale_cubit.dart';
import 'package:fitness_pro/presentation/pages/landing/landing_page.dart';
import 'package:fitness_pro/presentation/widgets/landing/gym_info.dart';
import 'package:fitness_pro/presentation/widgets/landing/gym_media.dart';
import 'package:fitness_pro/presentation/widgets/landing/landing_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Photo names only: the files don't exist, so each tile shows its fallback.
const _photos = GymMedia(photos: [
  'assets/images/gym/01_floor.jpg',
  'assets/images/gym/02_weights.jpg',
  'assets/images/gym/03_cardio.jpg',
]);

Widget _app({GymMedia media = GymMedia.empty}) {
  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(path: '/home', builder: (_, __) => LandingPage(media: media)),
      GoRoute(
          path: '/signin',
          builder: (_, __) => const Scaffold(body: Text('Sign in page'))),
    ],
  );
  return BlocProvider(
    create: (_) => LocaleCubit(),
    child: BlocBuilder<LocaleCubit, AppLanguage>(
      builder: (_, lang) => MaterialApp.router(
        locale: lang.locale,
        supportedLocales: const [Locale('en'), Locale('bn')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        routerConfig: router,
      ),
    ),
  );
}

/// Serves just an asset manifest listing [assets].
class _ManifestBundle extends CachingAssetBundle {
  final List<String> assets;
  _ManifestBundle(this.assets);

  @override
  Future<ByteData> load(String key) async {
    if (key != 'AssetManifest.bin') throw FlutterError('No asset $key');
    return const StandardMessageCodec().encodeMessage({
      for (final a in assets)
        a: [
          {'asset': a}
        ],
    })!;
  }
}

/// Has no files at all, not even a manifest.
class _EmptyBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async =>
      throw FlutterError('No asset $key');
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => AppStrings.current = AppLanguage.english);

  Future<void> pump(WidgetTester tester, Size size,
      {GymMedia media = GymMedia.empty, bool reduceMotion = false}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    if (reduceMotion) {
      // No slideshow timer or zoom, so the page can settle.
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
          tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    }
    await tester.pumpWidget(_app(media: media));
    await tester.pumpAndSettle();
  }

  testWidgets('Join us in the hero opens the sign in page', (tester) async {
    await pump(tester, const Size(1440, 900));
    await tester.tap(find.bySemanticsLabel('Join us').first);
    await tester.pumpAndSettle();
    expect(find.text('Sign in page'), findsOneWidget);
  });

  testWidgets('the hero names the gym and its city', (tester) async {
    await pump(tester, const Size(1440, 900));
    expect(find.text('${GymInfo.name} · ${GymInfo.city}'), findsOneWidget);
    expect(find.text(GymInfo.shortName), findsOneWidget); // nav wordmark
  });

  testWidgets('plans show the real monthly price for 1, 3, 6 and 12 months',
      (tester) async {
    await pump(tester, const Size(1440, 900));
    for (final p in ['৳1,000', '৳3,000', '৳6,000', '৳12,000']) {
      expect(find.text(p), findsOneWidget);
    }
  });

  testWidgets('phone menu opens full height and its links close it',
      (tester) async {
    await pump(tester, const Size(390, 844));
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    expect(find.text('Plans'), findsWidgets);
    await tester
        .tap(find.text('Plans').last); // the menu's link, above the footer's
    await tester.pumpAndSettle();
    expect(find.byTooltip('Open menu'), findsOneWidget);
  });

  testWidgets('the language switch shows the page in Bangla', (tester) async {
    await pump(tester, const Size(1440, 900));
    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();
    expect(find.text('English'), findsOneWidget);
    expect(find.bySemanticsLabel('যোগ দিন'), findsWidgets);
  });

  testWidgets('BMI check explains bad input and shows the result',
      (tester) async {
    await pump(tester, const Size(1440, 900));
    final check = find.text('Check my BMI');
    await tester.ensureVisible(check);
    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(find.textContaining('Enter your height'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Height'), '170');
    await tester.enterText(find.widgetWithText(TextField, 'Weight'), '65');
    await tester.ensureVisible(check);
    await tester.pumpAndSettle();
    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(find.textContaining('22.5', findRichText: true), findsOneWidget);
  });

  group('app section', () {
    testWidgets('shows the app on three phones with real screens',
        (tester) async {
      await pump(tester, const Size(1440, 900));
      final screens = tester
          .widgetList<PhoneFrame>(find.byType(PhoneFrame))
          .map((p) => p.screen)
          .toSet();
      expect(
          screens,
          containsAll([
            'assets/images/app/dashboard_en.png',
            'assets/images/app/workout_en.png',
            'assets/images/app/diet_en.png',
          ]));
    });

    testWidgets('offers the Android download; the App Store is not live yet',
        (tester) async {
      await pump(tester, const Size(1440, 900));
      await tester.ensureVisible(find.text('App Store'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Download for Android'), findsOneWidget);
      expect(
          tester.getSemantics(find.bySemanticsLabel('Coming soon App Store')),
          containsSemantics(
              isButton: true, hasEnabledState: true, isEnabled: false));
      expect(
          find.bySemanticsLabel('Or use it in Your browser'), findsOneWidget);
      expect(GymInfo.androidApkUrl, 'downloads/fitness-pro.apk');
    });

    test('every screenshot it uses exists, in both languages', () {
      for (final screen in ['dashboard', 'workout', 'diet', 'progress']) {
        for (final lang in ['en', 'bn']) {
          expect(File('assets/images/app/${screen}_$lang.png').existsSync(),
              isTrue,
              reason:
                  '$screen $lang: run tool/screenshots/make_screenshots.ps1');
        }
      }
    });
  });

  group('gym photos', () {
    testWidgets('without photos there is no gallery and no Gym link',
        (tester) async {
      await pump(tester, const Size(1440, 900));
      expect(find.text('See where you will train'), findsNothing);
      expect(find.text('Gym'), findsNothing);
    });

    testWidgets('photos fill the gallery and open in the viewer',
        (tester) async {
      await pump(tester, const Size(1440, 900),
          media: _photos, reduceMotion: true);
      expect(find.text('See where you will train'), findsOneWidget);
      expect(find.text('Gym'), findsWidgets); // nav and footer link

      final seeAll = find.text('See all 3 photos');
      await tester.ensureVisible(seeAll);
      await tester.pumpAndSettle();
      await tester.tap(seeAll);
      await tester.pumpAndSettle();
      expect(find.text('1 / 3'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(find.text('2 / 3'), findsOneWidget);

      await tester.tap(find.byTooltip('Close photos'));
      await tester.pumpAndSettle();
      expect(find.text('2 / 3'), findsNothing);
    });

    testWidgets('a photo tile opens the viewer at that photo', (tester) async {
      await pump(tester, const Size(1440, 900),
          media: _photos, reduceMotion: true);
      final third = find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == 'Open photo 3 of 3');
      await tester.ensureVisible(third);
      await tester.pumpAndSettle();
      await tester.tap(third);
      await tester.pumpAndSettle();
      expect(find.text('3 / 3'), findsOneWidget);
    });

    test('are read from the gym folder in name order, logo apart', () async {
      final media = await GymMedia.load(_ManifestBundle([
        'assets/icon/icon.png',
        'assets/images/gym/02_weights.JPG',
        'assets/images/gym/logo.png',
        'assets/images/gym/01_floor.webp',
        'assets/images/gym/notes.txt',
        'assets/images/gym/old/03_kept_out.jpg',
        'assets/images/app/dashboard_en.png',
      ]));
      expect(media.logo, 'assets/images/gym/logo.png');
      expect(media.photos, [
        'assets/images/gym/01_floor.webp',
        'assets/images/gym/02_weights.JPG',
      ]);
    });

    test('a photo named _visit is the Visit us photo and stays in the list',
        () async {
      final media = await GymMedia.load(_ManifestBundle([
        'assets/images/gym/01_floor.jpg',
        'assets/images/gym/02_weights.jpg',
        'assets/images/gym/03_racks_Visit.JPG',
      ]));
      expect(media.visit, 'assets/images/gym/03_racks_Visit.JPG');
      expect(media.visitPhoto, media.visit);
      expect(media.photos, hasLength(3));
    });

    test('without a _visit photo the second photo is the Visit us photo', () {
      expect(_photos.visit, isNull);
      expect(_photos.visitPhoto, 'assets/images/gym/02_weights.jpg');
      expect(const GymMedia(photos: ['a.jpg']).visitPhoto, 'a.jpg');
      expect(GymMedia.empty.visitPhoto, isNull);
    });

    test('a missing manifest means no photos, not a crash', () async {
      final media = await GymMedia.load(_EmptyBundle());
      expect(media.hasPhotos, isFalse);
    });
  });

  group('visit us', () {
    testWidgets('links the Facebook page and shows the contact details',
        (tester) async {
      await pump(tester, const Size(1440, 900));
      await tester.ensureVisible(find.text('Facebook page'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Facebook page'), findsOneWidget);
      expect(find.textContaining('fill in gym_info.dart'), findsNothing);
      expect(find.text(GymInfo.address), findsWidgets);
      expect(find.text(GymInfo.phone), findsWidgets);
      // With an address and a phone, directions and call links appear.
      expect(gymDirectionsUrl, contains('google.com/maps'));
      expect(find.bySemanticsLabel('Get directions'), findsOneWidget);
      expect(find.bySemanticsLabel('Call'), findsOneWidget);
    });

    test('placeholders are told apart from real details', () {
      expect(GymInfo.isSet('{{gym_phone}}'), isFalse);
      expect(GymInfo.isSet('  '), isFalse);
      expect(GymInfo.isSet('01700 000000'), isTrue);
    });
  });

  test('the photo grade keeps transparency and keeps grey near grey', () {
    final m = photoGradeMatrix;
    expect(m, hasLength(20));
    expect(m.sublist(15), [0, 0, 0, 1, 0]); // alpha untouched
    double channel(int row, double v) =>
        m[row * 5] * v +
        m[row * 5 + 1] * v +
        m[row * 5 + 2] * v +
        m[row * 5 + 4];
    for (var row = 0; row < 3; row++) {
      expect(channel(row, 128), closeTo(128, 12)); // only a slight tint
    }
    expect(channel(2, 128), greaterThan(channel(1, 128))); // cooled to purple
  });

  test('siteMoney groups thousands', () {
    expect(siteMoney(12000), '12,000');
    expect(siteMoney(1000), '1,000');
    expect(siteMoney(500), '500');
  });
}
