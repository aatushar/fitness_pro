import '../repositories/exercise_repository.dart';

class DeleteExerciseUseCase {
  final ExerciseRepository _repo;
  DeleteExerciseUseCase(this._repo);

  Future<void> call(int id) => _repo.delete(id);
}
