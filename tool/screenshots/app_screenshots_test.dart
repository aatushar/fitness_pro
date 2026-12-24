// Renders the member app's screens, with sample data and the app's real
// font, into assets/images/app/ for the website's app section.
//
//   powershell -ExecutionPolicy Bypass -File tool/screenshots/make_screenshots.ps1
//
// Lives outside test/ so `flutter test` never runs it: it writes files.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:fitness_pro/core/l10n/app_strings.dart';
import 'package:fitness_pro/core/theme/app_colors.dart';
import 'package:fitness_pro/core/theme/app_palette.dart';
import 'package:fitness_pro/domain/entities/app_notification_entity.dart';
import 'package:fitness_pro/domain/entities/birth_info_entity.dart';
import 'package:fitness_pro/domain/entities/bmi_category.dart';
import 'package:fitness_pro/domain/entities/bmi_record_entity.dart';
import 'package:fitness_pro/domain/entities/day_workout_entity.dart';
import 'package:fitness_pro/domain/entities/diet_plan_entity.dart';
import 'package:fitness_pro/domain/entities/month_workout_entity.dart';
import 'package:fitness_pro/domain/entities/subscription_entity.dart';
import 'package:fitness_pro/domain/entities/week_workout_entity.dart';
import 'package:fitness_pro/domain/entities/workout_exercise_entity.dart';
import 'package:fitness_pro/domain/entities/workout_progress_entity.dart';
import 'package:fitness_pro/domain/usecases/complete_workout_exercise_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_birth_info_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_bmi_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_diet_day_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_diet_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_subscription_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_workout_month_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_workout_week_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_notifications_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_saved_username_usecase.dart';
import 'package:fitness_pro/domain/usecases/mark_notifications_read_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_birth_info_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_bmi_usecase.dart';
import 'package:fitness_pro/domain/usecases/signin_usecase.dart';
import 'package:fitness_pro/domain/usecases/signout_usecase.dart';
import 'package:fitness_pro/domain/usecases/signup_usecase.dart';
import 'package:fitness_pro/domain/usecases/toggle_workout_exercise_usecase.dart';
import 'package:fitness_pro/domain/usecases/uncomplete_workout_exercise_usecase.dart';
import 'package:fitness_pro/presentation/blocs/age/age_cubit.dart';
import 'package:fitness_pro/presentation/blocs/auth/auth_bloc.dart';
import 'package:fitness_pro/presentation/blocs/bmi/bmi_cubit.dart';
import 'package:fitness_pro/presentation/blocs/current_user/current_user_cubit.dart';
import 'package:fitness_pro/presentation/blocs/diet/my_diet_plan_cubit.dart';
import 'package:fitness_pro/presentation/blocs/diet/today_diet_cubit.dart';
import 'package:fitness_pro/presentation/blocs/notifications/notifications_cubit.dart';
import 'package:fitness_pro/presentation/blocs/subscription/my_subscription_cubit.dart';
import 'package:fitness_pro/presentation/blocs/theme/theme_cubit.dart';
import 'package:fitness_pro/presentation/blocs/workout/my_workout_plan_cubit.dart';
import 'package:fitness_pro/presentation/blocs/workout/weekly_workout_cubit.dart';
import 'package:fitness_pro/presentation/pages/diet/my_diet_plan_page.dart';
import 'package:fitness_pro/presentation/pages/member/member_dashboard_page.dart';
import 'package:fitness_pro/presentation/pages/workout/my_workout_plan_page.dart';
import 'package:fitness_pro/presentation/widgets/bmi/body_stats.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../test/helpers/fake_repositories.dart';

const _outDir = 'assets/images/app';
const _fontsDir = 'build/screenshot_fonts';

/// An iPhone-sized screen, written at 2x.
const _screen = Size(390, 844);
const _pixelRatio = 2.0;
const _statusBar = 47.0;
const _homeIndicator = 34.0;

// ───────────────────────────── Fonts ─────────────────────────────

String _flutterRoot() {
  final env = Platform.environment['FLUTTER_ROOT'];
  if (env != null && env.isNotEmpty) return env;
  final exe = Platform.resolvedExecutable.replaceAll(r'\', '/');
  final i = exe.indexOf('/bin/cache/');
  if (i < 0) throw StateError('Cannot find the Flutter SDK from $exe');
  return exe.substring(0, i);
}

Future<void> _loadFamily(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    final file = File(p);
    if (!file.existsSync()) {
      throw StateError(
          'Missing font $p. Run tool/screenshots/make_screenshots.ps1, '
          'which downloads the fonts first.');
    }
    loader.addFont(Future.value(ByteData.sublistView(file.readAsBytesSync())));
  }
  await loader.load();
}

Future<void> _loadFonts() async {
  await _loadFamily('Inter', [
    for (final w in [400, 500, 600, 700, 800]) '$_fontsDir/inter_$w.ttf',
  ]);
  await _loadFamily('MaterialIcons', [
    '${_flutterRoot()}/bin/cache/artifacts/material_fonts/materialicons-regular.otf',
  ]);
  // Bangla falls back to the Windows system font, as on a real device.
  const nirmala = 'C:/Windows/Fonts/Nirmala.ttc';
  if (File(nirmala).existsSync()) await _loadFamily('Nirmala', [nirmala]);
  // Colour emoji, which the app uses in a few cards.
  const emoji = 'C:/Windows/Fonts/seguiemj.ttf';
  if (File(emoji).existsSync()) await _loadFamily('Emoji', [emoji]);
}

// ───────────────────────────── App shell ─────────────────────────────

/// AppTheme.dark with the font loaded above instead of a network fetch.
ThemeData _theme() => ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.purple,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkTextPrim,
        outline: AppColors.darkBorder,
        error: AppColors.danger,
      ),
      fontFamily: 'Inter',
      fontFamilyFallback: const ['Nirmala', 'Emoji'],
      extensions: const [AppPalette.dark],
      useMaterial3: true,
    );

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurface;
    // Sits above the navigator, outside any Material, so it brings its own.
    return Material(
      type: MaterialType.transparency,
      child: SizedBox(
        height: _statusBar,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 14, 26, 0),
          child: Row(children: [
            Text('9:41',
                style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: color)),
            const Spacer(),
            Icon(Icons.signal_cellular_alt_rounded, size: 18, color: color),
            const SizedBox(width: 5),
            Icon(Icons.wifi_rounded, size: 18, color: color),
            const SizedBox(width: 5),
            RotatedBox(
              quarterTurns: 1,
              child: Icon(Icons.battery_full_rounded, size: 22, color: color),
            ),
          ]),
        ),
      ),
    );
  }
}

Widget _app(Widget page, {required bool bangla}) {
  final auth = FakeAuthRepository();
  final router = GoRouter(
    initialLocation: '/page',
    routes: [GoRoute(path: '/page', builder: (_, __) => page)],
  );
  return MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => ThemeCubit()),
      BlocProvider(
        create: (_) => AuthBloc(SignupUseCase(auth), SigninUseCase(auth),
            SignoutUseCase(auth, FakeReminderScheduler())),
      ),
    ],
    child: MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: _theme(),
      darkTheme: _theme(),
      themeMode: ThemeMode.dark,
      locale: Locale(bangla ? 'bn' : 'en'),
      supportedLocales: const [Locale('en'), Locale('bn')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: router,
      builder: (context, child) => Stack(children: [
        child!,
        const Positioned(top: 0, left: 0, right: 0, child: _StatusBar()),
      ]),
    ),
  );
}

// ───────────────────────────── Sample data ─────────────────────────────

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
final _today = _day(DateTime.now());
final _monday = _today.subtract(Duration(days: _today.weekday - 1));

/// A six day split; Sunday is rest.
const _split = <(String, List<(String, String, int, String)>)>[
  (
    'Chest and triceps',
    [
      ('Bench Press', 'Chest', 4, '10'),
      ('Incline Dumbbell Press', 'Chest', 3, '12'),
      ('Cable Fly', 'Chest', 3, '15'),
      ('Tricep Pushdown', 'Arms', 3, '12'),
      ('Overhead Extension', 'Arms', 3, '12'),
    ]
  ),
  (
    'Back and biceps',
    [
      ('Lat Pulldown', 'Back', 4, '12'),
      ('Seated Cable Row', 'Back', 3, '12'),
      ('Deadlift', 'Back', 4, '6'),
      ('Barbell Curl', 'Arms', 3, '10'),
      ('Hammer Curl', 'Arms', 3, '12'),
    ]
  ),
  (
    'Legs',
    [
      ('Barbell Squat', 'Legs', 4, '8'),
      ('Leg Press', 'Legs', 3, '12'),
      ('Romanian Deadlift', 'Legs', 3, '10'),
      ('Leg Curl', 'Legs', 3, '12'),
      ('Calf Raise', 'Legs', 4, '15'),
    ]
  ),
  (
    'Shoulders and core',
    [
      ('Overhead Press', 'Shoulders', 4, '8'),
      ('Lateral Raise', 'Shoulders', 3, '15'),
      ('Face Pull', 'Shoulders', 3, '15'),
      ('Plank', 'Core', 3, '60 sec'),
      ('Hanging Leg Raise', 'Core', 3, '12'),
    ]
  ),
  (
    'Upper body',
    [
      ('Pull Up', 'Back', 4, '8'),
      ('Dumbbell Press', 'Chest', 4, '10'),
      ('Arnold Press', 'Shoulders', 3, '10'),
      ('Cable Curl', 'Arms', 3, '12'),
    ]
  ),
  (
    'Cardio and core',
    [
      ('Treadmill', 'Cardio', 1, '30 mins'),
      ('Rowing Machine', 'Cardio', 1, '10 mins'),
      ('Crunches', 'Core', 3, '20'),
      ('Russian Twist', 'Core', 3, '20'),
    ]
  ),
];

/// The workout planned for [date]; days before today are done, today is
/// partly done.
DayWorkoutEntity _workoutOn(DateTime date) {
  final index = date.weekday - 1; // Monday 0 … Sunday 6
  if (index == 6) {
    return DayWorkoutEntity(
        date: date,
        hasPlan: true,
        restDay: true,
        status: WorkoutDayStatus.rest);
  }
  final (title, list) = _split[index];
  final isPast = date.isBefore(_today);
  final isToday = date == _today;
  // One missed day earlier in the month keeps the calendar honest.
  final missed = isPast && date.day % 9 == 4;
  final exercises = [
    for (final (i, (name, group, sets, reps)) in list.indexed)
      WorkoutExerciseEntity(
        exerciseId: date.day * 10 + i,
        libraryExerciseId: i + 1,
        name: name,
        muscleGroup: group,
        sets: sets,
        reps: reps,
        completed: missed ? false : (isPast || (isToday && i < 2)),
      ),
  ];
  final done = exercises.where((e) => e.completed == true).length;
  return DayWorkoutEntity(
    date: date,
    hasPlan: true,
    restDay: false,
    status: WorkoutDayStatus.workout,
    dayTitle: title,
    exercises: exercises,
    completedCount: done,
    totalCount: exercises.length,
    progressPercent: done * 100 ~/ exercises.length,
  );
}

WeekWorkoutEntity _week() => WeekWorkoutEntity(
      hasPlan: true,
      planTitle: 'Strength builder',
      weekStart: _monday,
      weekEnd: _monday.add(const Duration(days: 6)),
      days: [
        for (var i = 0; i < 7; i++) _workoutOn(_monday.add(Duration(days: i))),
      ],
    );

MonthWorkoutEntity _month() {
  final start = DateTime(_today.year, _today.month, 1);
  final end = DateTime(_today.year, _today.month + 1, 0);
  final days = [
    for (var d = 1; d <= end.day; d++)
      _workoutOn(DateTime(_today.year, _today.month, d)),
  ];
  final training = days.where((d) => !d.restDay).toList();
  final done = training
      .where((d) => d.totalCount > 0 && d.completedCount == d.totalCount)
      .length;
  final past = training.where((d) => d.date.isBefore(_today)).length;
  WorkoutProgressPeriod period(DateTime from, DateTime to) {
    final inRange =
        training.where((d) => !d.date.isBefore(from) && !d.date.isAfter(to));
    final c = inRange.fold<int>(0, (n, d) => n + d.completedCount);
    final t = inRange.fold<int>(0, (n, d) => n + d.totalCount);
    return WorkoutProgressPeriod(
        from: from,
        to: to,
        completed: c,
        total: t,
        percent: t == 0 ? 0 : c * 100 ~/ t);
  }

  return MonthWorkoutEntity(
    hasPlan: true,
    planTitle: 'Strength builder',
    planStartDate: start,
    planEndDate: end,
    monthStart: start,
    monthEnd: end,
    today: _today,
    days: days,
    progress: WorkoutProgressEntity(
      date: _today,
      day: period(_today, _today),
      week: period(_monday, _monday.add(const Duration(days: 6))),
      month: period(start, end),
      totalScheduled: training.length,
      totalCompleted: done,
      totalPending: training.length - past,
      missed: past - done,
    ),
  );
}

List<DietMealEntity> _meals(int day, {required bool bangla}) => [
      DietMealEntity(
          dayNumber: day,
          mealType: DietMealType.breakfast,
          mealTime: '08:00',
          items: bangla
              ? 'ওটস, একটা কলা আর ২টা সেদ্ধ ডিম'
              : 'Oats with a banana and 2 boiled eggs',
          calories: 420),
      DietMealEntity(
          dayNumber: day,
          mealType: DietMealType.morningSnack,
          mealTime: '11:00',
          items: bangla
              ? 'একমুঠো বাদাম আর একটা আপেল'
              : 'A handful of nuts and an apple',
          calories: 190),
      DietMealEntity(
          dayNumber: day,
          mealType: DietMealType.lunch,
          mealTime: '13:30',
          items: bangla
              ? 'লাল চালের ভাত, মাছের ঝোল, সবজি আর সালাদ'
              : 'Brown rice, fish curry, vegetables and salad',
          calories: 650,
          notes: bangla ? 'তেল কম' : 'Less oil'),
      DietMealEntity(
          dayNumber: day,
          mealType: DietMealType.eveningSnack,
          mealTime: '17:30',
          items: bangla ? 'টক দই আর ছোলা' : 'Yogurt and boiled chickpeas',
          calories: 210),
      DietMealEntity(
          dayNumber: day,
          mealType: DietMealType.dinner,
          mealTime: '21:00',
          items: bangla
              ? 'গ্রিল চিকেন, ডাল আর শসার সালাদ'
              : 'Grilled chicken, lentils and cucumber salad',
          calories: 520),
    ];

DietPlanEntity _dietPlan({required bool bangla}) => DietPlanEntity(
      id: 1,
      memberId: 1,
      memberName: 'Rakibul Hasan',
      trainerName: 'Johir Hasan',
      title: bangla ? 'চর্বি কমানো আর পেশি গঠন' : 'Fat loss and muscle gain',
      planType: DietPlanType.weekly,
      startDate: _monday,
      dailyCalories: 2000,
      waterLiters: 3,
      notes: bangla
          ? 'চিনি নয়। রাতের খাবারের পর ২০ মিনিট হাঁটুন।'
          : 'No sugar. Walk 20 minutes after dinner.',
      todayDayNumber: _today.weekday,
      meals: [
        for (var d = 1; d <= 7; d++) ..._meals(d, bangla: bangla),
      ],
    );

/// Six check ins, about a month apart, losing weight steadily.
final _bmiRecords = [
  for (final (i, kg) in [84.0, 82.3, 80.6, 78.7, 76.6, 74.8].indexed)
    BmiRecordEntity(
      id: i + 1,
      heightCm: 175,
      weightKg: kg,
      bmi: BmiCategory.bmiOf(heightCm: 175, weightKg: kg),
      gender: 'MALE',
      ageYears: 29,
      createdAt: _today.subtract(Duration(days: (5 - i) * 30)),
    ),
];

Widget _dashboard({required bool bangla}) {
  final auth = FakeAuthRepository()..savedUsername = 'Rakibul Hasan';
  final notifications = FakeNotificationRepository()
    ..items = [
      AppNotificationEntity(
        id: 1,
        title: 'Your diet chart is ready',
        message: 'Johir Hasan updated your weekly diet chart.',
        type: 'DIET_PLAN_UPDATED',
        read: false,
        createdAt: _today,
      ),
    ];
  final diet = _dietPlan(bangla: bangla);
  final todayMeals = diet.mealsOn(_today.weekday);
  return MultiBlocProvider(
    providers: [
      BlocProvider(
          create: (_) =>
              CurrentUserCubit(GetSavedUsernameUseCase(auth))..load()),
      BlocProvider(
        create: (_) => NotificationsCubit(
          GetNotificationsUseCase(notifications),
          MarkNotificationsReadUseCase(notifications),
        )..load(),
      ),
      BlocProvider<AgeCubit>(create: (_) {
        final age = FakeAgeRepository()
          ..info = BirthInfoEntity(birthDateTime: DateTime(1997, 3, 12, 6, 30));
        return AgeCubit(GetBirthInfoUseCase(age), SaveBirthInfoUseCase(age))
          ..load();
      }),
      BlocProvider<BmiCubit>(create: (_) {
        final bmi = FakeBmiRepository()..records.addAll(_bmiRecords);
        return BmiCubit(GetBmiUseCase(bmi), SaveBmiUseCase(bmi))..load();
      }),
      BlocProvider(
        create: (_) => MySubscriptionCubit(
          GetMySubscriptionUseCase(FakeSubscriptionRepository()
            ..mine = SubscriptionEntity(
              status: SubscriptionStatus.active,
              startDate: _today.subtract(const Duration(days: 10)),
              endDate: _today.add(const Duration(days: 20)),
              daysLeft: 20,
              totalDays: 30,
              planMonths: 1,
              lastAmount: 1000,
            )),
          FakeReminderScheduler(),
        )..load(),
      ),
      BlocProvider(create: (_) {
        final repo = FakeWorkoutRepository()..week = _week();
        return WeeklyWorkoutCubit(
            GetMyWorkoutWeekUseCase(repo), ToggleWorkoutExerciseUseCase(repo))
          ..load();
      }),
      BlocProvider(
        create: (_) => TodayDietCubit(GetMyDietDayUseCase(FakeDietRepository()
          ..day = DietDayEntity(
            date: _today,
            hasPlan: true,
            planTitle: diet.title,
            planType: diet.planType,
            trainerName: diet.trainerName,
            dailyCalories: diet.dailyCalories,
            waterLiters: diet.waterLiters,
            totalCalories:
                todayMeals.fold<int>(0, (n, m) => n + (m.calories ?? 0)),
            meals: todayMeals,
          )))
          ..load(),
      ),
    ],
    child: const MemberDashboardPage(),
  );
}

Widget _workoutPage() => BlocProvider(
      create: (_) {
        final repo = FakeWorkoutRepository()..month = _month();
        return MyWorkoutPlanCubit(
          GetMyWorkoutMonthUseCase(repo),
          CompleteWorkoutExerciseUseCase(repo),
          UncompleteWorkoutExerciseUseCase(repo),
        )..load();
      },
      child: const MyWorkoutPlanPage(),
    );

Widget _dietPage({required bool bangla}) => BlocProvider(
      create: (_) => MyDietPlanCubit(GetMyDietPlanUseCase(
          FakeDietRepository()..plan = _dietPlan(bangla: bangla)))
        ..load(),
      child: const MyDietPlanPage(),
    );

// ───────────────────────────── Capture ─────────────────────────────

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _shoot(
  WidgetTester tester,
  String name,
  Widget page, {
  required bool bangla,
  Finder? scrollTo,
}) async {
  AppStrings.current = bangla ? AppLanguage.bangla : AppLanguage.english;
  tester.view.physicalSize = _screen * _pixelRatio;
  tester.view.devicePixelRatio = _pixelRatio;
  tester.view.padding = const FakeViewPadding(
      top: _statusBar * _pixelRatio, bottom: _homeIndicator * _pixelRatio);
  tester.view.viewPadding = tester.view.padding;
  addTearDown(tester.view.reset);

  final boundary = GlobalKey();
  await tester.pumpWidget(
      RepaintBoundary(key: boundary, child: _app(page, bangla: bangla)));
  await _settle(tester);

  if (scrollTo != null) {
    await tester.runAsync(() async {});
    final target = tester.element(scrollTo.first);
    Scrollable.ensureVisible(target, alignment: 0.04);
    await _settle(tester);
  }

  // Decode every image on screen so it is in the picture.
  await tester.runAsync(() async {
    for (final e in find.byType(Image).evaluate()) {
      await precacheImage((e.widget as Image).image, e);
    }
  });
  await _settle(tester);

  await tester.runAsync(() async {
    final box =
        boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await box.toImage(pixelRatio: _pixelRatio);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$_outDir/${name}_${bangla ? 'bn' : 'en'}.png')
      ..createSync(recursive: true);
    file.writeAsBytesSync(png!.buffer.asUint8List());
    // ignore: avoid_print
    print('wrote ${file.path} (${image.width}x${image.height})');
  });

  // Unmount so timers the page started are cancelled before the next shot.
  await tester.pumpWidget(const SizedBox());
}

void main() {
  setUpAll(_loadFonts);
  // A test helper on purpose: this file is a test, just kept out of test/.
  // ignore: invalid_use_of_visible_for_testing_member
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => AppStrings.current = AppLanguage.english);

  for (final bangla in [false, true]) {
    final lang = bangla ? 'bn' : 'en';
    testWidgets(
        'dashboard $lang',
        (t) =>
            _shoot(t, 'dashboard', _dashboard(bangla: bangla), bangla: bangla));
    testWidgets(
        'progress $lang',
        (t) => _shoot(t, 'progress', _dashboard(bangla: bangla),
            bangla: bangla, scrollTo: find.byType(BodyStatsRow)));
    testWidgets('workout $lang',
        (t) => _shoot(t, 'workout', _workoutPage(), bangla: bangla));
    testWidgets('diet $lang',
        (t) => _shoot(t, 'diet', _dietPage(bangla: bangla), bangla: bangla));
  }
}
