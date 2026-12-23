import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/domain/entities/diet_plan_entity.dart';
import 'package:fitness_pro/domain/usecases/delete_member_diet_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_member_diet_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_diet_day_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_diet_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_member_diet_plan_usecase.dart';
import 'package:fitness_pro/presentation/blocs/diet/diet_plan_editor_cubit.dart';
import 'package:fitness_pro/presentation/blocs/diet/my_diet_plan_cubit.dart';
import 'package:fitness_pro/presentation/blocs/diet/today_diet_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  late FakeDietRepository repo;
  setUp(() => repo = FakeDietRepository());

  DietPlanEntity weekly() => DietPlanEntity(
        id: 4,
        memberId: 12,
        memberName: 'rahim',
        title: 'Lean',
        planType: DietPlanType.weekly,
        startDate: DateTime(2026, 12, 1),
        meals: const [
          DietMealEntity(
              dayNumber: 1, mealType: DietMealType.lunch, items: 'Rice'),
        ],
      );

  group('TodayDietCubit', () {
    test('load → today\'s meals', () async {
      repo.day = DietDayEntity(
        date: DateTime(2026, 12, 23),
        hasPlan: true,
        planTitle: 'Lean',
        totalCalories: 600,
        meals: const [
          DietMealEntity(
              dayNumber: 3, mealType: DietMealType.lunch, items: 'Rice'),
        ],
      );
      final cubit = TodayDietCubit(GetMyDietDayUseCase(repo));
      await cubit.load();
      final s = cubit.state as TodayDietLoaded;
      expect(s.day.hasPlan, isTrue);
      expect(s.day.meals.single.items, 'Rice');
      await cubit.close();
    });

    test('error → failure with the message', () async {
      repo.error = const ApiException('No internet');
      final cubit = TodayDietCubit(GetMyDietDayUseCase(repo));
      await cubit.load();
      expect((cubit.state as TodayDietFailure).message, 'No internet');
      await cubit.close();
    });
  });

  group('MyDietPlanCubit', () {
    test('no chart → loaded with null', () async {
      final cubit = MyDietPlanCubit(GetMyDietPlanUseCase(repo));
      await cubit.load();
      expect((cubit.state as MyDietPlanLoaded).plan, isNull);
      await cubit.close();
    });

    test('chart → loaded with it', () async {
      repo.plan = weekly();
      final cubit = MyDietPlanCubit(GetMyDietPlanUseCase(repo));
      await cubit.load();
      expect((cubit.state as MyDietPlanLoaded).plan!.title, 'Lean');
      await cubit.close();
    });
  });

  group('DietPlanEditorCubit', () {
    DietPlanEditorCubit editor() => DietPlanEditorCubit(
          GetMemberDietPlanUseCase(repo),
          SaveMemberDietPlanUseCase(repo),
          DeleteMemberDietPlanUseCase(repo),
        );

    test('no chart yet → a blank daily plan for the member', () async {
      final cubit = editor();
      await cubit.load(memberId: 12, memberName: 'rahim');
      final plan = (cubit.state as DietPlanEditorLoaded).plan;
      expect(plan.isNew, isTrue);
      expect(plan.memberName, 'rahim');
      expect(plan.planType, DietPlanType.daily);
      expect(plan.meals, isEmpty);
      await cubit.close();
    });

    test('save → loaded with the saved plan, returns null', () async {
      final cubit = editor();
      await cubit.load(memberId: 12, memberName: 'rahim');
      final error = await cubit.save(weekly());
      expect(error, isNull);
      final s = cubit.state as DietPlanEditorLoaded;
      expect(s.saving, isFalse);
      expect(s.plan.id, 1);
      expect(s.plan.planType, DietPlanType.weekly);
      await cubit.close();
    });

    test('save error → message returned, previous plan kept', () async {
      final cubit = editor();
      await cubit.load(memberId: 12, memberName: 'rahim');
      repo.error = const ApiException('A day can have at most 10 meals.');
      final error = await cubit.save(weekly());
      expect(error, 'A day can have at most 10 meals.');
      final s = cubit.state as DietPlanEditorLoaded;
      expect(s.saving, isFalse);
      expect(s.plan.isNew, isTrue);
      await cubit.close();
    });

    test('delete → back to a blank plan', () async {
      repo.plan = weekly();
      final cubit = editor();
      await cubit.load(memberId: 12, memberName: 'rahim');
      expect((cubit.state as DietPlanEditorLoaded).plan.isNew, isFalse);
      expect(await cubit.delete(), isNull);
      expect((cubit.state as DietPlanEditorLoaded).plan.isNew, isTrue);
      expect(repo.calls, contains('delete:12'));
      await cubit.close();
    });
  });
}
