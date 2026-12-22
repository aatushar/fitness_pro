import '../entities/day_workout_entity.dart';
import '../repositories/workout_repository.dart';

class GetMyWorkoutDayUseCase {
  final WorkoutRepository _repo;
  GetMyWorkoutDayUseCase(this._repo);

  Future<DayWorkoutEntity> call({DateTime? date}) => _repo.getMyDay(date: date);
}
