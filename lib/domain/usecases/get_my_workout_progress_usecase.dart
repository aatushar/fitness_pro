import '../entities/workout_progress_entity.dart';
import '../repositories/workout_repository.dart';

class GetMyWorkoutProgressUseCase {
  final WorkoutRepository _repo;
  GetMyWorkoutProgressUseCase(this._repo);

  Future<WorkoutProgressEntity> call({DateTime? date}) =>
      _repo.getMyProgress(date: date);
}
