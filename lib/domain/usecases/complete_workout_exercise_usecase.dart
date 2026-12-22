import '../entities/day_workout_entity.dart';
import '../repositories/workout_repository.dart';

class CompleteWorkoutExerciseUseCase {
  final WorkoutRepository _repo;
  CompleteWorkoutExerciseUseCase(this._repo);

  Future<DayWorkoutEntity> call(int exerciseId) =>
      _repo.completeExercise(exerciseId);
}
