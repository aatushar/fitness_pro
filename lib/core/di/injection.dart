import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../../core/network/auth_interceptor.dart';
import '../../core/storage/notification_prompt_storage.dart';
import '../../core/storage/token_storage.dart';
import '../../data/datasources/account_remote_datasource.dart';
import '../../data/datasources/admin_remote_datasource.dart';
import '../../data/datasources/age_remote_datasource.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/billing_remote_datasource.dart';
import '../../data/datasources/bmi_remote_datasource.dart';
import '../../data/datasources/exercise_remote_datasource.dart';
import '../../data/datasources/notification_remote_datasource.dart';
import '../../data/datasources/profile_remote_datasource.dart';
import '../../data/datasources/subscription_remote_datasource.dart';
import '../../data/datasources/workout_remote_datasource.dart';
import '../../data/datasources/diet_remote_datasource.dart';
import '../../data/repositories/diet_repository_impl.dart';
import '../../domain/repositories/diet_repository.dart';
import '../../domain/usecases/delete_member_diet_plan_usecase.dart';
import '../../domain/usecases/get_member_diet_plan_usecase.dart';
import '../../domain/usecases/get_my_diet_day_usecase.dart';
import '../../domain/usecases/get_my_diet_plan_usecase.dart';
import '../../domain/usecases/save_member_diet_plan_usecase.dart';
import '../../presentation/blocs/diet/diet_plan_editor_cubit.dart';
import '../../presentation/blocs/diet/my_diet_plan_cubit.dart';
import '../../presentation/blocs/diet/today_diet_cubit.dart';
import '../../data/repositories/account_repository_impl.dart';
import '../../data/repositories/admin_repository_impl.dart';
import '../../data/repositories/age_repository_impl.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/billing_repository_impl.dart';
import '../../data/repositories/bmi_repository_impl.dart';
import '../../data/repositories/exercise_repository_impl.dart';
import '../../data/repositories/notification_repository_impl.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../data/repositories/subscription_repository_impl.dart';
import '../../data/repositories/workout_repository_impl.dart';
import '../../data/services/local_reminder_scheduler.dart';
import '../../data/services/push_notification_service.dart';
import '../../domain/repositories/account_repository.dart';
import '../../domain/repositories/admin_repository.dart';
import '../../domain/repositories/age_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/billing_repository.dart';
import '../../domain/repositories/bmi_repository.dart';
import '../../domain/repositories/exercise_repository.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../domain/repositories/subscription_repository.dart';
import '../../domain/repositories/workout_repository.dart';
import '../../domain/services/reminder_scheduler.dart';
import '../../domain/usecases/activate_subscription_usecase.dart';
import '../../domain/usecases/complete_workout_exercise_usecase.dart';
import '../../domain/usecases/create_exercise_usecase.dart';
import '../../domain/usecases/delete_exercise_usecase.dart';
import '../../domain/usecases/get_birth_info_usecase.dart';
import '../../domain/usecases/get_bmi_usecase.dart';
import '../../domain/usecases/get_exercise_usecase.dart';
import '../../domain/usecases/get_exercises_usecase.dart';
import '../../domain/usecases/get_member_workout_progress_usecase.dart';
import '../../domain/usecases/get_members_workout_progress_usecase.dart';
import '../../domain/usecases/get_my_workout_month_usecase.dart';
import '../../domain/usecases/initiate_payment_usecase.dart';
import '../../domain/usecases/get_member_subscriptions_usecase.dart';
import '../../domain/usecases/get_renewals_due_usecase.dart';
import '../../domain/usecases/get_my_subscription_usecase.dart';
import '../../domain/usecases/get_notifications_usecase.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/get_saved_username_usecase.dart';
import '../../domain/usecases/mark_notifications_read_usecase.dart';
import '../../domain/usecases/save_birth_info_usecase.dart';
import '../../domain/usecases/save_bmi_usecase.dart';
import '../../domain/usecases/signin_usecase.dart';
import '../../domain/usecases/signout_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import '../../domain/usecases/reset_password_with_date_of_birth_usecase.dart';
import '../../domain/usecases/uncomplete_workout_exercise_usecase.dart';
import '../../domain/usecases/update_exercise_usecase.dart';
import '../../domain/usecases/get_my_workout_week_usecase.dart';
import '../../domain/usecases/toggle_workout_exercise_usecase.dart';
import '../../domain/usecases/get_member_workout_plan_usecase.dart';
import '../../domain/usecases/save_member_workout_plan_usecase.dart';
import '../../domain/usecases/delete_member_workout_plan_usecase.dart';
import '../../presentation/blocs/account/account_cubit.dart';
import '../../presentation/blocs/admin/admin_dashboard_cubit.dart';
import '../../presentation/blocs/admin/admin_gyms_cubit.dart';
import '../../presentation/blocs/admin/admin_users_cubit.dart';
import '../../presentation/blocs/admin/gym_options_cubit.dart';
import '../../presentation/blocs/age/age_cubit.dart';
import '../../presentation/blocs/auth/auth_bloc.dart';
import '../../presentation/blocs/billing/billing_cubit.dart';
import '../../presentation/blocs/bmi/bmi_cubit.dart';
import '../../presentation/blocs/current_user/current_user_cubit.dart';
import '../../presentation/blocs/exercise/exercise_details_cubit.dart';
import '../../presentation/blocs/exercise/exercise_form_cubit.dart';
import '../../presentation/blocs/exercise/exercise_library_cubit.dart';
import '../../presentation/blocs/locale/locale_cubit.dart';
import '../../presentation/blocs/notifications/notifications_cubit.dart';
import '../../presentation/blocs/profile/profile_bloc.dart';
import '../../presentation/blocs/forgot_password/forgot_password_cubit.dart';
import '../../presentation/blocs/subscription/member_fees_cubit.dart';
import '../../presentation/blocs/subscription/my_subscription_cubit.dart';
import '../../presentation/blocs/theme/theme_cubit.dart';
import '../../presentation/blocs/workout/my_workout_plan_cubit.dart';
import '../../presentation/blocs/workout/weekly_workout_cubit.dart';
import '../../presentation/blocs/workout/workout_plan_editor_cubit.dart';

final sl = GetIt.instance;

Future<void> setupDependencies() async {
  // Storage
  sl.registerLazySingleton(() => TokenStorage());
  sl.registerLazySingleton(() => NotificationPromptStorage());

  // Network — datasources translate DioException into ApiException.
  // AuthInterceptor adds the Bearer token to every non-auth request.
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ));
    dio.interceptors.add(AuthInterceptor(sl<TokenStorage>(), dio));
    return dio;
  });

  // Phone reminders for subscription expiry (local alarms, no push server)
  sl.registerLazySingleton(() => LocalReminderScheduler());
  sl.registerLazySingleton<ReminderScheduler>(
      () => sl<LocalReminderScheduler>());
  sl.registerLazySingleton(() => PushNotificationService(
        sl<Dio>(),
        sl<TokenStorage>(),
        sl<LocalReminderScheduler>(),
        sl<NotificationPromptStorage>(),
      ));

  // Datasources
  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<SubscriptionRemoteDatasource>(
    () => SubscriptionRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<NotificationRemoteDatasource>(
    () => NotificationRemoteDatasourceImpl(sl<Dio>()),
  );

  sl.registerLazySingleton<AgeRemoteDatasource>(
    () => AgeRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<BmiRemoteDatasource>(
    () => BmiRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<AdminRemoteDatasource>(
    () => AdminRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<AccountRemoteDatasource>(
    () => AccountRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<BillingRemoteDatasource>(
    () => BillingRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<WorkoutRemoteDatasource>(
    () => WorkoutRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<DietRemoteDatasource>(
    () => DietRemoteDatasourceImpl(sl<Dio>()),
  );
  sl.registerLazySingleton<ExerciseRemoteDatasource>(
    () => ExerciseRemoteDatasourceImpl(sl<Dio>()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      sl<AuthRemoteDatasource>(),
      sl<TokenStorage>(),
      sl<PushNotificationService>(),
    ),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDatasource>()),
  );
  sl.registerLazySingleton<SubscriptionRepository>(
    () => SubscriptionRepositoryImpl(sl<SubscriptionRemoteDatasource>()),
  );
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(sl<NotificationRemoteDatasource>()),
  );

  sl.registerLazySingleton<AgeRepository>(
    () => AgeRepositoryImpl(sl<AgeRemoteDatasource>()),
  );
  sl.registerLazySingleton<BmiRepository>(
    () => BmiRepositoryImpl(sl<BmiRemoteDatasource>()),
  );
  sl.registerLazySingleton<AdminRepository>(
    () => AdminRepositoryImpl(sl<AdminRemoteDatasource>()),
  );
  sl.registerLazySingleton<AccountRepository>(
    () => AccountRepositoryImpl(
        sl<AccountRemoteDatasource>(), sl<TokenStorage>()),
  );
  sl.registerLazySingleton<BillingRepository>(
    () => BillingRepositoryImpl(sl<BillingRemoteDatasource>()),
  );
  sl.registerLazySingleton<WorkoutRepository>(
    () => WorkoutRepositoryImpl(sl<WorkoutRemoteDatasource>()),
  );
  sl.registerLazySingleton<DietRepository>(
    () => DietRepositoryImpl(sl<DietRemoteDatasource>()),
  );
  sl.registerLazySingleton<ExerciseRepository>(
    () => ExerciseRepositoryImpl(sl<ExerciseRemoteDatasource>()),
  );

  // Usecases
  sl.registerLazySingleton(() => SignupUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SigninUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(
    () => SignoutUseCase(sl<AuthRepository>(), sl<ReminderScheduler>()),
  );
  sl.registerLazySingleton(() => GetSavedUsernameUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(
    () => ResetPasswordWithDateOfBirthUseCase(sl<AuthRepository>()),
  );
  sl.registerLazySingleton(() => GetProfileUseCase(sl<ProfileRepository>()));
  sl.registerLazySingleton(
    () => GetMySubscriptionUseCase(sl<SubscriptionRepository>()),
  );
  sl.registerLazySingleton(
    () => GetMemberSubscriptionsUseCase(sl<SubscriptionRepository>()),
  );
  sl.registerLazySingleton(
    () => GetRenewalsDueUseCase(sl<SubscriptionRepository>()),
  );
  sl.registerLazySingleton(
    () => ActivateSubscriptionUseCase(sl<SubscriptionRepository>()),
  );
  sl.registerLazySingleton(
    () => GetNotificationsUseCase(sl<NotificationRepository>()),
  );
  sl.registerLazySingleton(
    () => MarkNotificationsReadUseCase(sl<NotificationRepository>()),
  );

  sl.registerLazySingleton(() => GetBirthInfoUseCase(sl<AgeRepository>()));
  sl.registerLazySingleton(() => SaveBirthInfoUseCase(sl<AgeRepository>()));

  sl.registerLazySingleton(() => GetBmiUseCase(sl<BmiRepository>()));
  sl.registerLazySingleton(() => SaveBmiUseCase(sl<BmiRepository>()));
  sl.registerLazySingleton(
    () => InitiatePaymentUseCase(sl<BillingRepository>()),
  );
  sl.registerLazySingleton(
      () => GetMyWorkoutWeekUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => ToggleWorkoutExerciseUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => GetMemberWorkoutPlanUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => SaveMemberWorkoutPlanUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => DeleteMemberWorkoutPlanUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => GetMyWorkoutMonthUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => CompleteWorkoutExerciseUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => UncompleteWorkoutExerciseUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => GetMemberWorkoutProgressUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(
      () => GetMembersWorkoutProgressUseCase(sl<WorkoutRepository>()));
  sl.registerLazySingleton(() => GetMyDietPlanUseCase(sl<DietRepository>()));
  sl.registerLazySingleton(() => GetMyDietDayUseCase(sl<DietRepository>()));
  sl.registerLazySingleton(
      () => GetMemberDietPlanUseCase(sl<DietRepository>()));
  sl.registerLazySingleton(
      () => SaveMemberDietPlanUseCase(sl<DietRepository>()));
  sl.registerLazySingleton(
      () => DeleteMemberDietPlanUseCase(sl<DietRepository>()));
  sl.registerLazySingleton(() => GetExercisesUseCase(sl<ExerciseRepository>()));
  sl.registerLazySingleton(() => GetExerciseUseCase(sl<ExerciseRepository>()));
  sl.registerLazySingleton(
      () => CreateExerciseUseCase(sl<ExerciseRepository>()));
  sl.registerLazySingleton(
      () => UpdateExerciseUseCase(sl<ExerciseRepository>()));
  sl.registerLazySingleton(
      () => DeleteExerciseUseCase(sl<ExerciseRepository>()));

  // BLoCs
  sl.registerFactory(() => AuthBloc(
        sl<SignupUseCase>(),
        sl<SigninUseCase>(),
        sl<SignoutUseCase>(),
      ));
  sl.registerFactory(
    () => ForgotPasswordCubit(sl<ResetPasswordWithDateOfBirthUseCase>()),
  );
  sl.registerFactory(() => ProfileBloc(sl<GetProfileUseCase>()));
  sl.registerFactory(() => CurrentUserCubit(sl<GetSavedUsernameUseCase>()));
  sl.registerFactory(() => MySubscriptionCubit(
        sl<GetMySubscriptionUseCase>(),
        sl<ReminderScheduler>(),
      ));
  sl.registerFactory(() => MemberFeesCubit(
        sl<GetMemberSubscriptionsUseCase>(),
        sl<ActivateSubscriptionUseCase>(),
      ));
  sl.registerFactory(() => NotificationsCubit(
        sl<GetNotificationsUseCase>(),
        sl<MarkNotificationsReadUseCase>(),
      ));
  sl.registerFactory(() => AgeCubit(
        sl<GetBirthInfoUseCase>(),
        sl<SaveBirthInfoUseCase>(),
      ));
  sl.registerFactory(() => BmiCubit(
        sl<GetBmiUseCase>(),
        sl<SaveBmiUseCase>(),
      ));
  sl.registerFactory(() => AdminDashboardCubit(
        sl<AdminRepository>(),
        sl<GetRenewalsDueUseCase>(),
      ));
  sl.registerFactory(() => AdminUsersCubit(sl<AdminRepository>()));
  sl.registerFactory(
    () => AdminUsersCubit(sl<AdminRepository>(), trainerMode: true),
    instanceName: 'trainerMembers',
  );
  sl.registerFactory(() => AdminGymsCubit(sl<AdminRepository>()));
  sl.registerFactory(() => GymOptionsCubit(sl<AdminRepository>()));
  sl.registerFactory(() => AccountCubit(sl<AccountRepository>()));
  sl.registerFactory(() => BillingCubit(sl<InitiatePaymentUseCase>()));
  sl.registerFactory(() => WeeklyWorkoutCubit(
        sl<GetMyWorkoutWeekUseCase>(),
        sl<ToggleWorkoutExerciseUseCase>(),
      ));
  sl.registerFactory(() => WorkoutPlanEditorCubit(
        sl<GetMemberWorkoutPlanUseCase>(),
        sl<SaveMemberWorkoutPlanUseCase>(),
        sl<DeleteMemberWorkoutPlanUseCase>(),
      ));
  sl.registerFactory(() => MyWorkoutPlanCubit(
        sl<GetMyWorkoutMonthUseCase>(),
        sl<CompleteWorkoutExerciseUseCase>(),
        sl<UncompleteWorkoutExerciseUseCase>(),
      ));
  sl.registerFactory(() => TodayDietCubit(sl<GetMyDietDayUseCase>()));
  sl.registerFactory(() => MyDietPlanCubit(sl<GetMyDietPlanUseCase>()));
  sl.registerFactory(() => DietPlanEditorCubit(
        sl<GetMemberDietPlanUseCase>(),
        sl<SaveMemberDietPlanUseCase>(),
        sl<DeleteMemberDietPlanUseCase>(),
      ));
  sl.registerFactory(() => ExerciseLibraryCubit(
        sl<GetExercisesUseCase>(),
        sl<DeleteExerciseUseCase>(),
      ));
  sl.registerFactory(() => ExerciseFormCubit(
        sl<CreateExerciseUseCase>(),
        sl<UpdateExerciseUseCase>(),
      ));
  sl.registerFactory(() => ExerciseDetailsCubit(sl<GetExerciseUseCase>()));
  sl.registerLazySingleton(() => ThemeCubit());
  sl.registerLazySingleton(() => LocaleCubit());
}
