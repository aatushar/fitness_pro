import '../entities/exercise_entity.dart';
import '../repositories/exercise_repository.dart';

class CreateExerciseUseCase {
  final ExerciseRepository _repo;
  CreateExerciseUseCase(this._repo);

  Future<ExerciseEntity> call(ExerciseEntity exercise) =>
      _repo.create(exercise);
}
