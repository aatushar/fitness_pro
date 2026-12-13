// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'week_workout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WeekWorkoutModel _$WeekWorkoutModelFromJson(Map<String, dynamic> json) {
  return _WeekWorkoutModel.fromJson(json);
}

/// @nodoc
mixin _$WeekWorkoutModel {
  bool get hasPlan => throw _privateConstructorUsedError;
  String? get planTitle => throw _privateConstructorUsedError;
  String get weekStart => throw _privateConstructorUsedError;
  String get weekEnd => throw _privateConstructorUsedError;
  List<DayWorkoutModel> get days => throw _privateConstructorUsedError;

  /// Serializes this WeekWorkoutModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeekWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeekWorkoutModelCopyWith<WeekWorkoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeekWorkoutModelCopyWith<$Res> {
  factory $WeekWorkoutModelCopyWith(
          WeekWorkoutModel value, $Res Function(WeekWorkoutModel) then) =
      _$WeekWorkoutModelCopyWithImpl<$Res, WeekWorkoutModel>;
  @useResult
  $Res call(
      {bool hasPlan,
      String? planTitle,
      String weekStart,
      String weekEnd,
      List<DayWorkoutModel> days});
}

/// @nodoc
class _$WeekWorkoutModelCopyWithImpl<$Res, $Val extends WeekWorkoutModel>
    implements $WeekWorkoutModelCopyWith<$Res> {
  _$WeekWorkoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeekWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? weekStart = null,
    Object? weekEnd = null,
    Object? days = null,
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
      weekStart: null == weekStart
          ? _value.weekStart
          : weekStart // ignore: cast_nullable_to_non_nullable
              as String,
      weekEnd: null == weekEnd
          ? _value.weekEnd
          : weekEnd // ignore: cast_nullable_to_non_nullable
              as String,
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as List<DayWorkoutModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WeekWorkoutModelImplCopyWith<$Res>
    implements $WeekWorkoutModelCopyWith<$Res> {
  factory _$$WeekWorkoutModelImplCopyWith(_$WeekWorkoutModelImpl value,
          $Res Function(_$WeekWorkoutModelImpl) then) =
      __$$WeekWorkoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool hasPlan,
      String? planTitle,
      String weekStart,
      String weekEnd,
      List<DayWorkoutModel> days});
}

/// @nodoc
class __$$WeekWorkoutModelImplCopyWithImpl<$Res>
    extends _$WeekWorkoutModelCopyWithImpl<$Res, _$WeekWorkoutModelImpl>
    implements _$$WeekWorkoutModelImplCopyWith<$Res> {
  __$$WeekWorkoutModelImplCopyWithImpl(_$WeekWorkoutModelImpl _value,
      $Res Function(_$WeekWorkoutModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WeekWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? weekStart = null,
    Object? weekEnd = null,
    Object? days = null,
  }) {
    return _then(_$WeekWorkoutModelImpl(
      hasPlan: null == hasPlan
          ? _value.hasPlan
          : hasPlan // ignore: cast_nullable_to_non_nullable
              as bool,
      planTitle: freezed == planTitle
          ? _value.planTitle
          : planTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      weekStart: null == weekStart
          ? _value.weekStart
          : weekStart // ignore: cast_nullable_to_non_nullable
              as String,
      weekEnd: null == weekEnd
          ? _value.weekEnd
          : weekEnd // ignore: cast_nullable_to_non_nullable
              as String,
      days: null == days
          ? _value._days
          : days // ignore: cast_nullable_to_non_nullable
              as List<DayWorkoutModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WeekWorkoutModelImpl implements _WeekWorkoutModel {
  const _$WeekWorkoutModelImpl(
      {this.hasPlan = false,
      this.planTitle,
      required this.weekStart,
      required this.weekEnd,
      final List<DayWorkoutModel> days = const []})
      : _days = days;

  factory _$WeekWorkoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeekWorkoutModelImplFromJson(json);

  @override
  @JsonKey()
  final bool hasPlan;
  @override
  final String? planTitle;
  @override
  final String weekStart;
  @override
  final String weekEnd;
  final List<DayWorkoutModel> _days;
  @override
  @JsonKey()
  List<DayWorkoutModel> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  @override
  String toString() {
    return 'WeekWorkoutModel(hasPlan: $hasPlan, planTitle: $planTitle, weekStart: $weekStart, weekEnd: $weekEnd, days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeekWorkoutModelImpl &&
            (identical(other.hasPlan, hasPlan) || other.hasPlan == hasPlan) &&
            (identical(other.planTitle, planTitle) ||
                other.planTitle == planTitle) &&
            (identical(other.weekStart, weekStart) ||
                other.weekStart == weekStart) &&
            (identical(other.weekEnd, weekEnd) || other.weekEnd == weekEnd) &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, hasPlan, planTitle, weekStart,
      weekEnd, const DeepCollectionEquality().hash(_days));

  /// Create a copy of WeekWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeekWorkoutModelImplCopyWith<_$WeekWorkoutModelImpl> get copyWith =>
      __$$WeekWorkoutModelImplCopyWithImpl<_$WeekWorkoutModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WeekWorkoutModelImplToJson(
      this,
    );
  }
}

abstract class _WeekWorkoutModel implements WeekWorkoutModel {
  const factory _WeekWorkoutModel(
      {final bool hasPlan,
      final String? planTitle,
      required final String weekStart,
      required final String weekEnd,
      final List<DayWorkoutModel> days}) = _$WeekWorkoutModelImpl;

  factory _WeekWorkoutModel.fromJson(Map<String, dynamic> json) =
      _$WeekWorkoutModelImpl.fromJson;

  @override
  bool get hasPlan;
  @override
  String? get planTitle;
  @override
  String get weekStart;
  @override
  String get weekEnd;
  @override
  List<DayWorkoutModel> get days;

  /// Create a copy of WeekWorkoutModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeekWorkoutModelImplCopyWith<_$WeekWorkoutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
