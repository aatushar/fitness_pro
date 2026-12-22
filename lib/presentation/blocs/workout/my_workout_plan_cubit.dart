import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../../../domain/entities/day_workout_entity.dart';
import '../../../domain/entities/month_workout_entity.dart';
import '../../../domain/usecases/complete_workout_exercise_usecase.dart';
import '../../../domain/usecases/get_my_workout_month_usecase.dart';
import '../../../domain/usecases/uncomplete_workout_exercise_usecase.dart';

sealed class MyWorkoutPlanState {
  const MyWorkoutPlanState();
}

class MyWorkoutPlanLoading extends MyWorkoutPlanState {
  const MyWorkoutPlanLoading();
}

class MyWorkoutPlanFailure extends MyWorkoutPlanState {
  final String message;
  const MyWorkoutPlanFailure(this.message);
}

class MyWorkoutPlanLoaded extends MyWorkoutPlanState {
  final MonthWorkoutEntity month;
  final DateTime selectedDate;

  /// exerciseId currently being toggled, so only that one checkbox spins.
  final int? togglingExerciseId;
  const MyWorkoutPlanLoaded(this.month, this.selectedDate,
      {this.togglingExerciseId});

  MyWorkoutPlanLoaded copyWith({
    MonthWorkoutEntity? month,
    DateTime? selectedDate,
    int? togglingExerciseId,
    bool clearToggling = false,
  }) =>
      MyWorkoutPlanLoaded(
        month ?? this.month,
        selectedDate ?? this.selectedDate,
        togglingExerciseId: clearToggling
            ? null
            : (togglingExerciseId ?? this.togglingExerciseId),
      );
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
bool _sameDate(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// The signed-in member's workout month: which date is selected, that date's
/// exercises, and day/week/month completion. Needs a [GetMyWorkoutMonthUseCase],
/// [CompleteWorkoutExerciseUseCase] and [UncompleteWorkoutExerciseUseCase].
class MyWorkoutPlanCubit extends Cubit<MyWorkoutPlanState> {
  final GetMyWorkoutMonthUseCase _getMonth;
  final CompleteWorkoutExerciseUseCase _complete;
  final UncompleteWorkoutExerciseUseCase _uncomplete;

  MyWorkoutPlanCubit(this._getMonth, this._complete, this._uncomplete)
      : super(const MyWorkoutPlanLoading());

  Future<void> load({DateTime? month, DateTime? keepSelected}) async {
    emit(const MyWorkoutPlanLoading());
    final MonthWorkoutEntity data;
    try {
      data = await _getMonth(month: month);
    } catch (e) {
      emit(MyWorkoutPlanFailure(ApiException.messageOf(e)));
      return;
    }
    var selected = keepSelected ?? data.today;
    if (selected.isBefore(data.monthStart)) selected = data.monthStart;
    if (selected.isAfter(data.monthEnd)) selected = data.monthEnd;
    emit(MyWorkoutPlanLoaded(data, selected));
  }

  Future<void> goToMonth(DateTime anyDateInMonth) =>
      load(month: _dateOnly(anyDateInMonth));

  Future<void> previousMonth() {
    final s = state;
    if (s is! MyWorkoutPlanLoaded) return Future.value();
    final prev =
        DateTime(s.month.monthStart.year, s.month.monthStart.month - 1, 1);
    return load(month: prev);
  }

  Future<void> nextMonth() {
    final s = state;
    if (s is! MyWorkoutPlanLoaded) return Future.value();
    final next =
        DateTime(s.month.monthStart.year, s.month.monthStart.month + 1, 1);
    return load(month: next);
  }

  void selectDate(DateTime date) {
    final s = state;
    if (s is! MyWorkoutPlanLoaded) return;
    emit(s.copyWith(selectedDate: _dateOnly(date), clearToggling: true));
  }

  Future<void> toggleExercise(int exerciseId, bool currentlyCompleted) async {
    final s = state;
    if (s is! MyWorkoutPlanLoaded) return;
    emit(s.copyWith(togglingExerciseId: exerciseId));
    try {
      currentlyCompleted
          ? await _uncomplete(exerciseId)
          : await _complete(exerciseId);
      await load(month: s.month.monthStart, keepSelected: s.selectedDate);
    } catch (_) {
      // Transient failure (e.g. offline): just stop the spinner, keep the old state.
      final current = state;
      if (current is MyWorkoutPlanLoaded) {
        emit(current.copyWith(clearToggling: true));
      }
    }
  }

  /// The currently selected day; falls back to the month's first date if the
  /// selection somehow isn't in it.
  static DayWorkoutEntity selectedDayOf(MyWorkoutPlanLoaded state) =>
      state.month.days.firstWhere(
        (d) => _sameDate(d.date, state.selectedDate),
        orElse: () => state.month.days.first,
      );
}
