import '../../domain/entities/exercise_entity.dart';
import '../../domain/repositories/exercise_repository.dart';
import '../datasources/exercise_remote_datasource.dart';
import '../models/exercise_model.dart';

class ExerciseRepositoryImpl implements ExerciseRepository {
  final ExerciseRemoteDatasource _datasource;
  ExerciseRepositoryImpl(this._datasource);

  @override
  Future<List<ExerciseEntity>> list(
          {String? search, String? muscleGroup}) async =>
      (await _datasource.list(search: search, muscleGroup: muscleGroup))
          .map((e) => e.toEntity())
          .toList();

  @override
  Future<ExerciseEntity> get(int id) async =>
      (await _datasource.get(id)).toEntity();

  @override
  Future<ExerciseEntity> create(ExerciseEntity exercise) async =>
      (await _datasource.create(exercise.toRequestJson())).toEntity();

  @override
  Future<ExerciseEntity> update(ExerciseEntity exercise) async =>
      (await _datasource.update(exercise.id, exercise.toRequestJson()))
          .toEntity();

  @override
  Future<void> delete(int id) => _datasource.delete(id);
}
