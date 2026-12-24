import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/di/injection.dart';
import '../../core/storage/token_storage.dart';
import '../../presentation/blocs/admin/admin_dashboard_cubit.dart';
import '../../presentation/blocs/admin/admin_gyms_cubit.dart';
import '../../presentation/blocs/admin/admin_users_cubit.dart';
import '../../presentation/blocs/admin/gym_options_cubit.dart';
import '../../presentation/blocs/account/account_cubit.dart';
import '../../presentation/blocs/billing/billing_cubit.dart';
import '../../presentation/blocs/current_user/current_user_cubit.dart';
import '../../presentation/blocs/notifications/notifications_cubit.dart';
import '../../presentation/blocs/profile/profile_bloc.dart';
import '../../presentation/blocs/profile/profile_event.dart';
import '../../presentation/blocs/age/age_cubit.dart';
import '../../presentation/blocs/bmi/bmi_cubit.dart';
import '../../presentation/blocs/exercise/exercise_form_cubit.dart';
import '../../presentation/blocs/exercise/exercise_library_cubit.dart';
import '../../presentation/blocs/subscription/member_fees_cubit.dart';
import '../../presentation/blocs/subscription/my_subscription_cubit.dart';
import '../../presentation/blocs/workout/my_workout_plan_cubit.dart';
import '../../presentation/blocs/workout/weekly_workout_cubit.dart';
import '../../presentation/blocs/workout/workout_plan_editor_cubit.dart';
import '../../domain/entities/exercise_entity.dart';
import '../../domain/entities/workout_exercise_entity.dart';
import '../../presentation/pages/admin/admin_gyms_page.dart';
import '../../presentation/pages/admin/managed_users_page.dart';
import '../../presentation/blocs/forgot_password/forgot_password_cubit.dart';
import '../../presentation/pages/auth/forgot_password_page.dart';
import '../../presentation/pages/auth/signin_page.dart';
import '../../presentation/pages/auth/signup_page.dart';
import '../../presentation/pages/billing/pay_bill_page.dart';
import '../../presentation/pages/dashboard/dashboard_page.dart';
import '../../presentation/pages/landing/landing_page.dart';
import '../../presentation/pages/exercises/exercise_details_page.dart';
import '../../presentation/pages/exercises/exercise_form_page.dart';
import '../../presentation/pages/exercises/exercise_library_page.dart';
import '../../presentation/pages/member/member_dashboard_page.dart';
import '../../presentation/pages/notifications/notifications_page.dart';
import '../../presentation/pages/diet/diet_plan_editor_page.dart';
import '../../presentation/pages/diet/my_diet_plan_page.dart';
import '../../presentation/blocs/diet/diet_plan_editor_cubit.dart';
import '../../presentation/blocs/diet/my_diet_plan_cubit.dart';
import '../../presentation/blocs/diet/today_diet_cubit.dart';
import '../../presentation/pages/owner/owner_dashboard_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/pages/subscriptions/member_subscriptions_page.dart';
import '../../presentation/pages/trainer/trainer_dashboard_page.dart';
import '../../presentation/pages/welcome/welcome_page.dart';
import '../../presentation/pages/workout/my_workout_plan_page.dart';
import '../../presentation/pages/workout/workout_plan_editor_page.dart';
import '../../presentation/splash/splash_page.dart';
import 'app_routes.dart';

class AppRouter {
  final TokenStorage tokenStorage;
  AppRouter(this.tokenStorage);

  /// Dashboard for a signed-in user's backend roles. A user with several
  /// roles gets the highest one: OWNER > MANAGER (admin) > TRAINER >
  /// everyone else (ROLE_USER = gym member).
  static String homeForRoles(List<String> roles) {
    if (roles.contains('ROLE_OWNER')) return AppRoutes.ownerDashboard;
    if (roles.contains('ROLE_MANAGER')) return AppRoutes.dashboard;
    if (roles.contains('ROLE_TRAINER')) return AppRoutes.trainerDashboard;
    return AppRoutes.memberDashboard;
  }

  /// Where [location] must send the user instead, or null to let them in.
  /// Pure so the access rules can be tested without building any page.
  @visibleForTesting
  static String? redirectFor({
    required String location,
    required bool hasToken,
    required List<String> roles,
    bool isWeb = false,
  }) {
    // In a browser the gym's website is the first page; the apps open on the
    // splash, which leaves on its own timer (to sign-in).
    if (location == AppRoutes.splash) return isWeb ? AppRoutes.landing : null;
    // The website is public, and only exists on the web.
    if (location == AppRoutes.landing) return isWeb ? null : AppRoutes.splash;

    final onAuthPage = location == AppRoutes.signin ||
        location == AppRoutes.signup ||
        location == AppRoutes.forgotPassword;
    if (!hasToken) return onAuthPage ? null : AppRoutes.signin;

    // Token আছে — role দেখে সঠিক dashboard এ পাঠাও
    final home = homeForRoles(roles);
    if (onAuthPage) return home;
    // A user may only open their own role's dashboard.
    if (AppRoutes.dashboards.contains(location) && location != home) {
      return home;
    }
    // Fee collection is the admin's job; the backend refuses everyone else.
    if (AppRoutes.adminOnly.contains(location) &&
        !roles.contains('ROLE_MANAGER')) {
      return home;
    }
    // Trainer's member list and diet editor: trainers and admins only.
    if ((location == AppRoutes.trainerMembers ||
            location == AppRoutes.trainerDietPlanEditor) &&
        !roles.contains('ROLE_MANAGER') &&
        !roles.contains('ROLE_TRAINER')) {
      return home;
    }
    return null;
  }

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) async => redirectFor(
      location: state.matchedLocation,
      hasToken: await tokenStorage.hasToken(),
      roles: await tokenStorage.getRoles(),
      isWeb: kIsWeb,
    ),
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, __) => const SplashPage()),
      GoRoute(path: AppRoutes.landing, builder: (_, __) => const LandingPage()),
      GoRoute(path: AppRoutes.signin, builder: (_, __) => const SigninPage()),
      GoRoute(
          path: AppRoutes.forgotPassword,
          builder: (_, __) => BlocProvider(
                create: (_) => sl<ForgotPasswordCubit>(),
                child: const ForgotPasswordPage(),
              )),
      GoRoute(
          path: AppRoutes.signup,
          builder: (_, __) => BlocProvider(
                create: (_) => sl<GymOptionsCubit>()..load(),
                child: const SignupPage(),
              )),
      _dashboardRoute(AppRoutes.ownerDashboard, const OwnerDashboardPage()),
      _dashboardRoute(
        AppRoutes.dashboard,
        const DashboardPage(),
        extraProviders: [
          BlocProvider<AdminDashboardCubit>(
            create: (_) => sl<AdminDashboardCubit>()..load(),
          ),
        ],
      ),
      _dashboardRoute(
        AppRoutes.trainerDashboard,
        const TrainerDashboardPage(),
        extraProviders: [
          BlocProvider<AdminUsersCubit>(
            create: (_) =>
                sl<AdminUsersCubit>(instanceName: 'trainerMembers')..load(),
          ),
        ],
      ),
      _dashboardRoute(
        AppRoutes.memberDashboard,
        const MemberDashboardPage(),
        // The member's own subscription card (also sets the phone reminders)
        // and this week's workout plan, shown live on the dashboard.
        extraProviders: [
          BlocProvider<MySubscriptionCubit>(
            create: (_) => sl<MySubscriptionCubit>()..load(),
          ),
          BlocProvider<WeeklyWorkoutCubit>(
            create: (_) => sl<WeeklyWorkoutCubit>()..load(),
          ),
          BlocProvider<TodayDietCubit>(
            create: (_) => sl<TodayDietCubit>()..load(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (_, state) => BlocProvider<CurrentUserCubit>(
          create: (_) => sl<CurrentUserCubit>()..load(),
          // Without a target (e.g. a browser refresh) go through sign-in,
          // which redirects a signed-in user to their dashboard.
          child: WelcomePage(next: state.extra as String? ?? AppRoutes.signin),
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, __) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<ProfileBloc>()..add(LoadProfile())),
            BlocProvider(create: (_) => sl<AccountCubit>()..load()),
          ],
          child: const ProfilePage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.adminUsers,
        builder: (_, state) {
          // `?filter=pending` (AppRoutes.pendingSignups) opens on the
          // sign-ups waiting for approval.
          final pendingOnly = state.uri.queryParameters['filter'] == 'pending';
          return BlocProvider(
            create: (_) {
              final cubit = sl<AdminUsersCubit>();
              if (pendingOnly) cubit.showPending();
              return cubit..load();
            },
            child: const ManagedUsersPage(manage: true),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.trainerMembers,
        builder: (_, __) => BlocProvider(
          create: (_) =>
              sl<AdminUsersCubit>(instanceName: 'trainerMembers')..load(),
          child: const ManagedUsersPage(manage: false),
        ),
      ),
      GoRoute(
        path: AppRoutes.adminGyms,
        builder: (_, __) => BlocProvider(
          create: (_) => sl<AdminGymsCubit>()..load(),
          child: const AdminGymsPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (_, __) => BlocProvider(
          create: (_) => sl<NotificationsCubit>()..load(),
          child: const NotificationsPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.memberSubscriptions,
        builder: (_, __) => BlocProvider(
          create: (_) => sl<MemberFeesCubit>()..load(),
          child: const MemberSubscriptionsPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.payBill,
        builder: (_, __) => BlocProvider(
          create: (_) => sl<BillingCubit>(),
          child: const PayBillPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.myWorkoutPlan,
        builder: (_, __) => BlocProvider(
          create: (_) => sl<MyWorkoutPlanCubit>()..load(),
          child: const MyWorkoutPlanPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.trainerWorkoutPlanEditor,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? const {};
          final memberId = extra['memberId'] as int? ?? 0;
          final memberName = extra['memberName'] as String? ?? '';
          return BlocProvider(
            create: (_) => sl<WorkoutPlanEditorCubit>()
              ..load(memberId: memberId, memberName: memberName),
            child: WorkoutPlanEditorPage(
                memberId: memberId, memberName: memberName),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.myDietPlan,
        builder: (_, __) => BlocProvider(
          create: (_) => sl<MyDietPlanCubit>()..load(),
          child: const MyDietPlanPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.trainerDietPlanEditor,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? const {};
          final memberId = extra['memberId'] as int? ?? 0;
          final memberName = extra['memberName'] as String? ?? '';
          return BlocProvider(
            create: (_) => sl<DietPlanEditorCubit>()
              ..load(memberId: memberId, memberName: memberName),
            child: DietPlanEditorPage(memberName: memberName),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.exercises,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? const {};
          final selectionMode = extra['selectionMode'] as bool? ?? false;
          return BlocProvider(
            create: (_) => sl<ExerciseLibraryCubit>()..load(),
            child: ExerciseLibraryPage(selectionMode: selectionMode),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.exerciseForm,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? const {};
          return BlocProvider(
            create: (_) => sl<ExerciseFormCubit>(),
            child: ExerciseFormPage(
                existing: extra['exercise'] as ExerciseEntity?),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.exerciseDetails,
        builder: (_, state) {
          final extra = state.extra as Map<String, dynamic>? ?? const {};
          return ExerciseDetailsPage(
            exercise: extra['exercise'] as ExerciseEntity?,
            exerciseId: extra['exerciseId'] as int?,
            scheduled: extra['scheduled'] as WorkoutExerciseEntity?,
          );
        },
      ),
    ],
  );

  /// Every dashboard shows the signed-in user's name and the notification
  /// bell, so each gets a page-scoped [CurrentUserCubit] and [NotificationsCubit].
  static GoRoute _dashboardRoute(
    String path,
    Widget page, {
    List<BlocProvider> extraProviders = const [],
  }) =>
      GoRoute(
        path: path,
        builder: (_, __) => MultiBlocProvider(
          providers: [
            BlocProvider<CurrentUserCubit>(
              create: (_) => sl<CurrentUserCubit>()..load(),
            ),
            BlocProvider<NotificationsCubit>(
              create: (_) => sl<NotificationsCubit>()..load(),
            ),
            // Age and BMI cards appear on every role's dashboard.
            BlocProvider<AgeCubit>(create: (_) => sl<AgeCubit>()..load()),
            BlocProvider<BmiCubit>(create: (_) => sl<BmiCubit>()..load()),
            ...extraProviders,
          ],
          child: page,
        ),
      );
}
