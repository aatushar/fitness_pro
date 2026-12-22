import '../entities/exercise_entity.dart';
import '../repositories/exercise_repository.dart';

class GetExerciseUseCase {
  final ExerciseRepository _repo;
  GetExerciseUseCase(this._repo);

  Future<ExerciseEntity> call(int id) => _repo.get(id);
}
