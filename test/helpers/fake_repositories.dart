import 'package:fitness_pro/domain/entities/address_entity.dart';
import 'package:fitness_pro/domain/entities/admin_dashboard_entity.dart';
import 'package:fitness_pro/domain/entities/checkout_session_entity.dart';
import 'package:fitness_pro/domain/entities/gym_entity.dart';
import 'package:fitness_pro/domain/entities/managed_user_entity.dart';
import 'package:fitness_pro/domain/entities/birth_info_entity.dart';
import 'package:fitness_pro/domain/entities/bmi_category.dart';
import 'package:fitness_pro/domain/entities/bmi_record_entity.dart';
import 'package:fitness_pro/domain/repositories/billing_repository.dart';
import 'package:fitness_pro/domain/repositories/bmi_repository.dart';
import 'package:fitness_pro/domain/repositories/account_repository.dart';
import 'package:fitness_pro/domain/repositories/age_repository.dart';
import 'package:fitness_pro/domain/repositories/admin_repository.dart';
import 'package:fitness_pro/domain/entities/app_notification_entity.dart';
import 'package:fitness_pro/domain/entities/member_subscription_entity.dart';
import 'package:fitness_pro/domain/entities/subscription_entity.dart';
import 'package:fitness_pro/domain/entities/subscription_summary_entity.dart';
import 'package:fitness_pro/domain/repositories/notification_repository.dart';
import 'package:fitness_pro/domain/repositories/subscription_repository.dart';
import 'package:fitness_pro/domain/services/reminder_scheduler.dart';
import 'package:fitness_pro/domain/entities/profile_entity.dart';
import 'package:fitness_pro/domain/entities/user_entity.dart';
import 'package:fitness_pro/domain/repositories/auth_repository.dart';
import 'package:fitness_pro/domain/repositories/profile_repository.dart';
import 'package:fitness_pro/domain/entities/day_workout_entity.dart';
import 'package:fitness_pro/domain/entities/week_workout_entity.dart';
import 'package:fitness_pro/domain/entities/workout_day_entity.dart';
import 'package:fitness_pro/domain/entities/workout_exercise_entity.dart';
import 'package:fitness_pro/domain/entities/workout_plan_entity.dart';
import 'package:fitness_pro/domain/repositories/workout_repository.dart';

const testUser = UserEntity(
  id: 1,
  token: 'jwt-123',
  username: 'alim',
  roles: ['ROLE_MANAGER'],
);

const testProfile = ProfileEntity(
  id: 7,
  username: 'alim',
  email: 'alim@gmail.com',
  roles: ['ROLE_MEMBER'],
);

/// Hand-written fake: records calls, and throws [error] when it is set.
class FakeAuthRepository implements AuthRepository {
  Object? error;
  String? savedUsername = 'alim';
  final calls = <String>[];
  Map<String, Object> lastArgs = {};

  @override
  Future<void> signup({
    required String username,
    required String email,
    required String password,
    required List<String> role,
    int? gymsId,
  }) async {
    calls.add('signup');
    lastArgs = {
      'username': username,
      'email': email,
      'password': password,
      'role': role,
    };
    if (error != null) throw error!;
  }

  @override
  Future<UserEntity> signin({
    required String username,
    required String password,
  }) async {
    calls.add('signin');
    lastArgs = {'username': username, 'password': password};
    if (error != null) throw error!;
    return testUser;
  }

  @override
  Future<void> signout() async {
    calls.add('signout');
    if (error != null) throw error!;
  }

  @override
  Future<String?> getSavedUsername() async {
    calls.add('getSavedUsername');
    if (error != null) throw error!;
    return savedUsername;
  }
}

class FakeProfileRepository implements ProfileRepository {
  Object? error;
  int calls = 0;

  @override
  Future<ProfileEntity> getProfile() async {
    calls++;
    if (error != null) throw error!;
    return testProfile;
  }
}

// ── Gym subscription fees ──────────────────────────────────────

const activeSubscription = SubscriptionEntity(
  status: SubscriptionStatus.active,
  startDate: null,
  endDate: null,
  daysLeft: 20,
  totalDays: 30,
  planMonths: 1,
  lastAmount: 1500,
);

final testMember = MemberSubscriptionEntity(
  userId: 12,
  username: 'rakib',
  email: 'rakib@gmail.com',
  phone: '01700000002',
  status: SubscriptionStatus.expired,
  endDate: DateTime(2026, 11, 10),
  daysLeft: 0,
  lastAmount: 500,
);

const testSummary = SubscriptionSummaryEntity(
  totalMembers: 3,
  active: 1,
  expiringSoon: 1,
  expired: 1,
  notSubscribed: 0,
  collectedThisMonth: 3500,
);

class FakeSubscriptionRepository implements SubscriptionRepository {
  Object? error;
  SubscriptionEntity mine = activeSubscription;
  List<MemberSubscriptionEntity> members = [];
  int membersCalls = 0;
  Map<String, Object?> lastActivation = {};

  @override
  Future<SubscriptionEntity> getMySubscription() async {
    if (error != null) throw error!;
    return mine;
  }

  @override
  Future<List<MemberSubscriptionEntity>> getMembers() async {
    membersCalls++;
    if (error != null) throw error!;
    return members;
  }

  @override
  Future<SubscriptionSummaryEntity> getSummary() async {
    if (error != null) throw error!;
    return testSummary;
  }

  @override
  Future<SubscriptionEntity> activate({
    required int userId,
    int? months,
    int? testMinutes,
    required double amount,
    required String paymentMethod,
    String? note,
  }) async {
    if (error != null) throw error!;
    lastActivation = {
      'userId': userId,
      'months': months,
      'testMinutes': testMinutes,
      'amount': amount,
      'paymentMethod': paymentMethod,
      'note': note,
    };
    return activeSubscription;
  }
}

class FakeBillingRepository implements BillingRepository {
  Object? error;
  int? lastMonths;
  CheckoutSessionEntity session = const CheckoutSessionEntity(
    checkoutUrl: 'https://sandbox.shurjopayment.com/pay/abc123',
    orderId: 'sp-order-1',
    amount: 1000,
  );

  @override
  Future<CheckoutSessionEntity> initiatePayment(int months) async {
    lastMonths = months;
    if (error != null) throw error!;
    return session;
  }
}

class FakeNotificationRepository implements NotificationRepository {
  Object? error;
  List<AppNotificationEntity> items = [];
  final calls = <String>[];

  @override
  Future<List<AppNotificationEntity>> getNotifications() async {
    if (error != null) throw error!;
    return items;
  }

  @override
  Future<void> markRead(int id) async => calls.add('markRead:$id');

  @override
  Future<void> markAllRead() async => calls.add('markAllRead');
}

/// Keeps the birth info in memory; throws [error] when it is set.
class FakeAgeRepository implements AgeRepository {
  Object? error;
  BirthInfoEntity info = const BirthInfoEntity();
  final saved = <DateTime>[];

  @override
  Future<BirthInfoEntity> getBirthInfo() async {
    if (error != null) throw error!;
    return info;
  }

  @override
  Future<BirthInfoEntity> saveBirthInfo(DateTime birthDateTime) async {
    if (error != null) throw error!;
    saved.add(birthDateTime);
    return info = BirthInfoEntity(
      birthDateTime: birthDateTime,
      updatedAt: DateTime(2026, 11, 16),
    );
  }
}

/// Keeps BMI readings in memory; throws [error] when it is set.
class FakeBmiRepository implements BmiRepository {
  Object? error;
  final records = <BmiRecordEntity>[];

  BmiOverviewEntity get _overview => BmiOverviewEntity(
        latest: records.isEmpty ? null : records.last,
        history: List.of(records),
      );

  @override
  Future<BmiOverviewEntity> getOverview() async {
    if (error != null) throw error!;
    return _overview;
  }

  @override
  Future<BmiOverviewEntity> save({
    required double heightCm,
    required double weightKg,
    required String gender,
  }) async {
    if (error != null) throw error!;
    records.add(BmiRecordEntity(
      id: records.length + 1,
      heightCm: heightCm,
      weightKg: weightKg,
      bmi: BmiCategory.bmiOf(heightCm: heightCm, weightKg: weightKg),
      gender: gender,
      createdAt: DateTime(2026, 11, 16 + records.length),
    ));
    return _overview;
  }
}

class FakeReminderScheduler implements ReminderScheduler {
  Object? error;
  final scheduled = <SubscriptionEntity>[];
  int cancelAllCalls = 0;

  @override
  Future<void> scheduleFor(SubscriptionEntity subscription) async {
    if (error != null) throw error!;
    scheduled.add(subscription);
  }

  @override
  Future<void> cancelAll() async {
    cancelAllCalls++;
    if (error != null) throw error!;
  }
}

// ── Admin / account ────────────────────────────────────────────

class FakeAdminRepository implements AdminRepository {
  Object? error;
  List<ManagedUserEntity> users = const [
    ManagedUserEntity(
        userId: 1,
        username: 'rakib',
        email: 'rakib@x.com',
        status: 'ACTIVE',
        roles: ['ROLE_USER']),
    ManagedUserEntity(
        userId: 2,
        username: 'sadia',
        email: 'sadia@x.com',
        status: 'INACTIVE',
        roles: ['ROLE_TRAINER']),
  ];
  List<GymEntity> gyms = const [
    GymEntity(gymsId: 1, gymName: 'Fitness Plus Dhaka', city: 'Dhaka'),
  ];
  final calls = <String>[];

  Future<T> _ok<T>(String call, T value) async {
    calls.add(call);
    if (error != null) throw error!;
    return value;
  }

  @override
  Future<AdminDashboardEntity> getDashboard() => _ok(
      'dashboard',
      const AdminDashboardEntity(
        totalMembers: 5,
        totalTrainers: 2,
        totalManagers: 1,
        totalGyms: 1,
        subscriptions: SubscriptionSummaryEntity(
            totalMembers: 5,
            active: 3,
            expiringSoon: 1,
            expired: 1,
            notSubscribed: 0,
            collectedThisMonth: 3000),
      ));

  @override
  Future<List<ManagedUserEntity>> getUsers() => _ok('users', users);

  @override
  Future<List<ManagedUserEntity>> getTrainerMembers() => _ok('members', users);

  @override
  Future<void> setUserStatus(int userId, String status) =>
      _ok('status:$userId:$status', null);

  @override
  Future<void> setUserRoles(int userId, List<String> roles) =>
      _ok('roles:$userId:${roles.join(",")}', null);

  @override
  Future<void> deleteUser(int userId) => _ok('delete:$userId', null);

  @override
  Future<List<GymEntity>> getGyms() => _ok('gyms', gyms);

  @override
  Future<List<GymEntity>> getGymOptions() => _ok('gymOptions', gyms);

  @override
  Future<void> saveGym({
    int? gymsId,
    required String name,
    required String email,
    required String city,
    required String phone,
  }) =>
      _ok('saveGym:$gymsId:$name', null);

  @override
  Future<void> setGymStatus(int gymsId, String status) =>
      _ok('gymStatus:$gymsId:$status', null);

  @override
  Future<void> deleteGym(int gymsId) => _ok('deleteGym:$gymsId', null);
}

class FakeAccountRepository implements AccountRepository {
  Object? error;
  List<AddressEntity> addresses = const [
    AddressEntity(
        addressId: 1,
        street: 'Road 5',
        buildingName: 'House 12',
        city: 'Dhaka',
        state: 'Dhaka',
        country: 'Bangladesh',
        pincode: '12050'),
  ];
  final calls = <String>[];

  Future<T> _ok<T>(String call, T value) async {
    calls.add(call);
    if (error != null) throw error!;
    return value;
  }

  @override
  Future<void> updateProfile({required String email, String? phone}) =>
      _ok('updateProfile:$email', null);

  @override
  Future<void> changePassword(
          {required String currentPassword, required String newPassword}) =>
      _ok('changePassword', null);

  @override
  Future<List<AddressEntity>> getAddresses() => _ok('addresses', addresses);

  @override
  Future<void> saveAddress({
    int? addressId,
    required String street,
    required String buildingName,
    required String city,
    required String state,
    required String country,
    required String pincode,
  }) =>
      _ok('saveAddress:$addressId', null);

  @override
  Future<void> deleteAddress(int addressId) =>
      _ok('deleteAddress:$addressId', null);
}

final testWorkoutWeek = WeekWorkoutEntity(
  hasPlan: true,
  planTitle: 'Strength Builder',
  weekStart: DateTime(2026, 12, 14),
  weekEnd: DateTime(2026, 12, 20),
  days: [
    for (var i = 0; i < 7; i++)
      DayWorkoutEntity(
        date: DateTime(2026, 12, 14 + i),
        dayOfWeek: const [
          'MONDAY',
          'TUESDAY',
          'WEDNESDAY',
          'THURSDAY',
          'FRIDAY',
          'SATURDAY',
          'SUNDAY',
        ][i],
        hasPlan: true,
        restDay: i == 6,
        dayTitle: i == 6 ? null : 'Day ${i + 1}',
        exercises: i == 6
            ? const []
            : const [
                WorkoutExerciseEntity(
                    exerciseId: 1,
                    name: 'Bench Press',
                    muscleGroup: 'Chest',
                    sets: 4,
                    reps: '12',
                    completed: true),
                WorkoutExerciseEntity(
                    exerciseId: 2,
                    name: 'Treadmill',
                    muscleGroup: 'Cardio',
                    sets: 1,
                    reps: '30 mins',
                    completed: false),
              ],
        completedCount: i == 6 ? 0 : 1,
        totalCount: i == 6 ? 0 : 2,
      ),
  ],
);

final testWorkoutPlan = WorkoutPlanEntity(
  planId: 1,
  memberId: 1,
  memberName: 'Test Member',
  title: 'Strength Builder',
  days: [
    for (final d in kDaysOfWeek)
      WorkoutDayEntity(
        dayOfWeek: d,
        restDay: d == 'SUNDAY',
        dayTitle: d == 'SUNDAY' ? null : 'Workout',
        exercises: d == 'SUNDAY'
            ? const []
            : const [
                WorkoutExerciseEntity(
                    exerciseId: 1,
                    name: 'Bench Press',
                    muscleGroup: 'Chest',
                    sets: 4,
                    reps: '12'),
              ],
      ),
  ],
);

class FakeWorkoutRepository implements WorkoutRepository {
  Object? error;
  WeekWorkoutEntity week = testWorkoutWeek;
  WorkoutPlanEntity? memberPlan;

  @override
  Future<WeekWorkoutEntity> getMyWeek({DateTime? date}) async {
    if (error != null) throw error!;
    return week;
  }

  @override
  Future<DayWorkoutEntity> toggleExercise({
    required int exerciseId,
    required DateTime date,
  }) async {
    if (error != null) throw error!;
    return week.days.firstWhere((d) =>
        d.date.year == date.year &&
        d.date.month == date.month &&
        d.date.day == date.day);
  }

  @override
  Future<WorkoutPlanEntity?> getMemberPlan(int memberId) async => memberPlan;

  @override
  Future<WorkoutPlanEntity> saveMemberPlan(WorkoutPlanEntity plan) async =>
      plan;

  @override
  Future<void> deleteMemberPlan(int memberId) async {}
}
