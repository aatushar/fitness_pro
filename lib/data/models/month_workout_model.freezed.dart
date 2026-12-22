// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_workout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MonthWorkoutModel _$MonthWorkoutModelFromJson(Map<String, dynamic> json) {
  return _MonthWorkoutModel.fromJson(json);
}

/// @nodoc
mixin _$MonthWorkoutModel {
  bool get hasPlan => throw _privateConstructorUsedError;
  String? get planTitle => throw _privateConstructorUsedError;
  String? get planStartDate => throw _privateConstructorUsedError;
  String? get planEndDate => throw _privateConstructorUsedError;
  String get month => throw _privateConstructorUsedError;
  String get monthStart => throw _privateConstructorUsedError;
  String get monthEnd => throw _privateConstructorUsedError;
  String get today => throw _privateConstructorUsedError;
  List<DayWorkoutModel> get days => throw _privateConstructorUsedError;
  WorkoutProgressModel get progress => throw _privateConstructorUsedError;

  /// Serializes this MonthWorkoutModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MonthWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MonthWorkoutModelCopyWith<MonthWorkoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthWorkoutModelCopyWith<$Res> {
  factory $MonthWorkoutModelCopyWith(
          MonthWorkoutModel value, $Res Function(MonthWorkoutModel) then) =
      _$MonthWorkoutModelCopyWithImpl<$Res, MonthWorkoutModel>;
  @useResult
  $Res call(
      {bool hasPlan,
      String? planTitle,
      String? planStartDate,
      String? planEndDate,
      String month,
      String monthStart,
      String monthEnd,
      String today,
      List<DayWorkoutModel> days,
      WorkoutProgressModel progress});

  $WorkoutProgressModelCopyWith<$Res> get progress;
}

/// @nodoc
class _$MonthWorkoutModelCopyWithImpl<$Res, $Val extends MonthWorkoutModel>
    implements $MonthWorkoutModelCopyWith<$Res> {
  _$MonthWorkoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MonthWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? planStartDate = freezed,
    Object? planEndDate = freezed,
    Object? month = null,
    Object? monthStart = null,
    Object? monthEnd = null,
    Object? today = null,
    Object? days = null,
    Object? progress = null,
  }) {
    return _then(_value.copyWith(
      hasPlan: null == hasPlan
          ? _value.hasPlan
          : hasPlan // ignore: cast_nullable_to_non_nullable
              as bool,
      planTitle: freezed == planTitle
          ? _value.planTitle
          : planTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      planStartDate: freezed == planStartDate
          ? _value.planStartDate
          : planStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      planEndDate: freezed == planEndDate
          ? _value.planEndDate
          : planEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as String,
      monthStart: null == monthStart
          ? _value.monthStart
          : monthStart // ignore: cast_nullable_to_non_nullable
              as String,
      monthEnd: null == monthEnd
          ? _value.monthEnd
          : monthEnd // ignore: cast_nullable_to_non_nullable
              as String,
      today: null == today
          ? _value.today
          : today // ignore: cast_nullable_to_non_nullable
              as String,
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as List<DayWorkoutModel>,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressModel,
    ) as $Val);
  }

  /// Create a copy of MonthWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkoutProgressModelCopyWith<$Res> get progress {
    return $WorkoutProgressModelCopyWith<$Res>(_value.progress, (value) {
      return _then(_value.copyWith(progress: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MonthWorkoutModelImplCopyWith<$Res>
    implements $MonthWorkoutModelCopyWith<$Res> {
  factory _$$MonthWorkoutModelImplCopyWith(_$MonthWorkoutModelImpl value,
          $Res Function(_$MonthWorkoutModelImpl) then) =
      __$$MonthWorkoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool hasPlan,
      String? planTitle,
      String? planStartDate,
      String? planEndDate,
      String month,
      String monthStart,
      String monthEnd,
      String today,
      List<DayWorkoutModel> days,
      WorkoutProgressModel progress});

  @override
  $WorkoutProgressModelCopyWith<$Res> get progress;
}

/// @nodoc
class __$$MonthWorkoutModelImplCopyWithImpl<$Res>
    extends _$MonthWorkoutModelCopyWithImpl<$Res, _$MonthWorkoutModelImpl>
    implements _$$MonthWorkoutModelImplCopyWith<$Res> {
  __$$MonthWorkoutModelImplCopyWithImpl(_$MonthWorkoutModelImpl _value,
      $Res Function(_$MonthWorkoutModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MonthWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? planStartDate = freezed,
    Object? planEndDate = freezed,
    Object? month = null,
    Object? monthStart = null,
    Object? monthEnd = null,
    Object? today = null,
    Object? days = null,
    Object? progress = null,
  }) {
    return _then(_$MonthWorkoutModelImpl(
      hasPlan: null == hasPlan
          ? _value.hasPlan
          : hasPlan // ignore: cast_nullable_to_non_nullable
              as bool,
      planTitle: freezed == planTitle
          ? _value.planTitle
          : planTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      planStartDate: freezed == planStartDate
          ? _value.planStartDate
          : planStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      planEndDate: freezed == planEndDate
          ? _value.planEndDate
          : planEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      month: null == month
          ? _value.month
          : month // ignore: cast_nullable_to_non_nullable
              as String,
      monthStart: null == monthStart
          ? _value.monthStart
          : monthStart // ignore: cast_nullable_to_non_nullable
              as String,
      monthEnd: null == monthEnd
          ? _value.monthEnd
          : monthEnd // ignore: cast_nullable_to_non_nullable
              as String,
      today: null == today
          ? _value.today
          : today // ignore: cast_nullable_to_non_nullable
              as String,
      days: null == days
          ? _value._days
          : days // ignore: cast_nullable_to_non_nullable
              as List<DayWorkoutModel>,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as WorkoutProgressModel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthWorkoutModelImpl implements _MonthWorkoutModel {
  const _$MonthWorkoutModelImpl(
      {this.hasPlan = false,
      this.planTitle,
      this.planStartDate,
      this.planEndDate,
      required this.month,
      required this.monthStart,
      required this.monthEnd,
      required this.today,
      final List<DayWorkoutModel> days = const [],
      required this.progress})
      : _days = days;

  factory _$MonthWorkoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthWorkoutModelImplFromJson(json);

  @override
  @JsonKey()
  final bool hasPlan;
  @override
  final String? planTitle;
  @override
  final String? planStartDate;
  @override
  final String? planEndDate;
  @override
  final String month;
  @override
  final String monthStart;
  @override
  final String monthEnd;
  @override
  final String today;
  final List<DayWorkoutModel> _days;
  @override
  @JsonKey()
  List<DayWorkoutModel> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  @override
  final WorkoutProgressModel progress;

  @override
  String toString() {
    return 'MonthWorkoutModel(hasPlan: $hasPlan, planTitle: $planTitle, planStartDate: $planStartDate, planEndDate: $planEndDate, month: $month, monthStart: $monthStart, monthEnd: $monthEnd, today: $today, days: $days, progress: $progress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthWorkoutModelImpl &&
            (identical(other.hasPlan, hasPlan) || other.hasPlan == hasPlan) &&
            (identical(other.planTitle, planTitle) ||
                other.planTitle == planTitle) &&
            (identical(other.planStartDate, planStartDate) ||
                other.planStartDate == planStartDate) &&
            (identical(other.planEndDate, planEndDate) ||
                other.planEndDate == planEndDate) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.monthStart, monthStart) ||
                other.monthStart == monthStart) &&
            (identical(other.monthEnd, monthEnd) ||
                other.monthEnd == monthEnd) &&
            (identical(other.today, today) || other.today == today) &&
            const DeepCollectionEquality().equals(other._days, _days) &&
            (identical(other.progress, progress) ||
                other.progress == progress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      hasPlan,
      planTitle,
      planStartDate,
      planEndDate,
      month,
      monthStart,
      monthEnd,
      today,
      const DeepCollectionEquality().hash(_days),
      progress);

  /// Create a copy of MonthWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthWorkoutModelImplCopyWith<_$MonthWorkoutModelImpl> get copyWith =>
      __$$MonthWorkoutModelImplCopyWithImpl<_$MonthWorkoutModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthWorkoutModelImplToJson(
      this,
    );
  }
}

abstract class _MonthWorkoutModel implements MonthWorkoutModel {
  const factory _MonthWorkoutModel(
      {final bool hasPlan,
      final String? planTitle,
      final String? planStartDate,
      final String? planEndDate,
      required final String month,
      required final String monthStart,
      required final String monthEnd,
      required final String today,
      final List<DayWorkoutModel> days,
      required final WorkoutProgressModel progress}) = _$MonthWorkoutModelImpl;

  factory _MonthWorkoutModel.fromJson(Map<String, dynamic> json) =
      _$MonthWorkoutModelImpl.fromJson;

  @override
  bool get hasPlan;
  @override
  String? get planTitle;
  @override
  String? get planStartDate;
  @override
  String? get planEndDate;
  @override
  String get month;
  @override
  String get monthStart;
  @override
  String get monthEnd;
  @override
  String get today;
  @override
  List<DayWorkoutModel> get days;
  @override
  WorkoutProgressModel get progress;

  /// Create a copy of MonthWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MonthWorkoutModelImplCopyWith<_$MonthWorkoutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
