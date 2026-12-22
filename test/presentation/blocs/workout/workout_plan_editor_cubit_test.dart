import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/domain/usecases/delete_member_workout_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_member_workout_plan_usecase.dart';
import 'package:fitness_pro/domain/usecases/save_member_workout_plan_usecase.dart';
import 'package:fitness_pro/presentation/blocs/workout/workout_plan_editor_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  late FakeWorkoutRepository repo;
  late WorkoutPlanEditorCubit cubit;

  setUp(() {
    repo = FakeWorkoutRepository();
    cubit = WorkoutPlanEditorCubit(
      GetMemberWorkoutPlanUseCase(repo),
      SaveMemberWorkoutPlanUseCase(repo),
      DeleteMemberWorkoutPlanUseCase(repo),
    );
  });

  tearDown(() => cubit.close());

  test('starts loading', () {
    expect(cubit.state, isA<WorkoutPlanEditorLoading>());
  });

  test('load with no existing plan → a blank schedule starting today',
      () async {
    await cubit.load(memberId: 7, memberName: 'Nafis');

    final loaded = cubit.state as WorkoutPlanEditorLoaded;
    expect(loaded.plan.memberId, 7);
    expect(loaded.plan.memberName, 'Nafis');
    expect(loaded.plan.planId, isNull);
    expect(loaded.plan.days, isEmpty);
  });

  test('load with an existing plan → that plan', () async {
    repo.memberPlan = testWorkoutPlan;

    await cubit.load(memberId: 1, memberName: 'Test Member');

    final loaded = cubit.state as WorkoutPlanEditorLoaded;
    expect(loaded.plan.planId, testWorkoutPlan.planId);
    expect(loaded.plan.days.length, testWorkoutPlan.days.length);
  });

  test('load failure surfaces the user-facing message', () async {
    repo.error = const ApiException('Cannot connect to server.');

    await cubit.load(memberId: 1, memberName: 'Test Member');

    expect((cubit.state as WorkoutPlanEditorFailure).message,
        'Cannot connect to server.');
  });

  test('save → the saved plan replaces the loaded one', () async {
    await cubit.load(memberId: 1, memberName: 'Test Member');
    final plan = (cubit.state as WorkoutPlanEditorLoaded)
        .plan
        .copyWith(title: 'New Title');

    final error = await cubit.save(plan);

    expect(error, isNull);
    expect((cubit.state as WorkoutPlanEditorLoaded).plan.title, 'New Title');
  });

  test('save failure keeps the previous plan and returns the error', () async {
    await cubit.load(memberId: 1, memberName: 'Test Member');
    final before = (cubit.state as WorkoutPlanEditorLoaded).plan;
    repo.error = const ApiException(
        'The member already completed exercises on this day.');

    final error = await cubit.save(before);

    expect(error, 'The member already completed exercises on this day.');
    expect((cubit.state as WorkoutPlanEditorLoaded).plan, same(before));
  });

  test('deletePlanForMember → reloads a blank schedule', () async {
    repo.memberPlan = testWorkoutPlan;
    await cubit.load(memberId: 1, memberName: 'Test Member');
    repo.memberPlan = null;

    final error = await cubit.deletePlanForMember();

    expect(error, isNull);
    expect((cubit.state as WorkoutPlanEditorLoaded).plan.days, isEmpty);
  });
}
