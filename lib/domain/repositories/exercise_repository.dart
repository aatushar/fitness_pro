import '../entities/exercise_entity.dart';

abstract class ExerciseRepository {
  /// The library visible to the signed-in user: active built-ins plus their
  /// own gym's exercises. [search] matches name/equipment/target muscles.
  Future<List<ExerciseEntity>> list({String? search, String? muscleGroup});

  Future<ExerciseEntity> get(int id);

  /// Trainer/manager: adds a gym exercise (or, for a manager, a built-in).
  Future<ExerciseEntity> create(ExerciseEntity exercise);

  Future<ExerciseEntity> update(ExerciseEntity exercise);

  /// Retires the exercise; schedules that already use it keep their copy.
  Future<void> delete(int id);
}
