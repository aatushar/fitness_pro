// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_workout_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MemberWorkoutProgressModel _$MemberWorkoutProgressModelFromJson(
    Map<String, dynamic> json) {
  return _MemberWorkoutProgressModel.fromJson(json);
}

/// @nodoc
mixin _$MemberWorkoutProgressModel {
  int get memberId => throw _privateConstructorUsedError;
  String get memberName => throw _privateConstructorUsedError;
  bool get hasPlan => throw _privateConstructorUsedError;
  String? get planTitle => throw _privateConstructorUsedError;
  String? get planStartDate => throw _privateConstructorUsedError;
  String? get planEndDate => throw _privateConstructorUsedError;
  WorkoutProgressPeriodModel get month => throw _privateConstructorUsedError;
  int get missed => throw _privateConstructorUsedError;
  String? get lastCompletedAt => throw _privateConstructorUsedError;

  /// Serializes this MemberWorkoutProgressModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MemberWorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MemberWorkoutProgressModelCopyWith<MemberWorkoutProgressModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberWorkoutProgressModelCopyWith<$Res> {
  factory $MemberWorkoutProgressModelCopyWith(MemberWorkoutProgressModel value,
          $Res Function(MemberWorkoutProgressModel) then) =
      _$MemberWorkoutProgressModelCopyWithImpl<$Res,
          MemberWorkoutProgressModel>;
  @useResult
  $Res call(
      {int memberId,
      String memberName,
      bool hasPlan,
      String? planTitle,
      String? planStartDate,
      String? planEndDate,
      WorkoutProgressPeriodModel month,
      int missed,
      String? lastCompletedAt});

  $WorkoutProgressPeriodModelCopyWith<$Res> get month;
}

/// @nodoc
class _$MemberWorkoutProgressModelCopyWithImpl<$Res,
        $Val extends MemberWorkoutProgressModel>
    implements $MemberWorkoutProgressModelCopyWith<$Res> {
  _$MemberWorkoutProgressModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MemberWorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? memberId = null,
    Object? memberName = null,
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? planStartDate = freezed,
    Object? planEndDate = freezed,
    Object? month = null,
    Object? missed = null,
    Object? lastCompletedAt = freezed,
  }) {
    return _then(_value.copyWith(
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as int,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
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
              as WorkoutProgressPeriodModel,
      missed: null == missed
          ? _value.missed
          : missed // ignore: cast_nullable_to_non_nullable
              as int,
      lastCompletedAt: freezed == lastCompletedAt
          ? _value.lastCompletedAt
          : lastCompletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of MemberWorkoutProgressModel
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
abstract class _$$MemberWorkoutProgressModelImplCopyWith<$Res>
    implements $MemberWorkoutProgressModelCopyWith<$Res> {
  factory _$$MemberWorkoutProgressModelImplCopyWith(
          _$MemberWorkoutProgressModelImpl value,
          $Res Function(_$MemberWorkoutProgressModelImpl) then) =
      __$$MemberWorkoutProgressModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int memberId,
      String memberName,
      bool hasPlan,
      String? planTitle,
      String? planStartDate,
      String? planEndDate,
      WorkoutProgressPeriodModel month,
      int missed,
      String? lastCompletedAt});

  @override
  $WorkoutProgressPeriodModelCopyWith<$Res> get month;
}

/// @nodoc
class __$$MemberWorkoutProgressModelImplCopyWithImpl<$Res>
    extends _$MemberWorkoutProgressModelCopyWithImpl<$Res,
        _$MemberWorkoutProgressModelImpl>
    implements _$$MemberWorkoutProgressModelImplCopyWith<$Res> {
  __$$MemberWorkoutProgressModelImplCopyWithImpl(
      _$MemberWorkoutProgressModelImpl _value,
      $Res Function(_$MemberWorkoutProgressModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MemberWorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? memberId = null,
    Object? memberName = null,
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? planStartDate = freezed,
    Object? planEndDate = freezed,
    Object? month = null,
    Object? missed = null,
    Object? lastCompletedAt = freezed,
  }) {
    return _then(_$MemberWorkoutProgressModelImpl(
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as int,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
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
              as WorkoutProgressPeriodModel,
      missed: null == missed
          ? _value.missed
          : missed // ignore: cast_nullable_to_non_nullable
              as int,
      lastCompletedAt: freezed == lastCompletedAt
          ? _value.lastCompletedAt
          : lastCompletedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MemberWorkoutProgressModelImpl implements _MemberWorkoutProgressModel {
  const _$MemberWorkoutProgressModelImpl(
      {required this.memberId,
      required this.memberName,
      this.hasPlan = false,
      this.planTitle,
      this.planStartDate,
      this.planEndDate,
      required this.month,
      this.missed = 0,
      this.lastCompletedAt});

  factory _$MemberWorkoutProgressModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$MemberWorkoutProgressModelImplFromJson(json);

  @override
  final int memberId;
  @override
  final String memberName;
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
  final WorkoutProgressPeriodModel month;
  @override
  @JsonKey()
  final int missed;
  @override
  final String? lastCompletedAt;

  @override
  String toString() {
    return 'MemberWorkoutProgressModel(memberId: $memberId, memberName: $memberName, hasPlan: $hasPlan, planTitle: $planTitle, planStartDate: $planStartDate, planEndDate: $planEndDate, month: $month, missed: $missed, lastCompletedAt: $lastCompletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MemberWorkoutProgressModelImpl &&
            (identical(other.memberId, memberId) ||
                other.memberId == memberId) &&
            (identical(other.memberName, memberName) ||
                other.memberName == memberName) &&
            (identical(other.hasPlan, hasPlan) || other.hasPlan == hasPlan) &&
            (identical(other.planTitle, planTitle) ||
                other.planTitle == planTitle) &&
            (identical(other.planStartDate, planStartDate) ||
                other.planStartDate == planStartDate) &&
            (identical(other.planEndDate, planEndDate) ||
                other.planEndDate == planEndDate) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.missed, missed) || other.missed == missed) &&
            (identical(other.lastCompletedAt, lastCompletedAt) ||
                other.lastCompletedAt == lastCompletedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, memberId, memberName, hasPlan,
      planTitle, planStartDate, planEndDate, month, missed, lastCompletedAt);

  /// Create a copy of MemberWorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MemberWorkoutProgressModelImplCopyWith<_$MemberWorkoutProgressModelImpl>
      get copyWith => __$$MemberWorkoutProgressModelImplCopyWithImpl<
          _$MemberWorkoutProgressModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MemberWorkoutProgressModelImplToJson(
      this,
    );
  }
}

abstract class _MemberWorkoutProgressModel
    implements MemberWorkoutProgressModel {
  const factory _MemberWorkoutProgressModel(
      {required final int memberId,
      required final String memberName,
      final bool hasPlan,
      final String? planTitle,
      final String? planStartDate,
      final String? planEndDate,
      required final WorkoutProgressPeriodModel month,
      final int missed,
      final String? lastCompletedAt}) = _$MemberWorkoutProgressModelImpl;

  factory _MemberWorkoutProgressModel.fromJson(Map<String, dynamic> json) =
      _$MemberWorkoutProgressModelImpl.fromJson;

  @override
  int get memberId;
  @override
  String get memberName;
  @override
  bool get hasPlan;
  @override
  String? get planTitle;
  @override
  String? get planStartDate;
  @override
  String? get planEndDate;
  @override
  WorkoutProgressPeriodModel get month;
  @override
  int get missed;
  @override
  String? get lastCompletedAt;

  /// Create a copy of MemberWorkoutProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MemberWorkoutProgressModelImplCopyWith<_$MemberWorkoutProgressModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
