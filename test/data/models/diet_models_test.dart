import 'package:fitness_pro/data/models/diet_models.dart';
import 'package:fitness_pro/domain/entities/diet_plan_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('DietPlanModel.fromJson maps the whole chart to an entity', () {
    final plan = DietPlanModel.fromJson({
      'dietPlanId': 4,
      'memberId': 12,
      'memberName': 'rahim',
      'trainerId': 3,
      'trainerName': 'johir',
      'title': 'Weight loss',
      'planType': 'WEEKLY',
      'startDate': '2026-12-01',
      'endDate': null,
      'dailyCalories': 1800,
      'waterLiters': 3.5,
      'notes': 'No sugar',
      'today': '2026-12-23',
      'todayDayNumber': 3,
      'updatedAt': '2026-12-20T09:30:00',
      'meals': [
        {
          'mealId': 1,
          'dayNumber': 3,
          'mealType': 'LUNCH',
          'mealTime': '13:30',
          'items': 'Rice, fish curry',
          'calories': 600,
          'notes': null,
        },
        {
          'mealId': 2,
          'dayNumber': 3,
          'mealType': 'DINNER',
          'items': 'Salad',
        },
      ],
    }).toEntity();

    expect(plan.id, 4);
    expect(plan.planType, DietPlanType.weekly);
    expect(plan.startDate, DateTime(2026, 12, 1));
    expect(plan.endDate, isNull);
    expect(plan.waterLiters, 3.5);
    expect(plan.todayNumber, 3);
    expect(plan.mealsOn(3).map((m) => m.mealType),
        [DietMealType.lunch, DietMealType.dinner]);
    expect(plan.caloriesOn(3), 600);
    expect(plan.mealsOn(1), isEmpty);
  });

  test('DietDayModel.fromJson: no plan', () {
    final day = DietDayModel.fromJson(
            {'date': '2026-12-23', 'hasPlan': false, 'totalCalories': 0, 'meals': []})
        .toEntity();
    expect(day.hasPlan, isFalse);
    expect(day.meals, isEmpty);
    expect(day.planType, isNull);
  });

  test('server text is normalized: decomposed য় and a zero-width space', () {
    final decomposed = String.fromCharCodes([0x09AF, 0x09BC]); // য + ়
    final meal = DietMealModel.fromJson({
      'dayNumber': 0,
      'mealType': 'BREAKFAST',
      'items': 'দই$decomposed\u200B',
    }).toEntity();
    expect(meal.items, 'দইয়');
  });

  test('saveDietPlanBody sends codes, ISO dates and trims blanks to null', () {
    final body = saveDietPlanBody(DietPlanEntity(
      memberId: 12,
      memberName: 'rahim',
      title: '  Gain  ',
      planType: DietPlanType.monthly,
      startDate: DateTime(2026, 1, 5),
      endDate: DateTime(2026, 2, 4),
      notes: '   ',
      meals: const [
        DietMealEntity(
            dayNumber: 31,
            mealType: DietMealType.beforeBed,
            mealTime: '',
            items: ' Milk ',
            calories: 150),
      ],
    ));
    expect(body['title'], 'Gain');
    expect(body['planType'], 'MONTHLY');
    expect(body['startDate'], '2026-01-05');
    expect(body['endDate'], '2026-02-04');
    expect(body['notes'], isNull);
    expect(body['meals'], [
      {
        'dayNumber': 31,
        'mealType': 'BEFORE_BED',
        'mealTime': null,
        'items': 'Milk',
        'calories': 150,
        'notes': null,
      }
    ]);
  });
}
