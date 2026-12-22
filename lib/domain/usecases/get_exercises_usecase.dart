import '../entities/exercise_entity.dart';
import '../repositories/exercise_repository.dart';

class GetExercisesUseCase {
  final ExerciseRepository _repo;
  GetExercisesUseCase(this._repo);

  Future<List<ExerciseEntity>> call({String? search, String? muscleGroup}) =>
      _repo.list(search: search, muscleGroup: muscleGroup);
}
