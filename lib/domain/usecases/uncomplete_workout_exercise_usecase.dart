import '../entities/day_workout_entity.dart';
import '../repositories/workout_repository.dart';

class UncompleteWorkoutExerciseUseCase {
  final WorkoutRepository _repo;
  UncompleteWorkoutExerciseUseCase(this._repo);

  Future<DayWorkoutEntity> call(int exerciseId) =>
      _repo.uncompleteExercise(exerciseId);
}
