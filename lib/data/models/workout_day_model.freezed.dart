// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_day_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkoutDayModel _$WorkoutDayModelFromJson(Map<String, dynamic> json) {
  return _WorkoutDayModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutDayModel {
  String get date => throw _privateConstructorUsedError;
  String? get dayOfWeek => throw _privateConstructorUsedError;
  bool get restDay => throw _privateConstructorUsedError;
  String? get dayTitle => throw _privateConstructorUsedError;
  bool get locked => throw _privateConstructorUsedError;
  int get completedCount => throw _privateConstructorUsedError;
  int get totalCount => throw _privateConstructorUsedError;
  List<WorkoutExerciseModel> get exercises =>
      throw _privateConstructorUsedError;

  /// Serializes this WorkoutDayModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutDayModelCopyWith<WorkoutDayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutDayModelCopyWith<$Res> {
  factory $WorkoutDayModelCopyWith(
          WorkoutDayModel value, $Res Function(WorkoutDayModel) then) =
      _$WorkoutDayModelCopyWithImpl<$Res, WorkoutDayModel>;
  @useResult
  $Res call(
      {String date,
      String? dayOfWeek,
      bool restDay,
      String? dayTitle,
      bool locked,
      int completedCount,
      int totalCount,
      List<WorkoutExerciseModel> exercises});
}

/// @nodoc
class _$WorkoutDayModelCopyWithImpl<$Res, $Val extends WorkoutDayModel>
    implements $WorkoutDayModelCopyWith<$Res> {
  _$WorkoutDayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? dayOfWeek = freezed,
    Object? restDay = null,
    Object? dayTitle = freezed,
    Object? locked = null,
    Object? completedCount = null,
    Object? totalCount = null,
    Object? exercises = null,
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
      restDay: null == restDay
          ? _value.restDay
          : restDay // ignore: cast_nullable_to_non_nullable
              as bool,
      dayTitle: freezed == dayTitle
          ? _value.dayTitle
          : dayTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      locked: null == locked
          ? _value.locked
          : locked // ignore: cast_nullable_to_non_nullable
              as bool,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      exercises: null == exercises
          ? _value.exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<WorkoutExerciseModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkoutDayModelImplCopyWith<$Res>
    implements $WorkoutDayModelCopyWith<$Res> {
  factory _$$WorkoutDayModelImplCopyWith(_$WorkoutDayModelImpl value,
          $Res Function(_$WorkoutDayModelImpl) then) =
      __$$WorkoutDayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String date,
      String? dayOfWeek,
      bool restDay,
      String? dayTitle,
      bool locked,
      int completedCount,
      int totalCount,
      List<WorkoutExerciseModel> exercises});
}

/// @nodoc
class __$$WorkoutDayModelImplCopyWithImpl<$Res>
    extends _$WorkoutDayModelCopyWithImpl<$Res, _$WorkoutDayModelImpl>
    implements _$$WorkoutDayModelImplCopyWith<$Res> {
  __$$WorkoutDayModelImplCopyWithImpl(
      _$WorkoutDayModelImpl _value, $Res Function(_$WorkoutDayModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkoutDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? dayOfWeek = freezed,
    Object? restDay = null,
    Object? dayTitle = freezed,
    Object? locked = null,
    Object? completedCount = null,
    Object? totalCount = null,
    Object? exercises = null,
  }) {
    return _then(_$WorkoutDayModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      dayOfWeek: freezed == dayOfWeek
          ? _value.dayOfWeek
          : dayOfWeek // ignore: cast_nullable_to_non_nullable
              as String?,
      restDay: null == restDay
          ? _value.restDay
          : restDay // ignore: cast_nullable_to_non_nullable
              as bool,
      dayTitle: freezed == dayTitle
          ? _value.dayTitle
          : dayTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      locked: null == locked
          ? _value.locked
          : locked // ignore: cast_nullable_to_non_nullable
              as bool,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      exercises: null == exercises
          ? _value._exercises
          : exercises // ignore: cast_nullable_to_non_nullable
              as List<WorkoutExerciseModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutDayModelImpl implements _WorkoutDayModel {
  const _$WorkoutDayModelImpl(
      {required this.date,
      this.dayOfWeek,
      this.restDay = false,
      this.dayTitle,
      this.locked = false,
      this.completedCount = 0,
      this.totalCount = 0,
      final List<WorkoutExerciseModel> exercises = const []})
      : _exercises = exercises;

  factory _$WorkoutDayModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutDayModelImplFromJson(json);

  @override
  final String date;
  @override
  final String? dayOfWeek;
  @override
  @JsonKey()
  final bool restDay;
  @override
  final String? dayTitle;
  @override
  @JsonKey()
  final bool locked;
  @override
  @JsonKey()
  final int completedCount;
  @override
  @JsonKey()
  final int totalCount;
  final List<WorkoutExerciseModel> _exercises;
  @override
  @JsonKey()
  List<WorkoutExerciseModel> get exercises {
    if (_exercises is EqualUnmodifiableListView) return _exercises;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exercises);
  }

  @override
  String toString() {
    return 'WorkoutDayModel(date: $date, dayOfWeek: $dayOfWeek, restDay: $restDay, dayTitle: $dayTitle, locked: $locked, completedCount: $completedCount, totalCount: $totalCount, exercises: $exercises)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutDayModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.dayOfWeek, dayOfWeek) ||
                other.dayOfWeek == dayOfWeek) &&
            (identical(other.restDay, restDay) || other.restDay == restDay) &&
            (identical(other.dayTitle, dayTitle) ||
                other.dayTitle == dayTitle) &&
            (identical(other.locked, locked) || other.locked == locked) &&
            (identical(other.completedCount, completedCount) ||
                other.completedCount == completedCount) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            const DeepCollectionEquality()
                .equals(other._exercises, _exercises));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      date,
      dayOfWeek,
      restDay,
      dayTitle,
      locked,
      completedCount,
      totalCount,
      const DeepCollectionEquality().hash(_exercises));

  /// Create a copy of WorkoutDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutDayModelImplCopyWith<_$WorkoutDayModelImpl> get copyWith =>
      __$$WorkoutDayModelImplCopyWithImpl<_$WorkoutDayModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutDayModelImplToJson(
      this,
    );
  }
}

abstract class _WorkoutDayModel implements WorkoutDayModel {
  const factory _WorkoutDayModel(
      {required final String date,
      final String? dayOfWeek,
      final bool restDay,
      final String? dayTitle,
      final bool locked,
      final int completedCount,
      final int totalCount,
      final List<WorkoutExerciseModel> exercises}) = _$WorkoutDayModelImpl;

  factory _WorkoutDayModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutDayModelImpl.fromJson;

  @override
  String get date;
  @override
  String? get dayOfWeek;
  @override
  bool get restDay;
  @override
  String? get dayTitle;
  @override
  bool get locked;
  @override
  int get completedCount;
  @override
  int get totalCount;
  @override
  List<WorkoutExerciseModel> get exercises;

  /// Create a copy of WorkoutDayModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutDayModelImplCopyWith<_$WorkoutDayModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
