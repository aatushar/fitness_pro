import '../entities/exercise_entity.dart';
import '../repositories/exercise_repository.dart';

class UpdateExerciseUseCase {
  final ExerciseRepository _repo;
  UpdateExerciseUseCase(this._repo);

  Future<ExerciseEntity> call(ExerciseEntity exercise) =>
      _repo.update(exercise);
}
