import '../../core/l10n/app_strings.dart';

/// How a diet chart's menu repeats.
enum DietPlanType {
  /// One menu, the same every day (meals use day number 0).
  daily('DAILY'),

  /// A menu per weekday (1 = Monday … 7 = Sunday).
  weekly('WEEKLY'),

  /// A menu per date of the month (1 … 31).
  monthly('MONTHLY');

  final String code;
  const DietPlanType(this.code);

  static DietPlanType fromCode(String? code) =>
      values.firstWhere((t) => t.code == code, orElse: () => daily);

  /// The day numbers this type uses, in order.
  List<int> get dayNumbers => switch (this) {
        daily => const [0],
        weekly => const [1, 2, 3, 4, 5, 6, 7],
        monthly => [for (var d = 1; d <= 31; d++) d],
      };

  /// Which day number applies on [date].
  int dayNumberFor(DateTime date) => switch (this) {
        daily => 0,
        weekly => date.weekday, // DateTime.monday == 1 … sunday == 7
        monthly => date.day,
      };
}

/// The meals of a day, in the order they're eaten.
enum DietMealType {
  breakfast('BREAKFAST', 'Breakfast', 'সকালের নাস্তা'),
  morningSnack('MORNING_SNACK', 'Morning snack', 'সকালের হালকা খাবার'),
  lunch('LUNCH', 'Lunch', 'দুপুরের খাবার'),
  eveningSnack('EVENING_SNACK', 'Evening snack', 'বিকেলের নাস্তা'),
  dinner('DINNER', 'Dinner', 'রাতের খাবার'),
  beforeBed('BEFORE_BED', 'Before bed', 'ঘুমানোর আগে');

  final String code;
  final String _en;
  final String _bn;
  const DietMealType(this.code, this._en, this._bn);

  /// Shown to the user, in the app's current language.
  String get label => AppStrings.tNow(_en, _bn);

  static DietMealType fromCode(String? code) =>
      values.firstWhere((t) => t.code == code, orElse: () => breakfast);
}

class DietMealEntity {
  final int? id;
  final int dayNumber;
  final DietMealType mealType;

  /// Free text such as "08:00" or "After workout".
  final String? mealTime;

  /// What to eat, e.g. "2 boiled eggs, 1 brown bread".
  final String items;
  final int? calories;
  final String? notes;

  const DietMealEntity({
    this.id,
    required this.dayNumber,
    required this.mealType,
    this.mealTime,
    required this.items,
    this.calories,
    this.notes,
  });

  DietMealEntity copyWith({int? dayNumber}) => DietMealEntity(
        id: null,
        dayNumber: dayNumber ?? this.dayNumber,
        mealType: mealType,
        mealTime: mealTime,
        items: items,
        calories: calories,
        notes: notes,
      );
}

/// A member's whole diet chart, written by their trainer.
class DietPlanEntity {
  final int? id;
  final int memberId;
  final String memberName;
  final String? trainerName;
  final String title;
  final DietPlanType planType;
  final DateTime startDate;

  /// Null = runs until the trainer changes or removes it.
  final DateTime? endDate;
  final int? dailyCalories;
  final double? waterLiters;
  final String? notes;

  /// The day number whose meals apply today (from the server's calendar).
  final int? todayDayNumber;
  final DateTime? updatedAt;
  final List<DietMealEntity> meals;

  const DietPlanEntity({
    this.id,
    required this.memberId,
    required this.memberName,
    this.trainerName,
    required this.title,
    required this.planType,
    required this.startDate,
    this.endDate,
    this.dailyCalories,
    this.waterLiters,
    this.notes,
    this.todayDayNumber,
    this.updatedAt,
    this.meals = const [],
  });

  bool get isNew => id == null;

  List<DietMealEntity> mealsOn(int dayNumber) =>
      [for (final m in meals) if (m.dayNumber == dayNumber) m];

  int caloriesOn(int dayNumber) =>
      mealsOn(dayNumber).fold(0, (sum, m) => sum + (m.calories ?? 0));

  /// Today's day number: from the server if known, else from the device clock.
  int get todayNumber => todayDayNumber ?? planType.dayNumberFor(DateTime.now());
}

/// What a member eats on one date (the dashboard card).
class DietDayEntity {
  final DateTime date;

  /// False when there's no diet plan, or it hasn't started / has ended.
  final bool hasPlan;
  final String? planTitle;
  final DietPlanType? planType;
  final String? trainerName;
  final int? dailyCalories;
  final double? waterLiters;
  final String? notes;
  final int totalCalories;
  final List<DietMealEntity> meals;

  const DietDayEntity({
    required this.date,
    required this.hasPlan,
    this.planTitle,
    this.planType,
    this.trainerName,
    this.dailyCalories,
    this.waterLiters,
    this.notes,
    this.totalCalories = 0,
    this.meals = const [],
  });
}
