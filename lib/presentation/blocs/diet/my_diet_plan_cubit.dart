import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/diet_plan_entity.dart';
import '../../../domain/usecases/get_my_diet_plan_usecase.dart';

sealed class MyDietPlanState {
  const MyDietPlanState();
}

class MyDietPlanLoading extends MyDietPlanState {
  const MyDietPlanLoading();
}

class MyDietPlanFailure extends MyDietPlanState {
  final String message;
  const MyDietPlanFailure(this.message);
}

class MyDietPlanLoaded extends MyDietPlanState {
  /// Null when the trainer hasn't written a diet chart yet.
  final DietPlanEntity? plan;
  const MyDietPlanLoaded(this.plan);
}

/// The member's whole diet chart, for the "My Diet Chart" page.
class MyDietPlanCubit extends Cubit<MyDietPlanState> {
  final GetMyDietPlanUseCase _getPlan;

  MyDietPlanCubit(this._getPlan) : super(const MyDietPlanLoading());

  Future<void> load() async {
    emit(const MyDietPlanLoading());
    try {
      emit(MyDietPlanLoaded(await _getPlan()));
    } catch (e) {
      emit(MyDietPlanFailure(ApiException.messageOf(e)));
    }
  }
}
