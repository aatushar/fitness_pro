import '../entities/workout_progress_entity.dart';
import '../repositories/workout_repository.dart';

class GetMemberWorkoutProgressUseCase {
  final WorkoutRepository _repo;
  GetMemberWorkoutProgressUseCase(this._repo);

  Future<WorkoutProgressEntity> call(int memberId, {DateTime? date}) =>
      _repo.getMemberProgress(memberId, date: date);
}
