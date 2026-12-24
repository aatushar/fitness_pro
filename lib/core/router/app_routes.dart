/// Single source of truth for route paths.
class AppRoutes {
  AppRoutes._();

  static const splash = '/';

  /// The gym's public website; the first page in a browser, web only.
  static const landing = '/home';
  static const signin = '/signin';
  static const signup = '/signup';

  /// New password from the phone + date of birth given at sign-up.
  static const forgotPassword = '/forgot-password';

  /// Animated greeting right after sign-in; its `extra` is the dashboard to open next.
  static const welcome = '/welcome';
  static const ownerDashboard = '/owner-dashboard';
  static const dashboard = '/dashboard'; // admin (ROLE_MANAGER)
  static const trainerDashboard = '/trainer-dashboard';
  static const memberDashboard = '/member-dashboard';

  static const dashboards = {
    ownerDashboard,
    dashboard,
    trainerDashboard,
    memberDashboard,
  };
  static const profile = '/profile';
  static const notifications = '/notifications';

  /// Admin's gym-fee collection page (ROLE_MANAGER only).
  static const memberSubscriptions = '/member-subscriptions';

  /// Member picks a plan to pay for online (bKash/Nagad/card).
  static const payBill = '/pay-bill';

  static const adminUsers = '/admin/users';

  /// [adminUsers] showing only the sign-ups waiting for approval.
  static const pendingSignups = '$adminUsers?filter=pending';
  static const adminGyms = '/admin/gyms';
  static const trainerMembers = '/trainer/members';

  /// Member's own weekly workout plan.
  static const myWorkoutPlan = '/workout-plan';

  /// Trainer builds/edits a member's workout schedule; needs `extra`:
  /// {'memberId': int, 'memberName': String}.
  static const trainerWorkoutPlanEditor = '/trainer/workout-plan';

  /// Member's own diet chart from their trainer.
  static const myDietPlan = '/diet-plan';

  /// Trainer writes a member's diet chart; needs `extra`:
  /// {'memberId': int, 'memberName': String}.
  static const trainerDietPlanEditor = '/trainer/diet-plan';

  /// The exercise library. In selection mode (`extra`: {'selectionMode': true})
  /// pops the chosen `List<ExerciseEntity>`.
  static const exercises = '/exercises';

  /// Add or edit one library exercise; `extra`: {'exercise': ExerciseEntity?}.
  static const exerciseForm = '/exercises/form';

  /// One exercise's details, video and 3D view; `extra`:
  /// {'exercise': ExerciseEntity, 'scheduled': WorkoutExerciseEntity?}.
  static const exerciseDetails = '/exercises/details';

  /// Pages only an admin (ROLE_MANAGER) may open.
  static const adminOnly = {memberSubscriptions, adminUsers, adminGyms};
}
