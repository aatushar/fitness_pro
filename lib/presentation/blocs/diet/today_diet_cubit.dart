import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/diet_plan_entity.dart';
import '../../../domain/usecases/get_my_diet_day_usecase.dart';

sealed class TodayDietState {
  const TodayDietState();
}

class TodayDietLoading extends TodayDietState {
  const TodayDietLoading();
}

class TodayDietFailure extends TodayDietState {
  final String message;
  const TodayDietFailure(this.message);
}

class TodayDietLoaded extends TodayDietState {
  final DietDayEntity day;
  const TodayDietLoaded(this.day);
}

/// Today's meals from the member's diet chart, for the dashboard card.
class TodayDietCubit extends Cubit<TodayDietState> {
  final GetMyDietDayUseCase _getDay;

  TodayDietCubit(this._getDay) : super(const TodayDietLoading());

  Future<void> load() async {
    emit(const TodayDietLoading());
    try {
      emit(TodayDietLoaded(await _getDay()));
    } catch (e) {
      emit(TodayDietFailure(ApiException.messageOf(e)));
    }
  }
}
