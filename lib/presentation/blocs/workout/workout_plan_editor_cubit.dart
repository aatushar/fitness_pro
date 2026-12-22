import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/workout_plan_entity.dart';
import '../../../domain/usecases/delete_member_workout_plan_usecase.dart';
import '../../../domain/usecases/get_member_workout_plan_usecase.dart';
import '../../../domain/usecases/save_member_workout_plan_usecase.dart';

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

sealed class WorkoutPlanEditorState {
  const WorkoutPlanEditorState();
}

class WorkoutPlanEditorLoading extends WorkoutPlanEditorState {
  const WorkoutPlanEditorLoading();
}

class WorkoutPlanEditorFailure extends WorkoutPlanEditorState {
  final String message;
  const WorkoutPlanEditorFailure(this.message);
}

class WorkoutPlanEditorLoaded extends WorkoutPlanEditorState {
  final WorkoutPlanEntity plan;
  final bool saving;
  const WorkoutPlanEditorLoaded(this.plan, {this.saving = false});
}

/// Trainer builds/edits one member's workout schedule. The editor page keeps
/// its own local (controller-backed) form state while editing, keyed by
/// calendar date, and only hands a finished [WorkoutPlanEntity] back here to
/// save. Needs [GetMemberWorkoutPlanUseCase], [SaveMemberWorkoutPlanUseCase]
/// and [DeleteMemberWorkoutPlanUseCase].
class WorkoutPlanEditorCubit extends Cubit<WorkoutPlanEditorState> {
  final GetMemberWorkoutPlanUseCase _getPlan;
  final SaveMemberWorkoutPlanUseCase _savePlan;
  final DeleteMemberWorkoutPlanUseCase _deletePlan;

  WorkoutPlanEditorCubit(this._getPlan, this._savePlan, this._deletePlan)
      : super(const WorkoutPlanEditorLoading());

  Future<void> load({required int memberId, required String memberName}) async {
    emit(const WorkoutPlanEditorLoading());
    try {
      final existing = await _getPlan(memberId);
      final today = _dateOnly(DateTime.now());
      emit(WorkoutPlanEditorLoaded(existing ??
          WorkoutPlanEntity.blank(
            memberId: memberId,
            memberName: memberName,
            startDate: today,
            endDate: today.add(const Duration(days: 27)),
          )));
    } catch (e) {
      emit(WorkoutPlanEditorFailure(ApiException.messageOf(e)));
    }
  }

  /// Returns an error message, or null on success.
  Future<String?> save(WorkoutPlanEntity plan) async {
    final s = state;
    if (s is WorkoutPlanEditorLoaded) {
      emit(WorkoutPlanEditorLoaded(s.plan, saving: true));
    }
    try {
      final saved = await _savePlan(plan);
      emit(WorkoutPlanEditorLoaded(saved));
      return null;
    } catch (e) {
      if (s is WorkoutPlanEditorLoaded) emit(WorkoutPlanEditorLoaded(s.plan));
      return ApiException.messageOf(e);
    }
  }

  /// Returns an error message, or null on success.
  Future<String?> deletePlanForMember() async {
    final s = state;
    if (s is! WorkoutPlanEditorLoaded) return null;
    emit(WorkoutPlanEditorLoaded(s.plan, saving: true));
    try {
      await _deletePlan(s.plan.memberId);
      await load(memberId: s.plan.memberId, memberName: s.plan.memberName);
      return null;
    } catch (e) {
      emit(WorkoutPlanEditorLoaded(s.plan));
      return ApiException.messageOf(e);
    }
  }
}
