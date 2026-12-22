// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout_plan_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkoutPlanModel _$WorkoutPlanModelFromJson(Map<String, dynamic> json) {
  return _WorkoutPlanModel.fromJson(json);
}

/// @nodoc
mixin _$WorkoutPlanModel {
  int? get planId => throw _privateConstructorUsedError;
  int get memberId => throw _privateConstructorUsedError;
  String get memberName => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get startDate => throw _privateConstructorUsedError;
  String? get endDate => throw _privateConstructorUsedError;
  String? get today => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  List<WorkoutDayModel> get days => throw _privateConstructorUsedError;

  /// Serializes this WorkoutPlanModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkoutPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkoutPlanModelCopyWith<WorkoutPlanModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkoutPlanModelCopyWith<$Res> {
  factory $WorkoutPlanModelCopyWith(
          WorkoutPlanModel value, $Res Function(WorkoutPlanModel) then) =
      _$WorkoutPlanModelCopyWithImpl<$Res, WorkoutPlanModel>;
  @useResult
  $Res call(
      {int? planId,
      int memberId,
      String memberName,
      String title,
      String? startDate,
      String? endDate,
      String? today,
      String? createdAt,
      String? updatedAt,
      List<WorkoutDayModel> days});
}

/// @nodoc
class _$WorkoutPlanModelCopyWithImpl<$Res, $Val extends WorkoutPlanModel>
    implements $WorkoutPlanModelCopyWith<$Res> {
  _$WorkoutPlanModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkoutPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? planId = freezed,
    Object? memberId = null,
    Object? memberName = null,
    Object? title = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? today = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? days = null,
  }) {
    return _then(_value.copyWith(
      planId: freezed == planId
          ? _value.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as int?,
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as int,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      today: freezed == today
          ? _value.today
          : today // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      days: null == days
          ? _value.days
          : days // ignore: cast_nullable_to_non_nullable
              as List<WorkoutDayModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkoutPlanModelImplCopyWith<$Res>
    implements $WorkoutPlanModelCopyWith<$Res> {
  factory _$$WorkoutPlanModelImplCopyWith(_$WorkoutPlanModelImpl value,
          $Res Function(_$WorkoutPlanModelImpl) then) =
      __$$WorkoutPlanModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? planId,
      int memberId,
      String memberName,
      String title,
      String? startDate,
      String? endDate,
      String? today,
      String? createdAt,
      String? updatedAt,
      List<WorkoutDayModel> days});
}

/// @nodoc
class __$$WorkoutPlanModelImplCopyWithImpl<$Res>
    extends _$WorkoutPlanModelCopyWithImpl<$Res, _$WorkoutPlanModelImpl>
    implements _$$WorkoutPlanModelImplCopyWith<$Res> {
  __$$WorkoutPlanModelImplCopyWithImpl(_$WorkoutPlanModelImpl _value,
      $Res Function(_$WorkoutPlanModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkoutPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? planId = freezed,
    Object? memberId = null,
    Object? memberName = null,
    Object? title = null,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? today = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? days = null,
  }) {
    return _then(_$WorkoutPlanModelImpl(
      planId: freezed == planId
          ? _value.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as int?,
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as int,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      today: freezed == today
          ? _value.today
          : today // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      days: null == days
          ? _value._days
          : days // ignore: cast_nullable_to_non_nullable
              as List<WorkoutDayModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkoutPlanModelImpl implements _WorkoutPlanModel {
  const _$WorkoutPlanModelImpl(
      {this.planId,
      required this.memberId,
      required this.memberName,
      required this.title,
      this.startDate,
      this.endDate,
      this.today,
      this.createdAt,
      this.updatedAt,
      final List<WorkoutDayModel> days = const []})
      : _days = days;

  factory _$WorkoutPlanModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkoutPlanModelImplFromJson(json);

  @override
  final int? planId;
  @override
  final int memberId;
  @override
  final String memberName;
  @override
  final String title;
  @override
  final String? startDate;
  @override
  final String? endDate;
  @override
  final String? today;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  final List<WorkoutDayModel> _days;
  @override
  @JsonKey()
  List<WorkoutDayModel> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  @override
  String toString() {
    return 'WorkoutPlanModel(planId: $planId, memberId: $memberId, memberName: $memberName, title: $title, startDate: $startDate, endDate: $endDate, today: $today, createdAt: $createdAt, updatedAt: $updatedAt, days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkoutPlanModelImpl &&
            (identical(other.planId, planId) || other.planId == planId) &&
            (identical(other.memberId, memberId) ||
                other.memberId == memberId) &&
            (identical(other.memberName, memberName) ||
                other.memberName == memberName) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.today, today) || other.today == today) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      planId,
      memberId,
      memberName,
      title,
      startDate,
      endDate,
      today,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_days));

  /// Create a copy of WorkoutPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkoutPlanModelImplCopyWith<_$WorkoutPlanModelImpl> get copyWith =>
      __$$WorkoutPlanModelImplCopyWithImpl<_$WorkoutPlanModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkoutPlanModelImplToJson(
      this,
    );
  }
}

abstract class _WorkoutPlanModel implements WorkoutPlanModel {
  const factory _WorkoutPlanModel(
      {final int? planId,
      required final int memberId,
      required final String memberName,
      required final String title,
      final String? startDate,
      final String? endDate,
      final String? today,
      final String? createdAt,
      final String? updatedAt,
      final List<WorkoutDayModel> days}) = _$WorkoutPlanModelImpl;

  factory _WorkoutPlanModel.fromJson(Map<String, dynamic> json) =
      _$WorkoutPlanModelImpl.fromJson;

  @override
  int? get planId;
  @override
  int get memberId;
  @override
  String get memberName;
  @override
  String get title;
  @override
  String? get startDate;
  @override
  String? get endDate;
  @override
  String? get today;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;
  @override
  List<WorkoutDayModel> get days;

  /// Create a copy of WorkoutPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkoutPlanModelImplCopyWith<_$WorkoutPlanModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
