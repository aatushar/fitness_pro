import '../entities/month_workout_entity.dart';
import '../repositories/workout_repository.dart';

class GetMyWorkoutMonthUseCase {
  final WorkoutRepository _repo;
  GetMyWorkoutMonthUseCase(this._repo);

  Future<MonthWorkoutEntity> call({DateTime? month}) =>
      _repo.getMyMonth(month: month);
}
