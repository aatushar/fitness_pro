import '../entities/member_workout_progress_entity.dart';
import '../repositories/workout_repository.dart';

class GetMembersWorkoutProgressUseCase {
  final WorkoutRepository _repo;
  GetMembersWorkoutProgressUseCase(this._repo);

  Future<List<MemberWorkoutProgressEntity>> call({DateTime? date}) =>
      _repo.getMembersProgress(date: date);
}
