import '../entities/day_workout_entity.dart';
import '../repositories/workout_repository.dart';

class ToggleWorkoutExerciseUseCase {
  final WorkoutRepository _repo;
  ToggleWorkoutExerciseUseCase(this._repo);

  Future<DayWorkoutEntity> call({required int exerciseId, required DateTime date}) =>
      _repo.toggleExercise(exerciseId: exerciseId, date: date);
}
