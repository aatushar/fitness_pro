import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/exercise_entity.dart';
import '../../../domain/usecases/delete_exercise_usecase.dart';
import '../../../domain/usecases/get_exercises_usecase.dart';

sealed class ExerciseLibraryState {
  const ExerciseLibraryState();
}

class ExerciseLibraryLoading extends ExerciseLibraryState {
  const ExerciseLibraryLoading();
}

class ExerciseLibraryFailure extends ExerciseLibraryState {
  final String message;
  const ExerciseLibraryFailure(this.message);
}

class ExerciseLibraryLoaded extends ExerciseLibraryState {
  final List<ExerciseEntity> all;
  final String search;
  final String? muscleGroup;

  /// Exercises picked so far, when the library is open to add to a schedule.
  final Map<int, ExerciseEntity> selected;

  const ExerciseLibraryLoaded({
    required this.all,
    this.search = '',
    this.muscleGroup,
    this.selected = const {},
  });

  List<ExerciseEntity> get visible => all.where((e) {
        if (muscleGroup != null && e.muscleGroup != muscleGroup) return false;
        if (search.isEmpty) return true;
        final q = search.toLowerCase();
        return e.name.toLowerCase().contains(q) ||
            (e.targetMuscles?.toLowerCase().contains(q) ?? false) ||
            (e.equipment?.toLowerCase().contains(q) ?? false);
      }).toList();

  ExerciseLibraryLoaded copyWith({
    List<ExerciseEntity>? all,
    String? search,
    String? muscleGroup,
    bool clearMuscleGroup = false,
    Map<int, ExerciseEntity>? selected,
  }) =>
      ExerciseLibraryLoaded(
        all: all ?? this.all,
        search: search ?? this.search,
        muscleGroup:
            clearMuscleGroup ? null : (muscleGroup ?? this.muscleGroup),
        selected: selected ?? this.selected,
      );
}

/// The exercise library: browse, search/filter, and (in selection mode) pick
/// several to add to a workout schedule. Needs [GetExercisesUseCase] and
/// [DeleteExerciseUseCase].
class ExerciseLibraryCubit extends Cubit<ExerciseLibraryState> {
  final GetExercisesUseCase _getExercises;
  final DeleteExerciseUseCase _deleteExercise;

  ExerciseLibraryCubit(this._getExercises, this._deleteExercise)
      : super(const ExerciseLibraryLoading());

  Future<void> load() async {
    emit(const ExerciseLibraryLoading());
    try {
      final all = await _getExercises();
      emit(ExerciseLibraryLoaded(all: all));
    } catch (e) {
      emit(ExerciseLibraryFailure(ApiException.messageOf(e)));
    }
  }

  void setSearch(String value) {
    final s = state;
    if (s is ExerciseLibraryLoaded) emit(s.copyWith(search: value));
  }

  void setMuscleGroup(String? group) {
    final s = state;
    if (s is! ExerciseLibraryLoaded) return;
    emit(group == null
        ? s.copyWith(clearMuscleGroup: true)
        : s.copyWith(muscleGroup: group));
  }

  void toggleSelected(ExerciseEntity exercise) {
    final s = state;
    if (s is! ExerciseLibraryLoaded) return;
    final selected = Map<int, ExerciseEntity>.from(s.selected);
    if (selected.containsKey(exercise.id)) {
      selected.remove(exercise.id);
    } else {
      selected[exercise.id] = exercise;
    }
    emit(s.copyWith(selected: selected));
  }

  void clearSelected() {
    final s = state;
    if (s is ExerciseLibraryLoaded) emit(s.copyWith(selected: const {}));
  }

  /// Returns an error message, or null on success.
  Future<String?> delete(int id) async {
    final s = state;
    if (s is! ExerciseLibraryLoaded) return null;
    try {
      await _deleteExercise(id);
      emit(s.copyWith(all: s.all.where((e) => e.id != id).toList()));
      return null;
    } catch (e) {
      return ApiException.messageOf(e);
    }
  }
}
