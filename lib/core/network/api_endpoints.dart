class ApiEndpoints {
  ApiEndpoints._();

  /// Uses the live AWS backend by default for run and release builds.
  /// Override for local development when needed:
  ///   flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080
  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://headphone.pro.bd',
  );

  static const signup  = '$baseUrl/api/auth/signup';
  static const signin  = '$baseUrl/api/auth/signin';
  static const signout = '$baseUrl/api/auth/signout';
  static const refreshToken = '$baseUrl/api/auth/refresh-token';
  static const profile = '$baseUrl/api/profile';
  static const changePassword = '$baseUrl/api/profile/change-password';
  static const addresses = '$baseUrl/api/addresses';

  // Gyms, user management, dashboards
  static const publicGyms     = '$baseUrl/api/public/gyms/dropdown';
  static const adminGyms      = '$baseUrl/api/admin/gyms';
  static const adminUsers     = '$baseUrl/api/admin/users';
  static const adminDashboard = '$baseUrl/api/admin/dashboard';
  static const trainerMembers = '$baseUrl/api/trainer/members';

  // Gym subscription fees
  static const mySubscription            = '$baseUrl/api/member/subscription';
  static const adminSubscriptions        = '$baseUrl/api/admin/subscriptions';
  static const adminSubscriptionMembers  = '$baseUrl/api/admin/subscriptions/members';
  static const adminSubscriptionSummary  = '$baseUrl/api/admin/subscriptions/summary';
  static const notifications             = '$baseUrl/api/notifications';

  // Age calculator: the user's saved birth date/time (any role)
  static const ageCalculator = '$baseUrl/api/age-calculator';

  // BMI readings and history (any role)
  static const bmi = '$baseUrl/api/bmi';

  // Pay Bill: member-initiated online payment (bKash/Nagad/card via ShurjoPay)
  static const payBill = '$baseUrl/api/member/billing/pay';

  // Workout plans: trainer builds a member's weekly plan; the member views it
  // and ticks off exercises day by day.
  static const myWorkoutWeek = '$baseUrl/api/member/workout-plan/week';
  static String toggleWorkoutExercise(int exerciseId) =>
      '$baseUrl/api/member/workout-plan/exercises/$exerciseId/toggle';
  static String trainerWorkoutPlan(int memberId) =>
      '$baseUrl/api/trainer/workout-plans/$memberId';
}
