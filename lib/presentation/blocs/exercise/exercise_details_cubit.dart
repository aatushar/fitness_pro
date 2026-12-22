import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/exercise_entity.dart';
import '../../../domain/usecases/get_exercise_usecase.dart';

sealed class ExerciseDetailsState {
  const ExerciseDetailsState();
}

class ExerciseDetailsLoading extends ExerciseDetailsState {
  const ExerciseDetailsLoading();
}

class ExerciseDetailsFailure extends ExerciseDetailsState {
  final String message;
  const ExerciseDetailsFailure(this.message);
}

class ExerciseDetailsLoaded extends ExerciseDetailsState {
  final ExerciseEntity exercise;
  const ExerciseDetailsLoaded(this.exercise);
}

/// Fetches one library exercise by id, for a workout day that only carries
/// the id (not the full record). Needs a [GetExerciseUseCase].
class ExerciseDetailsCubit extends Cubit<ExerciseDetailsState> {
  final GetExerciseUseCase _getExercise;
  ExerciseDetailsCubit(this._getExercise)
      : super(const ExerciseDetailsLoading());

  Future<void> load(int id) async {
    emit(const ExerciseDetailsLoading());
    try {
      emit(ExerciseDetailsLoaded(await _getExercise(id)));
    } catch (e) {
      emit(ExerciseDetailsFailure(ApiException.messageOf(e)));
    }
  }
}
