import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/domain/entities/exercise_entity.dart';
import 'package:fitness_pro/domain/usecases/delete_exercise_usecase.dart';
import 'package:fitness_pro/domain/usecases/get_exercises_usecase.dart';
import 'package:fitness_pro/presentation/blocs/exercise/exercise_library_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  late FakeExerciseRepository repo;
  late ExerciseLibraryCubit cubit;

  const squat = ExerciseEntity(
      id: 2, name: 'Goblet Squat', muscleGroup: 'Legs', equipment: 'Dumbbell');

  setUp(() {
    repo = FakeExerciseRepository()..exercises = [testExercise, squat];
    cubit = ExerciseLibraryCubit(
        GetExercisesUseCase(repo), DeleteExerciseUseCase(repo));
  });

  tearDown(() => cubit.close());

  test('starts loading', () {
    expect(cubit.state, isA<ExerciseLibraryLoading>());
  });

  test('load → every exercise, unfiltered', () async {
    await cubit.load();

    final loaded = cubit.state as ExerciseLibraryLoaded;
    expect(loaded.visible.map((e) => e.name), ['Bench Press', 'Goblet Squat']);
  });

  test('load failure surfaces the user-facing message', () async {
    repo.error = const ApiException('Cannot connect to server.');

    await cubit.load();

    expect((cubit.state as ExerciseLibraryFailure).message,
        'Cannot connect to server.');
  });

  test('setSearch filters by name, equipment or target muscles', () async {
    await cubit.load();

    cubit.setSearch('dumbbell');

    expect((cubit.state as ExerciseLibraryLoaded).visible.map((e) => e.name),
        ['Goblet Squat']);
  });

  test('setMuscleGroup filters, and null clears it', () async {
    await cubit.load();

    cubit.setMuscleGroup('Legs');
    expect((cubit.state as ExerciseLibraryLoaded).visible.map((e) => e.name),
        ['Goblet Squat']);

    cubit.setMuscleGroup(null);
    expect((cubit.state as ExerciseLibraryLoaded).visible.length, 2);
  });

  test('toggleSelected adds then removes from the selection', () async {
    await cubit.load();

    cubit.toggleSelected(squat);
    expect((cubit.state as ExerciseLibraryLoaded).selected.keys, [squat.id]);

    cubit.toggleSelected(squat);
    expect((cubit.state as ExerciseLibraryLoaded).selected, isEmpty);
  });

  test('delete removes the exercise from the visible list', () async {
    await cubit.load();

    final error = await cubit.delete(squat.id);

    expect(error, isNull);
    expect((cubit.state as ExerciseLibraryLoaded).visible.map((e) => e.name),
        ['Bench Press']);
  });

  test('delete failure returns the message and keeps the list', () async {
    await cubit.load();
    repo.error =
        const ApiException('Only a manager can edit a built-in exercise.');

    final error = await cubit.delete(testExercise.id);

    expect(error, 'Only a manager can edit a built-in exercise.');
    expect((cubit.state as ExerciseLibraryLoaded).visible.length, 2);
  });
}
