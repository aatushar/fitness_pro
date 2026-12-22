// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day_workout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DayWorkoutModel _$DayWorkoutModelFromJson(Map<String, dynamic> json) {
  return _DayWorkoutModel.fromJson(json);
}

/// @nodoc
mixin _$DayWorkoutModel {
  String get date => throw _privateConstructorUsedError;
  String? get dayOfWeek => throw _privateConstructorUsedError;
  bool get hasPlan => throw _privateConstructorUsedError;
  bool get restDay => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get dayTitle => throw _privateConstructorUsedError;
  List<WorkoutExerciseModel> get exercises =>
      throw _privateConstructorUsedError;
  int get completedCount => throw _privateConstructorUsedError;
  int get totalCount => throw _privateConstructorUsedError;
  int get progressPercent => throw _privateConstructorUsedError;

  /// Serializes this DayWorkoutModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DayWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DayWorkoutModelCopyWith<DayWorkoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DayWorkoutModelCopyWith<$Res> {
  factory $DayWorkoutModelCopyWith(
          DayWorkoutModel value, $Res Function(DayWorkoutModel) then) =
      _$DayWorkoutModelCopyWithImpl<$Res, DayWorkoutModel>;
  @useResult
  $Res call(
      {String date,
      String? dayOfWeek,
      bool hasPlan,
      bool restDay,
      String? status,
      String? dayTitle,
      List<WorkoutExerciseModel> exercises,
      int completedCount,
      int totalCount,
      int progressPercent});
}

/// @nodoc
class _$DayWorkoutModelCopyWithImpl<$Res, $Val extends DayWorkoutModel>
    implements $DayWorkoutModelCopyWith<$Res> {
  _$DayWorkoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DayWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? dayOfWeek = freezed,
    Object? hasPlan = null,
    Object? restDay = null,
    Object? status = freezed,
    Object? dayTitle = freezed,
    Object? exercises = null,
    Object? completedCount = null,
    Object? totalCount = null,
    Object? progressPercent = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      dayOfWeek: freezed == dayOfWeek
          ? _value.dayOfWeek
          : dayOfWeek // ignore: cast_nullable_to_non_nullable
              as String?,
      hasPlan: null == hasPlan
          ? _value.hasPlan
          : hasPlan // ignore: cast_nullable_to_non_nullable
              as bool,
      restDay: null == restDay
          ? _value.restDay
          : restDay // ignore: cast_nullable_to_non_nullable
              as bool,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      dayTitle: freezed == dayTitle
          ? _value.dayTitle
          : dayTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      exercises: null == exercises
          ? _value.exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<WorkoutExerciseModel>,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      progressPercent: null == progressPercent
          ? _value.progressPercent
          : progressPercent // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DayWorkoutModelImplCopyWith<$Res>
    implements $DayWorkoutModelCopyWith<$Res> {
  factory _$$DayWorkoutModelImplCopyWith(_$DayWorkoutModelImpl value,
          $Res Function(_$DayWorkoutModelImpl) then) =
      __$$DayWorkoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String date,
      String? dayOfWeek,
      bool hasPlan,
      bool restDay,
      String? status,
      String? dayTitle,
      List<WorkoutExerciseModel> exercises,
      int completedCount,
      int totalCount,
      int progressPercent});
}

/// @nodoc
class __$$DayWorkoutModelImplCopyWithImpl<$Res>
    extends _$DayWorkoutModelCopyWithImpl<$Res, _$DayWorkoutModelImpl>
    implements _$$DayWorkoutModelImplCopyWith<$Res> {
  __$$DayWorkoutModelImplCopyWithImpl(
      _$DayWorkoutModelImpl _value, $Res Function(_$DayWorkoutModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DayWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? dayOfWeek = freezed,
    Object? hasPlan = null,
    Object? restDay = null,
    Object? status = freezed,
    Object? dayTitle = freezed,
    Object? exercises = null,
    Object? completedCount = null,
    Object? totalCount = null,
    Object? progressPercent = null,
  }) {
    return _then(_$DayWorkoutModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      dayOfWeek: freezed == dayOfWeek
          ? _value.dayOfWeek
          : dayOfWeek // ignore: cast_nullable_to_non_nullable
              as String?,
      hasPlan: null == hasPlan
          ? _value.hasPlan
          : hasPlan // ignore: cast_nullable_to_non_nullable
              as bool,
      restDay: null == restDay
          ? _value.restDay
          : restDay // ignore: cast_nullable_to_non_nullable
              as bool,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      dayTitle: freezed == dayTitle
          ? _value.dayTitle
          : dayTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      exercises: null == exercises
          ? _value._exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<WorkoutExerciseModel>,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      progressPercent: null == progressPercent
          ? _value.progressPercent
          : progressPercent // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DayWorkoutModelImpl implements _DayWorkoutModel {
  const _$DayWorkoutModelImpl(
      {required this.date,
      this.dayOfWeek,
      this.hasPlan = false,
      this.restDay = false,
      this.status,
      this.dayTitle,
      final List<WorkoutExerciseModel> exercises = const [],
      this.completedCount = 0,
      this.totalCount = 0,
      this.progressPercent = 0})
      : _exercises = exercises;

  factory _$DayWorkoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DayWorkoutModelImplFromJson(json);

  @override
  final String date;
  @override
  final String? dayOfWeek;
  @override
  @JsonKey()
  final bool hasPlan;
  @override
  @JsonKey()
  final bool restDay;
  @override
  final String? status;
  @override
  final String? dayTitle;
  final List<WorkoutExerciseModel> _exercises;
  @override
  @JsonKey()
  List<WorkoutExerciseModel> get exercises {
    if (_exercises is EqualUnmodifiableListView) return _exercises;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercises);
  }

  @override
  @JsonKey()
  final int completedCount;
  @override
  @JsonKey()
  final int totalCount;
  @override
  @JsonKey()
  final int progressPercent;

  @override
  String toString() {
    return 'DayWorkoutModel(date: $date, dayOfWeek: $dayOfWeek, hasPlan: $hasPlan, restDay: $restDay, status: $status, dayTitle: $dayTitle, exercises: $exercises, completedCount: $completedCount, totalCount: $totalCount, progressPercent: $progressPercent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DayWorkoutModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.hasPlan, hasPlan) || other.hasPlan == hasPlan) &&
            (identical(other.restDay, restDay) || other.restDay == restDay) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.dayTitle, dayTitle) ||
                other.dayTitle == dayTitle) &&
            const DeepCollectionEquality()
                .equals(other._exercises, _exercises) &&
            (identical(other.completedCount, completedCount) ||
                other.completedCount == completedCount) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.progressPercent, progressPercent) ||
                other.progressPercent == progressPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      date,
      dayOfWeek,
      hasPlan,
      restDay,
      status,
      dayTitle,
      const DeepCollectionEquality().hash(_exercises),
      completedCount,
      totalCount,
      progressPercent);

  /// Create a copy of DayWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DayWorkoutModelImplCopyWith<_$DayWorkoutModelImpl> get copyWith =>
      __$$DayWorkoutModelImplCopyWithImpl<_$DayWorkoutModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DayWorkoutModelImplToJson(
      this,
    );
  }
}

abstract class _DayWorkoutModel implements DayWorkoutModel {
  const factory _DayWorkoutModel(
      {required final String date,
      final String? dayOfWeek,
      final bool hasPlan,
      final bool restDay,
      final String? status,
      final String? dayTitle,
      final List<WorkoutExerciseModel> exercises,
      final int completedCount,
      final int totalCount,
      final int progressPercent}) = _$DayWorkoutModelImpl;

  factory _DayWorkoutModel.fromJson(Map<String, dynamic> json) =
      _$DayWorkoutModelImpl.fromJson;

  @override
  String get date;
  @override
  String? get dayOfWeek;
  @override
  bool get hasPlan;
  @override
  bool get restDay;
  @override
  String? get status;
  @override
  String? get dayTitle;
  @override
  List<WorkoutExerciseModel> get exercises;
  @override
  int get completedCount;
  @override
  int get totalCount;
  @override
  int get progressPercent;

  /// Create a copy of DayWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DayWorkoutModelImplCopyWith<_$DayWorkoutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
