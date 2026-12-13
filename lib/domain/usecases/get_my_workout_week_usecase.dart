import '../entities/week_workout_entity.dart';
import '../repositories/workout_repository.dart';

class GetMyWorkoutWeekUseCase {
  final WorkoutRepository _repo;
  GetMyWorkoutWeekUseCase(this._repo);

  Future<WeekWorkoutEntity> call({DateTime? date}) => _repo.getMyWeek(date: date);
}
