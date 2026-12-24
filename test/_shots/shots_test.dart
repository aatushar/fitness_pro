// TEMPORARY: renders the dashboards to PNGs with real fonts so the design
// can be looked at. Run with --update-goldens, then delete this folder.
import 'dart:io';

import 'package:fitness_pro/core/l10n/app_strings.dart';
import 'package:fitness_pro/core/router/app_routes.dart';
import 'package:fitness_pro/core/theme/AppTheme.dart';
import 'package:fitness_pro/domain/entities/bmi_category.dart';
import 'package:fitness_pro/domain/entities/bmi_record_entity.dart';
import 'package:fitness_pro/domain/entities/birth_info_entity.dart';
import 'package:fitness_pro/domain/entities/diet_plan_entity.dart';
import 'package:fitness_pro/domain/entities/member_subscription_entity.dart';
import 'package:fitness_pro/domain/entities/subscription_entity.dart';
import 'package:fitness_pro/domain/usecases/get_birth_info_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_bmi_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_diet_day_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_subscription_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_workout_week_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_notifications_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_renewals_due_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_saved_username_usecase.dart';
import 'package:fitness_pro/domain/usecases/mark_notifications_read_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_birth_info_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_bmi_usecase.dart';
import 'package:fitness_pro/domain/usecases/toggle_workout_exercise_usecase.dart';
import 'package:fitness_pro/domain/entities/app_notification_entity.dart';
import 'package:fitness_pro/presentation/blocs/admin/admin_dashboard_cubit.dart';
import 'package:fitness_pro/presentation/blocs/admin/admin_users_cubit.dart';
import 'package:fitness_pro/presentation/blocs/age/age_cubit.dart';
import 'package:fitness_pro/presentation/blocs/bmi/bmi_cubit.dart';
import 'package:fitness_pro/presentation/blocs/current_user/current_user_cubit.dart';
import 'package:fitness_pro/presentation/blocs/diet/today_diet_cubit.dart';
import 'package:fitness_pro/presentation/blocs/notifications/notifications_cubit.dart';
import 'package:fitness_pro/presentation/blocs/subscription/my_subscription_cubit.dart';
import 'package:fitness_pro/presentation/blocs/workout/weekly_workout_cubit.dart';
import 'package:fitness_pro/presentation/pages/dashboard/dashboard_page.dart';
import 'package:fitness_pro/presentation/pages/member/member_dashboard_page.dart';
import 'package:fitness_pro/presentation/pages/owner/owner_dashboard_page.dart';
import 'package:fitness_pro/presentation/pages/trainer/trainer_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../helpers/fake_repositories.dart';

const _fonts = 'C:/flutter/bin/cache/artifacts/material_fonts';

Future<void> _loadFonts() async {
  Future<ByteData> read(String path) async =>
      ByteData.view(Uint8List.fromList(await File(path).readAsBytes()).buffer);
  final roboto = FontLoader('Roboto');
  for (final w in ['regular', 'medium', 'bold', 'black']) {
    roboto.addFont(read('$_fonts/roboto-$w.ttf'));
  }
  await roboto.load();
  await (FontLoader('MaterialIcons')
        ..addFont(read('$_fonts/materialicons-regular.otf')))
      .load();
  final nirmala = File('C:/Windows/Fonts/Nirmala.ttc');
  if (nirmala.existsSync()) {
    await (FontLoader('Nirmala')..addFont(read(nirmala.path))).load();
  }
}

ThemeData _theme(Brightness b) => AppTheme.build(b,
    textTheme: ThemeData(brightness: b).textTheme.apply(
          fontFamily: 'Roboto',
          fontFamilyFallback: const ['Nirmala'],
        ));

Widget _app(Widget page, Brightness b,
    {List<BlocProvider> extra = const [], Locale? locale}) {
  final auth = FakeAuthRepository()..savedUsername = 'Abdul Alim';
  final notifications = FakeNotificationRepository()
    ..items = [
      AppNotificationEntity(
        id: 1,
        title: 'x',
        message: 'y',
        type: 'SUBSCRIPTION_EXPIRING',
        read: false,
        createdAt: DateTime(2026, 12, 20),
      ),
    ];
  final age = FakeAgeRepository()
    ..info = BirthInfoEntity(birthDateTime: DateTime(1995, 5, 17, 15, 27));
  final bmi = FakeBmiRepository()
    ..records.addAll([
      for (var i = 0; i < 5; i++)
        BmiRecordEntity(
          id: i + 1,
          heightCm: 175,
          weightKg: 78 - i * 2.5,
          bmi: BmiCategory.bmiOf(heightCm: 175, weightKg: 78 - i * 2.5),
          gender: 'MALE',
          ageYears: 30,
          createdAt: DateTime(2026, 6 + i, 10),
        ),
    ]);
  final providers = [
    BlocProvider(
        create: (_) => CurrentUserCubit(GetSavedUsernameUseCase(auth))..load()),
    BlocProvider(
      create: (_) => NotificationsCubit(GetNotificationsUseCase(notifications),
          MarkNotificationsReadUseCase(notifications))
        ..load(),
    ),
    BlocProvider(
        create: (_) =>
            AgeCubit(GetBirthInfoUseCase(age), SaveBirthInfoUseCase(age))
              ..load()),
    BlocProvider(
        create: (_) =>
            BmiCubit(GetBmiUseCase(bmi), SaveBmiUseCase(bmi))..load()),
    ...extra,
  ];
  final router = GoRouter(initialLocation: '/dash', routes: [
    GoRoute(
        path: '/dash',
        builder: (_, __) =>
            MultiBlocProvider(providers: providers, child: page)),
    GoRoute(path: AppRoutes.signin, builder: (_, __) => const SizedBox()),
  ]);
  return MaterialApp.router(
    debugShowCheckedModeBanner: false,
    theme: _theme(b),
    locale: locale,
    supportedLocales: const [Locale('en'), Locale('bn')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    routerConfig: router,
  );
}

MemberSubscriptionEntity _m(
        int id, String name, SubscriptionStatus s, int days, int day) =>
    MemberSubscriptionEntity(
        userId: id,
        username: name,
        email: '',
        status: s,
        daysLeft: days,
        endDate: DateTime(2026, 12, day));

List<BlocProvider> _admin() => [
      BlocProvider<AdminDashboardCubit>(
        create: (_) => AdminDashboardCubit(
          FakeAdminRepository(),
          GetRenewalsDueUseCase(FakeSubscriptionRepository()
            ..members = [
              _m(1, 'Rahim Uddin', SubscriptionStatus.expired, 0, 18),
              _m(2, 'Sumaiya Akter', SubscriptionStatus.expiringSoon, 2, 26),
              _m(3, 'Tanvir Hasan', SubscriptionStatus.expiringSoon, 3, 27),
            ]),
        )..load(),
      ),
    ];

List<BlocProvider> _member() {
  final workout = FakeWorkoutRepository();
  return [
    BlocProvider<MySubscriptionCubit>(
      create: (_) => MySubscriptionCubit(
          GetMySubscriptionUseCase(FakeSubscriptionRepository()),
          FakeReminderScheduler())
        ..load(),
    ),
    BlocProvider<WeeklyWorkoutCubit>(
      create: (_) => WeeklyWorkoutCubit(GetMyWorkoutWeekUseCase(workout),
          ToggleWorkoutExerciseUseCase(workout))
        ..load(),
    ),
    BlocProvider<TodayDietCubit>(
      create: (_) => TodayDietCubit(GetMyDietDayUseCase(FakeDietRepository()
        ..day = DietDayEntity(
            date: DateTime(2026, 12, 24),
            hasPlan: true,
            planTitle: 'Weight loss',
            trainerName: 'Johir Hasan',
            totalCalories: 1070)))
        ..load(),
    ),
  ];
}

List<BlocProvider> _trainer() => [
      BlocProvider<AdminUsersCubit>(
        create: (_) =>
            AdminUsersCubit(FakeAdminRepository(), trainerMode: true)..load(),
      ),
    ];

Future<void> _shot(WidgetTester tester, String name, Widget app, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(app);
  await tester.pump(const Duration(milliseconds: 50));
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      final image = e.widget as Image;
      await precacheImage(image.image, e);
    }
  });
  await tester.pump(const Duration(seconds: 2));
  await expectLater(find.byType(MaterialApp), matchesGoldenFile('out/$name.png'));
}

void main() {
  setUpAll(_loadFonts);
  tearDown(() => AppStrings.current = AppLanguage.english);

  const phone = Size(390, 844);
  const tall = Size(390, 2900);
  const tablet = Size(820, 1180);
  const desktop = Size(1440, 900);
  const landscape = Size(844, 390);

  testWidgets('admin phone light', (t) => _shot(t, 'admin_phone_light',
      _app(const DashboardPage(), Brightness.light, extra: _admin()), phone));
  testWidgets('admin full light', (t) => _shot(t, 'admin_full_light',
      _app(const DashboardPage(), Brightness.light, extra: _admin()), tall));
  testWidgets('admin full dark', (t) => _shot(t, 'admin_full_dark',
      _app(const DashboardPage(), Brightness.dark, extra: _admin()), tall));
  testWidgets('admin tablet dark', (t) => _shot(t, 'admin_tablet_dark',
      _app(const DashboardPage(), Brightness.dark, extra: _admin()), tablet));
  testWidgets('admin desktop light', (t) => _shot(t, 'admin_desktop_light',
      _app(const DashboardPage(), Brightness.light, extra: _admin()), desktop));
  testWidgets('admin landscape dark', (t) => _shot(t, 'admin_landscape_dark',
      _app(const DashboardPage(), Brightness.dark, extra: _admin()), landscape));
  testWidgets('member full dark', (t) => _shot(t, 'member_full_dark',
      _app(const MemberDashboardPage(), Brightness.dark, extra: _member()), tall));
  testWidgets('trainer phone light', (t) => _shot(t, 'trainer_full_light',
      _app(const TrainerDashboardPage(), Brightness.light, extra: _trainer()),
      const Size(390, 1900)));
  testWidgets('owner phone dark', (t) => _shot(t, 'owner_phone_dark',
      _app(const OwnerDashboardPage(), Brightness.dark), const Size(390, 1500)));
  testWidgets('admin bangla dark', (t) async {
    AppStrings.current = AppLanguage.bangla;
    await _shot(
        t,
        'admin_bangla_dark',
        _app(const DashboardPage(), Brightness.dark,
            extra: _admin(), locale: const Locale('bn')),
        tall);
  });
}
