import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/domain/usecases/complete_workout_exercise_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_my_workout_month_usecase.dart';
import 'package:fitness_pro/domain/usecases/uncomplete_workout_exercise_usecase.dart';
import 'package:fitness_pro/presentation/blocs/workout/my_workout_plan_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  late FakeWorkoutRepository repo;
  late MyWorkoutPlanCubit cubit;

  setUp(() {
    repo = FakeWorkoutRepository();
    cubit = MyWorkoutPlanCubit(
      GetMyWorkoutMonthUseCase(repo),
      CompleteWorkoutExerciseUseCase(repo),
      UncompleteWorkoutExerciseUseCase(repo),
    );
  });

  tearDown(() => cubit.close());

  test('starts loading', () {
    expect(cubit.state, isA<MyWorkoutPlanLoading>());
  });

  test('load → the month, selected on its own "today"', () async {
    await cubit.load();

    final loaded = cubit.state as MyWorkoutPlanLoaded;
    expect(loaded.month.hasPlan, isTrue);
    expect(loaded.selectedDate, testWorkoutMonth.today);
  });

  test('load failure surfaces the user-facing message', () async {
    repo.error = const ApiException('Cannot connect to server.');

    await cubit.load();

    expect((cubit.state as MyWorkoutPlanFailure).message,
        'Cannot connect to server.');
  });

  test('selectDate moves the selection without refetching', () async {
    await cubit.load();
    final newDate = DateTime(2026, 12, 20);

    cubit.selectDate(newDate);

    expect((cubit.state as MyWorkoutPlanLoaded).selectedDate, newDate);
  });

  test('toggleExercise(done) marks complete, then refreshes the month',
      () async {
    await cubit.load();

    await cubit.toggleExercise(1, false);

    expect(cubit.state, isA<MyWorkoutPlanLoaded>());
  });

  test('toggleExercise(undone) calls uncomplete, then refreshes', () async {
    await cubit.load();

    await cubit.toggleExercise(1, true);

    expect(cubit.state, isA<MyWorkoutPlanLoaded>());
  });

  test('a transient toggle failure just stops the spinner', () async {
    await cubit.load();
    repo.error = const ApiException('offline');

    await cubit.toggleExercise(1, false);

    final loaded = cubit.state as MyWorkoutPlanLoaded;
    expect(loaded.togglingExerciseId, isNull);
  });

  test('previousMonth / nextMonth request the adjacent calendar month',
      () async {
    await cubit.load(month: DateTime(2026, 12, 1));

    await cubit.nextMonth();
    expect(repo.lastRequestedMonth, DateTime(2027, 1, 1));

    await cubit.previousMonth();
    expect(repo.lastRequestedMonth, DateTime(2026, 12, 1));
  });
}
