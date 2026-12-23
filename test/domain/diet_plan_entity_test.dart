import 'package:fitness_pro/domain/entities/diet_plan_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final wed = DateTime(2026, 12, 23); // a Wednesday

  test('each plan type picks the day number for a date', () {
    expect(DietPlanType.daily.dayNumberFor(wed), 0);
    expect(DietPlanType.weekly.dayNumberFor(wed), 3);
    expect(DietPlanType.monthly.dayNumberFor(wed), 23);
  });

  test('day numbers of each cycle', () {
    expect(DietPlanType.daily.dayNumbers, [0]);
    expect(DietPlanType.weekly.dayNumbers, [1, 2, 3, 4, 5, 6, 7]);
    expect(DietPlanType.monthly.dayNumbers.first, 1);
    expect(DietPlanType.monthly.dayNumbers.last, 31);
  });

  test('unknown codes fall back safely', () {
    expect(DietPlanType.fromCode('YEARLY'), DietPlanType.daily);
    expect(DietMealType.fromCode(null), DietMealType.breakfast);
  });

  test('copyWith moves a meal to another day as a new meal', () {
    const meal = DietMealEntity(
        id: 9, dayNumber: 1, mealType: DietMealType.lunch, items: 'Rice');
    final moved = meal.copyWith(dayNumber: 5);
    expect(moved.dayNumber, 5);
    expect(moved.id, isNull);
    expect(moved.items, 'Rice');
  });
}
