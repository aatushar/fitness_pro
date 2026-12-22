/// Exercise completion counted over a date range.
class WorkoutProgressPeriod {
  final DateTime from;
  final DateTime to;
  final int completed;
  final int total;
  final int percent;

  const WorkoutProgressPeriod({
    required this.from,
    required this.to,
    required this.completed,
    required this.total,
    required this.percent,
  });
}

/// Day, week and month completion around one date, plus whole-plan totals.
class WorkoutProgressEntity {
  final DateTime date;
  final WorkoutProgressPeriod day;
  final WorkoutProgressPeriod week;
  final WorkoutProgressPeriod month;
  final int totalScheduled;
  final int totalCompleted;
  final int totalPending;
  final int missed;

  const WorkoutProgressEntity({
    required this.date,
    required this.day,
    required this.week,
    required this.month,
    required this.totalScheduled,
    required this.totalCompleted,
    required this.totalPending,
    required this.missed,
  });
}
