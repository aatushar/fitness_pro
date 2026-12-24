import 'package:fitness_pro/core/router/app_routes.dart';
import 'package:fitness_pro/core/theme/AppTheme.dart';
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
import 'package:fitness_pro/presentation/widgets/app_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../helpers/fake_repositories.dart';

/// Every page a dashboard links to, as a stand-in that shows where it is.
const _targets = [
  AppRoutes.memberSubscriptions,
  AppRoutes.adminUsers,
  AppRoutes.adminGyms,
  AppRoutes.trainerMembers,
  AppRoutes.exercises,
  AppRoutes.profile,
  AppRoutes.notifications,
  AppRoutes.myWorkoutPlan,
  AppRoutes.myDietPlan,
  AppRoutes.trainerWorkoutPlanEditor,
  AppRoutes.trainerDietPlanEditor,
  AppRoutes.payBill,
];

class _Stub extends StatelessWidget {
  final String location;
  const _Stub(this.location);

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: TextButton(
            onPressed: () => context.pop(),
            child: Text('page $location'),
          ),
        ),
      );
}

/// [page] with the providers every dashboard route gives it, inside a
/// router whose other pages are [_Stub]s.
Widget _app(Widget page, {List<BlocProvider> extra = const []}) {
  final auth = FakeAuthRepository()..savedUsername = 'Alim';
  final notifications = FakeNotificationRepository();
  final age = FakeAgeRepository();
  final bmi = FakeBmiRepository();
  final providers = [
    BlocProvider(
        create: (_) => CurrentUserCubit(GetSavedUsernameUseCase(auth))..load()),
    BlocProvider(
      create: (_) => NotificationsCubit(
        GetNotificationsUseCase(notifications),
        MarkNotificationsReadUseCase(notifications),
      )..load(),
    ),
    BlocProvider(
      create: (_) =>
          AgeCubit(GetBirthInfoUseCase(age), SaveBirthInfoUseCase(age))..load(),
    ),
    BlocProvider(
      create: (_) => BmiCubit(GetBmiUseCase(bmi), SaveBmiUseCase(bmi))..load(),
    ),
    ...extra,
  ];
  final router = GoRouter(
    initialLocation: '/dash',
    routes: [
      GoRoute(
        path: '/dash',
        builder: (_, __) => MultiBlocProvider(providers: providers, child: page),
      ),
      for (final path in _targets)
        GoRoute(
            path: path, builder: (_, state) => _Stub(state.uri.toString())),
    ],
  );
  return MaterialApp.router(
    theme: AppTheme.build(Brightness.light),
    routerConfig: router,
  );
}

/// A phone-width window tall enough to show the whole dashboard, so every
/// tile can be tapped without scrolling.
void _tallPhone(WidgetTester tester) => _window(tester, const Size(400, 3200));

void _window(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

MemberSubscriptionEntity _member(
        int id, String name, SubscriptionStatus status, int daysLeft) =>
    MemberSubscriptionEntity(
      userId: id,
      username: name,
      email: '',
      status: status,
      endDate: DateTime(2026, 12, 10 + daysLeft),
      daysLeft: daysLeft,
    );

AdminDashboardCubit _adminCubit({
  FakeAdminRepository? admin,
  FakeSubscriptionRepository? subscriptions,
}) =>
    AdminDashboardCubit(
      admin ?? FakeAdminRepository(),
      GetRenewalsDueUseCase(subscriptions ??
          (FakeSubscriptionRepository()
            ..members = [
              _member(1, 'Active Ali', SubscriptionStatus.active, 20),
              _member(2, 'Soon Sami', SubscriptionStatus.expiringSoon, 2),
              _member(3, 'Expired Ema', SubscriptionStatus.expired, 0),
            ])),
    );

Widget _adminApp({AdminDashboardCubit? cubit}) => _app(
      const DashboardPage(),
      extra: [BlocProvider<AdminDashboardCubit>(create: (_) => (cubit ?? _adminCubit())..load())],
    );

int _navIndex(WidgetTester tester) => tester
    .widget<AppBottomNav>(find.byType(AppBottomNav, skipOffstage: false))
    .currentIndex;

void main() {
  group('manager dashboard', () {
    testWidgets('shows the server numbers', (tester) async {
      _tallPhone(tester);
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      // FakeAdminRepository: 3000 collected; 5 members, 3 active, 1 ending
      // soon, 1 expired; 2 trainers; 1 gym.
      expect(find.text('৳ 3,000'), findsOneWidget);
      expect(find.bySemanticsLabel('Total members, 5'), findsOneWidget);
      expect(find.bySemanticsLabel('Active, 3'), findsOneWidget);
      expect(find.bySemanticsLabel('Expiring soon, 1'), findsOneWidget);
      expect(find.bySemanticsLabel('Expired, 1'), findsOneWidget);
      expect(find.bySemanticsLabel('Trainers, 2'), findsOneWidget);
      expect(find.bySemanticsLabel('Gyms, 1'), findsOneWidget);
      expect(find.text('Membership status'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('needs-attention rows open the right list', (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      expect(find.text('1 membership has expired'), findsOneWidget);
      expect(find.text('1 membership is expiring soon'), findsOneWidget);

      await tester.tap(find.text('1 sign-up is waiting for approval'));
      await tester.pumpAndSettle();
      expect(find.text('page /admin/users?filter=pending'), findsOneWidget);
    });

    testWidgets('renewals list the expired member first, and no one paid up',
        (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      expect(find.text('Active Ali'), findsNothing);
      expect(tester.getTopLeft(find.text('Expired Ema')).dy,
          lessThan(tester.getTopLeft(find.text('Soon Sami')).dy));
      expect(find.text('Ends in 2 days · 12 Dec 2026'), findsOneWidget);
    });

    testWidgets('a quick action opens its page; back selects home again',
        (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Collect a member’s fee'));
      await tester.pumpAndSettle();
      expect(find.text('page /member-subscriptions'), findsOneWidget);

      await tester.tap(find.text('page /member-subscriptions'));
      await tester.pumpAndSettle();
      expect(find.text('Overview'), findsOneWidget);
    });

    testWidgets('a stat tile opens its list', (tester) async {
      _tallPhone(tester);
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      await tester.tap(find.bySemanticsLabel('Gyms, 1'));
      await tester.pumpAndSettle();
      expect(find.text('page /admin/gyms'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('a nav item stays selected while its page is open',
        (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();
      expect(_navIndex(tester), 0);

      await tester.tap(find.text('Users'));
      await tester.pumpAndSettle();
      expect(find.text('page /admin/users'), findsOneWidget);
      expect(_navIndex(tester), 2);

      await tester.tap(find.text('page /admin/users'));
      await tester.pumpAndSettle();
      expect(_navIndex(tester), 0);
    });

    testWidgets('a double tap opens the page once', (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      final tile = find.text('Collect a member’s fee');
      // Both taps land before a frame, the case a plain push would double.
      await tester.tap(tile);
      await tester.tap(tile);
      await tester.pumpAndSettle();

      expect(find.byType(_Stub, skipOffstage: false), findsOneWidget);
      await tester.tap(find.text('page /member-subscriptions'));
      await tester.pumpAndSettle();
      expect(find.byType(_Stub, skipOffstage: false), findsNothing);
      expect(find.text('Overview'), findsOneWidget);
    });

    testWidgets('a failed first load offers Try again, which recovers',
        (tester) async {
      _tallPhone(tester);
      final admin = FakeAdminRepository()..error = StateError('offline');
      await tester.pumpWidget(_adminApp(cubit: _adminCubit(admin: admin)));
      await tester.pumpAndSettle();
      expect(find.text('৳ 3,000'), findsNothing);

      admin.error = null;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('৳ 3,000'), findsOneWidget);
    });

    testWidgets('nothing due: no attention card, an empty renewals note',
        (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_adminApp(
        cubit: _adminCubit(
          admin: FakeAdminRepository()..users = const [],
          subscriptions: FakeSubscriptionRepository(),
        ),
      ));
      await tester.pumpAndSettle();

      // No pending sign-ups, so attention shows only the fee rows (the fake
      // summary still has 1 expired and 1 expiring soon).
      expect(find.text('1 sign-up is waiting for approval'), findsNothing);
      expect(find.text('1 membership has expired'), findsOneWidget);
      expect(find.text('No renewals due'), findsOneWidget);
      expect(find.text('No members yet.'), findsOneWidget);
    });
  });

  group('layout follows the screen', () {
    testWidgets('phone: floating bottom bar, one column', (tester) async {
      _window(tester, const Size(390, 844));
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      expect(find.byType(AppBottomNav), findsOneWidget);
      expect(find.byType(AppSideNav), findsNothing);
      expect(tester.getTopLeft(find.text('Quick Actions')).dx,
          tester.getTopLeft(find.text('Overview')).dx);
    });

    testWidgets('landscape phone: a slim rail instead of the bar',
        (tester) async {
      _window(tester, const Size(844, 390));
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      expect(find.byType(AppBottomNav), findsNothing);
      expect(tester.widget<AppSideNav>(find.byType(AppSideNav)).extended,
          isFalse);
    });

    testWidgets('desktop: sidebar and two columns', (tester) async {
      _window(tester, const Size(1440, 900));
      await tester.pumpWidget(_adminApp());
      await tester.pumpAndSettle();

      expect(tester.widget<AppSideNav>(find.byType(AppSideNav)).extended,
          isTrue);
      expect(tester.getTopLeft(find.text('Quick Actions')).dx,
          greaterThan(tester.getTopLeft(find.text('Overview')).dx + 300));

      // The sidebar navigates like the bar.
      await tester.tap(find.text('Exercises'));
      await tester.pumpAndSettle();
      expect(find.text('page /exercises'), findsOneWidget);
    });
  });

  group('member dashboard', () {
    List<BlocProvider> memberProviders(DietDayEntity day) {
      final workout = FakeWorkoutRepository();
      return [
        BlocProvider<MySubscriptionCubit>(
          create: (_) => MySubscriptionCubit(
            GetMySubscriptionUseCase(FakeSubscriptionRepository()),
            FakeReminderScheduler(),
          )..load(),
        ),
        BlocProvider<WeeklyWorkoutCubit>(
          create: (_) => WeeklyWorkoutCubit(
            GetMyWorkoutWeekUseCase(workout),
            ToggleWorkoutExerciseUseCase(workout),
          )..load(),
        ),
        BlocProvider<TodayDietCubit>(
          create: (_) => TodayDietCubit(
              GetMyDietDayUseCase(FakeDietRepository()..day = day))
            ..load(),
        ),
      ];
    }

    testWidgets('shows the trainer named on the diet chart', (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_app(
        const MemberDashboardPage(),
        extra: memberProviders(DietDayEntity(
            date: DateTime(2026, 12, 24),
            hasPlan: true,
            trainerName: 'Johir Hasan')),
      ));
      await tester.pumpAndSettle();

      expect(find.text('My Trainer'), findsOneWidget);
      expect(find.text('Johir Hasan'), findsOneWidget);
    });

    testWidgets('has no trainer card without a trainer', (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_app(
        const MemberDashboardPage(),
        extra: memberProviders(
            DietDayEntity(date: DateTime(2026, 12, 24), hasPlan: false)),
      ));
      await tester.pumpAndSettle();

      expect(find.text('My Trainer'), findsNothing);
      expect(find.text('Johir Hasan'), findsNothing);
    });

    testWidgets('Workout and Diet in the nav open the member’s plans',
        (tester) async {
      _tallPhone(tester);
      await tester.pumpWidget(_app(
        const MemberDashboardPage(),
        extra: memberProviders(
            DietDayEntity(date: DateTime(2026, 12, 24), hasPlan: false)),
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Diet'));
      await tester.pumpAndSettle();
      expect(find.text('page /diet-plan'), findsOneWidget);

      await tester.tap(find.text('page /diet-plan'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Workout'));
      await tester.pumpAndSettle();
      expect(find.text('page /workout-plan'), findsOneWidget);
    });
  });

  testWidgets('trainer: tapping a member offers their workout or diet plan',
      (tester) async {
    _tallPhone(tester);
    await tester.pumpWidget(_app(
      const TrainerDashboardPage(),
      extra: [
        BlocProvider<AdminUsersCubit>(
          create: (_) =>
              AdminUsersCubit(FakeAdminRepository(), trainerMode: true)..load(),
        ),
      ],
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('rakib'));
    await tester.pumpAndSettle();
    expect(find.text('Diet plan'), findsOneWidget);

    await tester.tap(find.text('Workout plan'));
    await tester.pumpAndSettle();
    expect(find.text('page /trainer/workout-plan'), findsOneWidget);
  });

  testWidgets('owner: says reports are not connected, shows no made-up numbers',
      (tester) async {
    _tallPhone(tester);
    await tester.pumpWidget(_app(const OwnerDashboardPage()));
    await tester.pumpAndSettle();

    expect(find.text('Owner reports are not connected yet'), findsOneWidget);
    expect(find.textContaining('৳'), findsNothing);
    expect(find.text('612'), findsNothing);

    await tester.tap(find.text('Notifications'));
    await tester.pumpAndSettle();
    expect(find.text('page /notifications'), findsOneWidget);
  });
}
