import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/week_workout_entity.dart';
import '../../../domain/usecases/get_my_workout_week_usecase.dart';
import '../../../domain/usecases/toggle_workout_exercise_usecase.dart';

sealed class WeeklyWorkoutState {
  const WeeklyWorkoutState();
}

class WeeklyWorkoutLoading extends WeeklyWorkoutState {
  const WeeklyWorkoutLoading();
}

class WeeklyWorkoutFailure extends WeeklyWorkoutState {
  final String message;
  const WeeklyWorkoutFailure(this.message);
}

class WeeklyWorkoutLoaded extends WeeklyWorkoutState {
  final WeekWorkoutEntity week;
  final int selectedIndex;
  /// exerciseId currently being toggled, so only that one checkbox spins.
  final int? togglingExerciseId;
  const WeeklyWorkoutLoaded(this.week, this.selectedIndex, {this.togglingExerciseId});

  WeeklyWorkoutLoaded copyWith({
    WeekWorkoutEntity? week,
    int? selectedIndex,
    int? togglingExerciseId,
    bool clearToggling = false,
  }) =>
      WeeklyWorkoutLoaded(
        week ?? this.week,
        selectedIndex ?? this.selectedIndex,
        togglingExerciseId: clearToggling ? null : (togglingExerciseId ?? this.togglingExerciseId),
      );
}

/// The signed-in member's workout week: which day is selected and that day's
/// per-exercise completion. Needs a [GetMyWorkoutWeekUseCase] and
/// [ToggleWorkoutExerciseUseCase].
class WeeklyWorkoutCubit extends Cubit<WeeklyWorkoutState> {
  final GetMyWorkoutWeekUseCase _getWeek;
  final ToggleWorkoutExerciseUseCase _toggle;

  WeeklyWorkoutCubit(this._getWeek, this._toggle) : super(const WeeklyWorkoutLoading());

  Future<void> load({DateTime? date}) async {
    emit(const WeeklyWorkoutLoading());
    final WeekWorkoutEntity week;
    try {
      week = await _getWeek(date: date);
    } catch (e) {
      emit(WeeklyWorkoutFailure(ApiException.messageOf(e)));
      return;
    }
    final today = DateTime.now();
    var todayIndex = week.days.indexWhere((d) =>
        d.date.year == today.year && d.date.month == today.month && d.date.day == today.day);
    if (todayIndex < 0) todayIndex = 0;
    emit(WeeklyWorkoutLoaded(week, todayIndex));
  }

  void selectDay(int index) {
    final s = state;
    if (s is! WeeklyWorkoutLoaded) return;
    emit(s.copyWith(selectedIndex: index, clearToggling: true));
  }

  Future<void> toggleExercise(int exerciseId) async {
    final s = state;
    if (s is! WeeklyWorkoutLoaded) return;
    emit(s.copyWith(togglingExerciseId: exerciseId));
    try {
      final updatedDay = await _toggle(
        exerciseId: exerciseId,
        date: s.week.days[s.selectedIndex].date,
      );
      final newDays = [...s.week.days];
      newDays[s.selectedIndex] = updatedDay;
      final newWeek = WeekWorkoutEntity(
        hasPlan: s.week.hasPlan,
        planTitle: s.week.planTitle,
        weekStart: s.week.weekStart,
        weekEnd: s.week.weekEnd,
        days: newDays,
      );
      emit(s.copyWith(week: newWeek, clearToggling: true));
    } catch (_) {
      // Transient failure (e.g. offline): just stop the spinner, keep the old state.
      emit(s.copyWith(clearToggling: true));
    }
  }
}
