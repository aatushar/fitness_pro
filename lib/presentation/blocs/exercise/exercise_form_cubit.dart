import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/exercise_entity.dart';
import '../../../domain/usecases/create_exercise_usecase.dart';
import '../../../domain/usecases/update_exercise_usecase.dart';

sealed class ExerciseFormState {
  const ExerciseFormState();
}

class ExerciseFormIdle extends ExerciseFormState {
  const ExerciseFormIdle();
}

class ExerciseFormSaving extends ExerciseFormState {
  const ExerciseFormSaving();
}

class ExerciseFormSuccess extends ExerciseFormState {
  final ExerciseEntity exercise;
  const ExerciseFormSuccess(this.exercise);
}

class ExerciseFormFailure extends ExerciseFormState {
  final String message;
  const ExerciseFormFailure(this.message);
}

/// Creating or editing one library exercise. Needs [CreateExerciseUseCase]
/// and [UpdateExerciseUseCase].
class ExerciseFormCubit extends Cubit<ExerciseFormState> {
  final CreateExerciseUseCase _create;
  final UpdateExerciseUseCase _update;

  ExerciseFormCubit(this._create, this._update)
      : super(const ExerciseFormIdle());

  Future<void> create(ExerciseEntity draft) => _save(() => _create(draft));

  Future<void> update(ExerciseEntity draft) => _save(() => _update(draft));

  Future<void> _save(Future<ExerciseEntity> Function() action) async {
    emit(const ExerciseFormSaving());
    try {
      emit(ExerciseFormSuccess(await action()));
    } catch (e) {
      emit(ExerciseFormFailure(ApiException.messageOf(e)));
    }
  }
}
