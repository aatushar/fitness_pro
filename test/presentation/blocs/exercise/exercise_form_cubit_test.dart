import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:fitness_pro/domain/entities/exercise_entity.dart';
import 'package:fitness_pro/domain/usecases/create_exercise_usecase.dart';
import 'package:fitness_pro/domain/usecases/update_exercise_usecase.dart';
import 'package:fitness_pro/presentation/blocs/exercise/exercise_form_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_repositories.dart';

void main() {
  late FakeExerciseRepository repo;
  late ExerciseFormCubit cubit;

  const draft = ExerciseEntity(id: 0, name: 'Sled Push', muscleGroup: 'Legs');

  setUp(() {
    repo = FakeExerciseRepository();
    cubit = ExerciseFormCubit(
        CreateExerciseUseCase(repo), UpdateExerciseUseCase(repo));
  });

  tearDown(() => cubit.close());

  test('starts idle', () {
    expect(cubit.state, isA<ExerciseFormIdle>());
  });

  test('create → success with the saved exercise', () async {
    await cubit.create(draft);

    expect((cubit.state as ExerciseFormSuccess).exercise.name, 'Sled Push');
    expect(repo.exercises.map((e) => e.name), contains('Sled Push'));
  });

  test('update → success with the saved exercise', () async {
    final existing = testExercise.copyWithName('Bench Press (updated)');

    await cubit.update(existing);

    expect((cubit.state as ExerciseFormSuccess).exercise.name,
        'Bench Press (updated)');
  });

  test('a repository failure becomes a user-facing message', () async {
    repo.error = const ApiException(
        'An exercise named "Sled Push" is already in the library.');

    await cubit.create(draft);

    expect((cubit.state as ExerciseFormFailure).message,
        'An exercise named "Sled Push" is already in the library.');
  });
}

extension on ExerciseEntity {
  ExerciseEntity copyWithName(String name) => ExerciseEntity(
        id: id,
        name: name,
        muscleGroup: muscleGroup,
        targetMuscles: targetMuscles,
        equipment: equipment,
        description: description,
        instructions: instructions,
        safetyTips: safetyTips,
        youtubeUrl: youtubeUrl,
        youtubeVideoId: youtubeVideoId,
        modelUrl: modelUrl,
        imageUrl: imageUrl,
        custom: custom,
        editable: editable,
      );
}
