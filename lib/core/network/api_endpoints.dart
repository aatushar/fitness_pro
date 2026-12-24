import 'package:flutter/foundation.dart';

class ApiEndpoints {
  ApiEndpoints._();

  /// Local backend address, picked for whichever platform this build runs
  /// on, so `flutter run -d chrome` and an Android emulator both reach it
  /// with no extra setup. Override anytime (e.g. for a real phone on the
  /// same Wi-Fi, or the live server) with:
  ///   flutter run --dart-define=API_BASE_URL=http://192.168.x.x:8080
  static const _override = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_override.isNotEmpty) return _override;
    if (kIsWeb) return 'http://localhost:8080';
    // Android emulator maps 10.0.2.2 to the host machine; a real device
    // needs --dart-define=API_BASE_URL with the host's LAN IP instead.
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8080';
    }
    // iOS simulator and desktop share the host's own network.
    return 'http://localhost:8080';
  }

  static String get signup => '$baseUrl/api/auth/signup';
  static String get signin => '$baseUrl/api/auth/signin';
  static String get forgotPassword => '$baseUrl/api/auth/forgot-password';
  static String get signout => '$baseUrl/api/auth/signout';
  static String get refreshToken => '$baseUrl/api/auth/refresh-token';
  static String get profile => '$baseUrl/api/profile';
  static String get changePassword => '$baseUrl/api/profile/change-password';
  static String get addresses => '$baseUrl/api/addresses';

  // Gyms, user management, dashboards
  static String get publicGyms => '$baseUrl/api/public/gyms/dropdown';
  static String get adminGyms => '$baseUrl/api/admin/gyms';
  static String get adminUsers => '$baseUrl/api/admin/users';
  static String get adminDashboard => '$baseUrl/api/admin/dashboard';
  static String get trainerMembers => '$baseUrl/api/trainer/members';

  // Gym subscription fees
  static String get mySubscription => '$baseUrl/api/member/subscription';
  static String get adminSubscriptions => '$baseUrl/api/admin/subscriptions';
  static String get adminSubscriptionMembers =>
      '$baseUrl/api/admin/subscriptions/members';
  static String get adminSubscriptionSummary =>
      '$baseUrl/api/admin/subscriptions/summary';
  static String get notifications => '$baseUrl/api/notifications';

  // Age calculator: the user's saved birth date/time (any role)
  static String get ageCalculator => '$baseUrl/api/age-calculator';

  // BMI readings and history (any role)
  static String get bmi => '$baseUrl/api/bmi';

  // Pay Bill: member-initiated online payment (bKash/Nagad/card via ShurjoPay)
  static String get payBill => '$baseUrl/api/member/billing/pay';

  // Workout plans: trainer builds a member's dated schedule; the member views
  // it and ticks off exercises day by day.
  static String get myWorkoutWeek => '$baseUrl/api/member/workout-plan/week';
  static String get myWorkoutDay => '$baseUrl/api/member/workout-plan/day';
  static String get myWorkoutMonth => '$baseUrl/api/member/workout-plan/month';
  static String get myWorkoutProgress =>
      '$baseUrl/api/member/workout-plan/progress';
  static String toggleWorkoutExercise(int exerciseId) =>
      '$baseUrl/api/member/workout-plan/exercises/$exerciseId/toggle';
  static String workoutExerciseCompletion(int exerciseId) =>
      '$baseUrl/api/member/workout-plan/exercises/$exerciseId/completion';
  static String trainerWorkoutPlan(int memberId) =>
      '$baseUrl/api/trainer/workout-plans/$memberId';
  static String trainerMemberWorkoutProgress(int memberId) =>
      '$baseUrl/api/trainer/workout-plans/$memberId/progress';
  static String get trainerWorkoutProgress =>
      '$baseUrl/api/trainer/workout-progress';

  // Diet plans: trainer writes a member's diet chart (daily, weekly or
  // monthly menu); the member reads it and sees today's meals.
  static String get myDietPlan => '$baseUrl/api/member/diet-plan';
  static String get myDietDay => '$baseUrl/api/member/diet-plan/day';
  static String trainerDietPlan(int memberId) =>
      '$baseUrl/api/trainer/diet-plans/$memberId';

  // Exercise library: shared built-ins plus each gym's own exercises.
  static String get exercises => '$baseUrl/api/exercises';
  static String exercise(int id) => '$baseUrl/api/exercises/$id';
  static String get trainerExercises => '$baseUrl/api/trainer/exercises';
  static String trainerExercise(int id) => '$baseUrl/api/trainer/exercises/$id';
}
