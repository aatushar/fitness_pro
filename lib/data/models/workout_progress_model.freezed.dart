// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkoutProgressPeriodModel _$WorkoutProgressPeriodModelFromJson(
    Map<String, dynamic> json) {
  return _WorkoutProgressPeriodModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutProgressPeriodModel {
  String get from => throw _privateConstructorUsedError;
  String get to => throw _privateConstructorUsedError;
  int get completed => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get percent => throw _privateConstructorUsedError;

  /// Serializes this WorkoutProgressPeriodModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutProgressPeriodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutProgressPeriodModelCopyWith<WorkoutProgressPeriodModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutProgressPeriodModelCopyWith<$Res> {
  factory $WorkoutProgressPeriodModelCopyWith(WorkoutProgressPeriodModel value,
          $Res Function(WorkoutProgressPeriodModel) then) =
      _$WorkoutProgressPeriodModelCopyWithImpl<$Res,
          WorkoutProgressPeriodModel>;
  @useResult
  $Res call({String from, String to, int completed, int total, int percent});
}

/// @nodoc
class _$WorkoutProgressPeriodModelCopyWithImpl<$Res,
        $Val extends WorkoutProgressPeriodModel>
    implements $WorkoutProgressPeriodModelCopyWith<$Res> {
  _$WorkoutProgressPeriodModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutProgressPeriodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? completed = null,
    Object? total = null,
    Object? percent = null,
  }) {
    return _then(_value.copyWith(
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String,
      completed: null == completed
          ? _value.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      percent: null == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkoutProgressPeriodModelImplCopyWith<$Res>
    implements $WorkoutProgressPeriodModelCopyWith<$Res> {
  factory _$$WorkoutProgressPeriodModelImplCopyWith(
          _$WorkoutProgressPeriodModelImpl value,
          $Res Function(_$WorkoutProgressPeriodModelImpl) then) =
      __$$WorkoutProgressPeriodModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String from, String to, int completed, int total, int percent});
}

/// @nodoc
class __$$WorkoutProgressPeriodModelImplCopyWithImpl<$Res>
    extends _$WorkoutProgressPeriodModelCopyWithImpl<$Res,
        _$WorkoutProgressPeriodModelImpl>
    implements _$$WorkoutProgressPeriodModelImplCopyWith<$Res> {
  __$$WorkoutProgressPeriodModelImplCopyWithImpl(
      _$WorkoutProgressPeriodModelImpl _value,
      $Res Function(_$WorkoutProgressPeriodModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkoutProgressPeriodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? from = null,
    Object? to = null,
    Object? completed = null,
    Object? total = null,
    Object? percent = null,
  }) {
    return _then(_$WorkoutProgressPeriodModelImpl(
      from: null == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String,
      to: null == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String,
      completed: null == completed
          ? _value.completed
          : completed // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      percent: null == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutProgressPeriodModelImpl implements _WorkoutProgressPeriodModel {
  const _$WorkoutProgressPeriodModelImpl(
      {required this.from,
      required this.to,
      this.completed = 0,
      this.total = 0,
      this.percent = 0});

  factory _$WorkoutProgressPeriodModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$WorkoutProgressPeriodModelImplFromJson(json);

  @override
  final String from;
  @override
  final String to;
  @override
  @JsonKey()
  final int completed;
  @override
  @JsonKey()
  final int total;
  @override
  @JsonKey()
  final int percent;

  @override
  String toString() {
    return 'WorkoutProgressPeriodModel(from: $from, to: $to, completed: $completed, total: $total, percent: $percent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutProgressPeriodModelImpl &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.completed, completed) ||
                other.completed == completed) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.percent, percent) || other.percent == percent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, from, to, completed, total, percent);

  /// Create a copy of WorkoutProgressPeriodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutProgressPeriodModelImplCopyWith<_$WorkoutProgressPeriodModelImpl>
      get copyWith => __$$WorkoutProgressPeriodModelImplCopyWithImpl<
          _$WorkoutProgressPeriodModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutProgressPeriodModelImplToJson(
      this,
    );
  }
}

abstract class _WorkoutProgressPeriodModel
    implements WorkoutProgressPeriodModel {
  const factory _WorkoutProgressPeriodModel(
      {required final String from,
      required final String to,
      final int completed,
      final int total,
      final int percent}) = _$WorkoutProgressPeriodModelImpl;

  factory _WorkoutProgressPeriodModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutProgressPeriodModelImpl.fromJson;

  @override
  String get from;
  @override
  String get to;
  @override
  int get completed;
  @override
  int get total;
  @override
  int get percent;

  /// Create a copy of WorkoutProgressPeriodModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutProgressPeriodModelImplCopyWith<_$WorkoutProgressPeriodModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WorkoutProgressModel _$WorkoutProgressModelFromJson(Map<String, dynamic> json) {
  return _WorkoutProgressModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutProgressModel {
  String get date => throw _privateConstructorUsedError;
  WorkoutProgressPeriodModel get day => throw _privateConstructorUsedError;
  WorkoutProgressPeriodModel get week => throw _privateConstructorUsedError;
  WorkoutProgressPeriodModel get month => throw _privateConstructorUsedError;
  int get totalScheduled => throw _privateConstructorUsedError;
  int get totalCompleted => throw _privateConstructorUsedError;
  int get totalPending => throw _privateConstructorUsedError;
  int get missed => throw _privateConstructorUsedError;

  /// Serializes this WorkoutProgressModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutProgressModelCopyWith<WorkoutProgressModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutProgressModelCopyWith<$Res> {
  factory $WorkoutProgressModelCopyWith(WorkoutProgressModel value,
          $Res Function(WorkoutProgressModel) then) =
      _$WorkoutProgressModelCopyWithImpl<$Res, WorkoutProgressModel>;
  @useResult
  $Res call(
      {String date,
      WorkoutProgressPeriodModel day,
      WorkoutProgressPeriodModel week,
      WorkoutProgressPeriodModel month,
      int totalScheduled,
      int totalCompleted,
      int totalPending,
      int missed});

  $WorkoutProgressPeriodModelCopyWith<$Res> get day;
  $WorkoutProgressPeriodModelCopyWith<$Res> get week;
  $WorkoutProgressPeriodModelCopyWith<$Res> get month;
}

/// @nodoc
class _$WorkoutProgressModelCopyWithImpl<$Res,
        $Val extends WorkoutProgressModel>
    implements $WorkoutProgressModelCopyWith<$Res> {
  _$WorkoutProgressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? day = null,
    Object? week = null,
    Object? month = null,
    Object? totalScheduled = null,
    Object? totalCompleted = null,
    Object? totalPending = null,
    Object? missed = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressPeriodModel,
      week: null == week
          ? _value.week
          : week // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressPeriodModel,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressPeriodModel,
      totalScheduled: null == totalScheduled
          ? _value.totalScheduled
          : totalScheduled // ignore: cast_nullable_to_non_nullable
              as int,
      totalCompleted: null == totalCompleted
          ? _value.totalCompleted
          : totalCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalPending: null == totalPending
          ? _value.totalPending
          : totalPending // ignore: cast_nullable_to_non_nullable
              as int,
      missed: null == missed
          ? _value.missed
          : missed // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkoutProgressPeriodModelCopyWith<$Res> get day {
    return $WorkoutProgressPeriodModelCopyWith<$Res>(_value.day, (value) {
      return _then(_value.copyWith(day: value) as $Val);
    });
  }

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkoutProgressPeriodModelCopyWith<$Res> get week {
    return $WorkoutProgressPeriodModelCopyWith<$Res>(_value.week, (value) {
      return _then(_value.copyWith(week: value) as $Val);
    });
  }

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkoutProgressPeriodModelCopyWith<$Res> get month {
    return $WorkoutProgressPeriodModelCopyWith<$Res>(_value.month, (value) {
      return _then(_value.copyWith(month: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WorkoutProgressModelImplCopyWith<$Res>
    implements $WorkoutProgressModelCopyWith<$Res> {
  factory _$$WorkoutProgressModelImplCopyWith(_$WorkoutProgressModelImpl value,
          $Res Function(_$WorkoutProgressModelImpl) then) =
      __$$WorkoutProgressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String date,
      WorkoutProgressPeriodModel day,
      WorkoutProgressPeriodModel week,
      WorkoutProgressPeriodModel month,
      int totalScheduled,
      int totalCompleted,
      int totalPending,
      int missed});

  @override
  $WorkoutProgressPeriodModelCopyWith<$Res> get day;
  @override
  $WorkoutProgressPeriodModelCopyWith<$Res> get week;
  @override
  $WorkoutProgressPeriodModelCopyWith<$Res> get month;
}

/// @nodoc
class __$$WorkoutProgressModelImplCopyWithImpl<$Res>
    extends _$WorkoutProgressModelCopyWithImpl<$Res, _$WorkoutProgressModelImpl>
    implements _$$WorkoutProgressModelImplCopyWith<$Res> {
  __$$WorkoutProgressModelImplCopyWithImpl(_$WorkoutProgressModelImpl _value,
      $Res Function(_$WorkoutProgressModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? day = null,
    Object? week = null,
    Object? month = null,
    Object? totalScheduled = null,
    Object? totalCompleted = null,
    Object? totalPending = null,
    Object? missed = null,
  }) {
    return _then(_$WorkoutProgressModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressPeriodModel,
      week: null == week
          ? _value.week
          : week // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressPeriodModel,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressPeriodModel,
      totalScheduled: null == totalScheduled
          ? _value.totalScheduled
          : totalScheduled // ignore: cast_nullable_to_non_nullable
              as int,
      totalCompleted: null == totalCompleted
          ? _value.totalCompleted
          : totalCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalPending: null == totalPending
          ? _value.totalPending
          : totalPending // ignore: cast_nullable_to_non_nullable
              as int,
      missed: null == missed
          ? _value.missed
          : missed // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutProgressModelImpl implements _WorkoutProgressModel {
  const _$WorkoutProgressModelImpl(
      {required this.date,
      required this.day,
      required this.week,
      required this.month,
      this.totalScheduled = 0,
      this.totalCompleted = 0,
      this.totalPending = 0,
      this.missed = 0});

  factory _$WorkoutProgressModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutProgressModelImplFromJson(json);

  @override
  final String date;
  @override
  final WorkoutProgressPeriodModel day;
  @override
  final WorkoutProgressPeriodModel week;
  @override
  final WorkoutProgressPeriodModel month;
  @override
  @JsonKey()
  final int totalScheduled;
  @override
  @JsonKey()
  final int totalCompleted;
  @override
  @JsonKey()
  final int totalPending;
  @override
  @JsonKey()
  final int missed;

  @override
  String toString() {
    return 'WorkoutProgressModel(date: $date, day: $day, week: $week, month: $month, totalScheduled: $totalScheduled, totalCompleted: $totalCompleted, totalPending: $totalPending, missed: $missed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutProgressModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.week, week) || other.week == week) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.totalScheduled, totalScheduled) ||
                other.totalScheduled == totalScheduled) &&
            (identical(other.totalCompleted, totalCompleted) ||
                other.totalCompleted == totalCompleted) &&
            (identical(other.totalPending, totalPending) ||
                other.totalPending == totalPending) &&
            (identical(other.missed, missed) || other.missed == missed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, day, week, month,
      totalScheduled, totalCompleted, totalPending, missed);

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutProgressModelImplCopyWith<_$WorkoutProgressModelImpl>
      get copyWith =>
          __$$WorkoutProgressModelImplCopyWithImpl<_$WorkoutProgressModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutProgressModelImplToJson(
      this,
    );
  }
}

abstract class _WorkoutProgressModel implements WorkoutProgressModel {
  const factory _WorkoutProgressModel(
      {required final String date,
      required final WorkoutProgressPeriodModel day,
      required final WorkoutProgressPeriodModel week,
      required final WorkoutProgressPeriodModel month,
      final int totalScheduled,
      final int totalCompleted,
      final int totalPending,
      final int missed}) = _$WorkoutProgressModelImpl;

  factory _WorkoutProgressModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutProgressModelImpl.fromJson;

  @override
  String get date;
  @override
  WorkoutProgressPeriodModel get day;
  @override
  WorkoutProgressPeriodModel get week;
  @override
  WorkoutProgressPeriodModel get month;
  @override
  int get totalScheduled;
  @override
  int get totalCompleted;
  @override
  int get totalPending;
  @override
  int get missed;

  /// Create a copy of WorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutProgressModelImplCopyWith<_$WorkoutProgressModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
