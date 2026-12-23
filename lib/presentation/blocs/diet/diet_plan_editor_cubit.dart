import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/diet_plan_entity.dart';
import '../../../domain/usecases/delete_member_diet_plan_usecase.dart';
import '../../../domain/usecases/get_member_diet_plan_usecase.dart';
import '../../../domain/usecases/save_member_diet_plan_usecase.dart';

sealed class DietPlanEditorState {
  const DietPlanEditorState();
}

class DietPlanEditorLoading extends DietPlanEditorState {
  const DietPlanEditorLoading();
}

class DietPlanEditorFailure extends DietPlanEditorState {
  final String message;
  const DietPlanEditorFailure(this.message);
}

class DietPlanEditorLoaded extends DietPlanEditorState {
  final DietPlanEntity plan;
  final bool saving;
  const DietPlanEditorLoaded(this.plan, {this.saving = false});
}

/// Trainer writes one member's diet chart. The editor page keeps the form
/// state while editing and only hands a finished [DietPlanEntity] here to
/// save.
class DietPlanEditorCubit extends Cubit<DietPlanEditorState> {
  final GetMemberDietPlanUseCase _getPlan;
  final SaveMemberDietPlanUseCase _savePlan;
  final DeleteMemberDietPlanUseCase _deletePlan;

  DietPlanEditorCubit(this._getPlan, this._savePlan, this._deletePlan)
      : super(const DietPlanEditorLoading());

  /// A new chart starts as a daily plan from today, with no end date.
  Future<void> load({required int memberId, required String memberName}) async {
    emit(const DietPlanEditorLoading());
    try {
      final existing = await _getPlan(memberId);
      final now = DateTime.now();
      emit(DietPlanEditorLoaded(existing ??
          DietPlanEntity(
            memberId: memberId,
            memberName: memberName,
            title: '',
            planType: DietPlanType.daily,
            startDate: DateTime(now.year, now.month, now.day),
          )));
    } catch (e) {
      emit(DietPlanEditorFailure(ApiException.messageOf(e)));
    }
  }

  /// Returns an error message, or null on success.
  Future<String?> save(DietPlanEntity plan) async {
    final s = state;
    if (s is DietPlanEditorLoaded) emit(DietPlanEditorLoaded(s.plan, saving: true));
    try {
      emit(DietPlanEditorLoaded(await _savePlan(plan)));
      return null;
    } catch (e) {
      if (s is DietPlanEditorLoaded) emit(DietPlanEditorLoaded(s.plan));
      return ApiException.messageOf(e);
    }
  }

  /// Removes the member's chart. Returns an error message, or null on success.
  Future<String?> delete() async {
    final s = state;
    if (s is! DietPlanEditorLoaded) return null;
    emit(DietPlanEditorLoaded(s.plan, saving: true));
    try {
      await _deletePlan(s.plan.memberId);
      final now = DateTime.now();
      emit(DietPlanEditorLoaded(DietPlanEntity(
        memberId: s.plan.memberId,
        memberName: s.plan.memberName,
        title: '',
        planType: DietPlanType.daily,
        startDate: DateTime(now.year, now.month, now.day),
      )));
      return null;
    } catch (e) {
      emit(DietPlanEditorLoaded(s.plan));
      return ApiException.messageOf(e);
    }
  }
}
