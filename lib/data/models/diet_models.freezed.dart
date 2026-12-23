// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diet_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DietMealModel _$DietMealModelFromJson(Map<String, dynamic> json) {
  return _DietMealModel.fromJson(json);
}

/// @nodoc
mixin _$DietMealModel {
  int? get mealId => throw _privateConstructorUsedError;
  int get dayNumber => throw _privateConstructorUsedError;
  String get mealType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _textOrNull)
  String? get mealTime => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _text)
  String get items => throw _privateConstructorUsedError;
  int? get calories => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _textOrNull)
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this DietMealModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DietMealModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DietMealModelCopyWith<DietMealModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DietMealModelCopyWith<$Res> {
  factory $DietMealModelCopyWith(
          DietMealModel value, $Res Function(DietMealModel) then) =
      _$DietMealModelCopyWithImpl<$Res, DietMealModel>;
  @useResult
  $Res call(
      {int? mealId,
      int dayNumber,
      String mealType,
      @JsonKey(fromJson: _textOrNull) String? mealTime,
      @JsonKey(fromJson: _text) String items,
      int? calories,
      @JsonKey(fromJson: _textOrNull) String? notes});
}

/// @nodoc
class _$DietMealModelCopyWithImpl<$Res, $Val extends DietMealModel>
    implements $DietMealModelCopyWith<$Res> {
  _$DietMealModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DietMealModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealId = freezed,
    Object? dayNumber = null,
    Object? mealType = null,
    Object? mealTime = freezed,
    Object? items = null,
    Object? calories = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      mealId: freezed == mealId
          ? _value.mealId
          : mealId // ignore: cast_nullable_to_non_nullable
              as int?,
      dayNumber: null == dayNumber
          ? _value.dayNumber
          : dayNumber // ignore: cast_nullable_to_non_nullable
              as int,
      mealType: null == mealType
          ? _value.mealType
          : mealType // ignore: cast_nullable_to_non_nullable
              as String,
      mealTime: freezed == mealTime
          ? _value.mealTime
          : mealTime // ignore: cast_nullable_to_non_nullable
              as String?,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as String,
      calories: freezed == calories
          ? _value.calories
          : calories // ignore: cast_nullable_to_non_nullable
              as int?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DietMealModelImplCopyWith<$Res>
    implements $DietMealModelCopyWith<$Res> {
  factory _$$DietMealModelImplCopyWith(
          _$DietMealModelImpl value, $Res Function(_$DietMealModelImpl) then) =
      __$$DietMealModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? mealId,
      int dayNumber,
      String mealType,
      @JsonKey(fromJson: _textOrNull) String? mealTime,
      @JsonKey(fromJson: _text) String items,
      int? calories,
      @JsonKey(fromJson: _textOrNull) String? notes});
}

/// @nodoc
class __$$DietMealModelImplCopyWithImpl<$Res>
    extends _$DietMealModelCopyWithImpl<$Res, _$DietMealModelImpl>
    implements _$$DietMealModelImplCopyWith<$Res> {
  __$$DietMealModelImplCopyWithImpl(
      _$DietMealModelImpl _value, $Res Function(_$DietMealModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DietMealModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mealId = freezed,
    Object? dayNumber = null,
    Object? mealType = null,
    Object? mealTime = freezed,
    Object? items = null,
    Object? calories = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$DietMealModelImpl(
      mealId: freezed == mealId
          ? _value.mealId
          : mealId // ignore: cast_nullable_to_non_nullable
              as int?,
      dayNumber: null == dayNumber
          ? _value.dayNumber
          : dayNumber // ignore: cast_nullable_to_non_nullable
              as int,
      mealType: null == mealType
          ? _value.mealType
          : mealType // ignore: cast_nullable_to_non_nullable
              as String,
      mealTime: freezed == mealTime
          ? _value.mealTime
          : mealTime // ignore: cast_nullable_to_non_nullable
              as String?,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as String,
      calories: freezed == calories
          ? _value.calories
          : calories // ignore: cast_nullable_to_non_nullable
              as int?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DietMealModelImpl implements _DietMealModel {
  const _$DietMealModelImpl(
      {this.mealId,
      this.dayNumber = 0,
      this.mealType = 'BREAKFAST',
      @JsonKey(fromJson: _textOrNull) this.mealTime,
      @JsonKey(fromJson: _text) this.items = '',
      this.calories,
      @JsonKey(fromJson: _textOrNull) this.notes});

  factory _$DietMealModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DietMealModelImplFromJson(json);

  @override
  final int? mealId;
  @override
  @JsonKey()
  final int dayNumber;
  @override
  @JsonKey()
  final String mealType;
  @override
  @JsonKey(fromJson: _textOrNull)
  final String? mealTime;
  @override
  @JsonKey(fromJson: _text)
  final String items;
  @override
  final int? calories;
  @override
  @JsonKey(fromJson: _textOrNull)
  final String? notes;

  @override
  String toString() {
    return 'DietMealModel(mealId: $mealId, dayNumber: $dayNumber, mealType: $mealType, mealTime: $mealTime, items: $items, calories: $calories, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DietMealModelImpl &&
            (identical(other.mealId, mealId) || other.mealId == mealId) &&
            (identical(other.dayNumber, dayNumber) ||
                other.dayNumber == dayNumber) &&
            (identical(other.mealType, mealType) ||
                other.mealType == mealType) &&
            (identical(other.mealTime, mealTime) ||
                other.mealTime == mealTime) &&
            (identical(other.items, items) || other.items == items) &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, mealId, dayNumber, mealType,
      mealTime, items, calories, notes);

  /// Create a copy of DietMealModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DietMealModelImplCopyWith<_$DietMealModelImpl> get copyWith =>
      __$$DietMealModelImplCopyWithImpl<_$DietMealModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DietMealModelImplToJson(
      this,
    );
  }
}

abstract class _DietMealModel implements DietMealModel {
  const factory _DietMealModel(
          {final int? mealId,
          final int dayNumber,
          final String mealType,
          @JsonKey(fromJson: _textOrNull) final String? mealTime,
          @JsonKey(fromJson: _text) final String items,
          final int? calories,
          @JsonKey(fromJson: _textOrNull) final String? notes}) =
      _$DietMealModelImpl;

  factory _DietMealModel.fromJson(Map<String, dynamic> json) =
      _$DietMealModelImpl.fromJson;

  @override
  int? get mealId;
  @override
  int get dayNumber;
  @override
  String get mealType;
  @override
  @JsonKey(fromJson: _textOrNull)
  String? get mealTime;
  @override
  @JsonKey(fromJson: _text)
  String get items;
  @override
  int? get calories;
  @override
  @JsonKey(fromJson: _textOrNull)
  String? get notes;

  /// Create a copy of DietMealModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DietMealModelImplCopyWith<_$DietMealModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DietPlanModel _$DietPlanModelFromJson(Map<String, dynamic> json) {
  return _DietPlanModel.fromJson(json);
}

/// @nodoc
mixin _$DietPlanModel {
  int? get dietPlanId => throw _privateConstructorUsedError;
  int get memberId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _text)
  String get memberName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _textOrNull)
  String? get trainerName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _text)
  String get title => throw _privateConstructorUsedError;
  String get planType => throw _privateConstructorUsedError;
  String get startDate => throw _privateConstructorUsedError;
  String? get endDate => throw _privateConstructorUsedError;
  int? get dailyCalories => throw _privateConstructorUsedError;
  double? get waterLiters => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _textOrNull)
  String? get notes => throw _privateConstructorUsedError;
  int? get todayDayNumber => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;
  List<DietMealModel> get meals => throw _privateConstructorUsedError;

  /// Serializes this DietPlanModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DietPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DietPlanModelCopyWith<DietPlanModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DietPlanModelCopyWith<$Res> {
  factory $DietPlanModelCopyWith(
          DietPlanModel value, $Res Function(DietPlanModel) then) =
      _$DietPlanModelCopyWithImpl<$Res, DietPlanModel>;
  @useResult
  $Res call(
      {int? dietPlanId,
      int memberId,
      @JsonKey(fromJson: _text) String memberName,
      @JsonKey(fromJson: _textOrNull) String? trainerName,
      @JsonKey(fromJson: _text) String title,
      String planType,
      String startDate,
      String? endDate,
      int? dailyCalories,
      double? waterLiters,
      @JsonKey(fromJson: _textOrNull) String? notes,
      int? todayDayNumber,
      String? updatedAt,
      List<DietMealModel> meals});
}

/// @nodoc
class _$DietPlanModelCopyWithImpl<$Res, $Val extends DietPlanModel>
    implements $DietPlanModelCopyWith<$Res> {
  _$DietPlanModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DietPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dietPlanId = freezed,
    Object? memberId = null,
    Object? memberName = null,
    Object? trainerName = freezed,
    Object? title = null,
    Object? planType = null,
    Object? startDate = null,
    Object? endDate = freezed,
    Object? dailyCalories = freezed,
    Object? waterLiters = freezed,
    Object? notes = freezed,
    Object? todayDayNumber = freezed,
    Object? updatedAt = freezed,
    Object? meals = null,
  }) {
    return _then(_value.copyWith(
      dietPlanId: freezed == dietPlanId
          ? _value.dietPlanId
          : dietPlanId // ignore: cast_nullable_to_non_nullable
              as int?,
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as int,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
      trainerName: freezed == trainerName
          ? _value.trainerName
          : trainerName // ignore: cast_nullable_to_non_nullable
              as String?,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      planType: null == planType
          ? _value.planType
          : planType // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyCalories: freezed == dailyCalories
          ? _value.dailyCalories
          : dailyCalories // ignore: cast_nullable_to_non_nullable
              as int?,
      waterLiters: freezed == waterLiters
          ? _value.waterLiters
          : waterLiters // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      todayDayNumber: freezed == todayDayNumber
          ? _value.todayDayNumber
          : todayDayNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      meals: null == meals
          ? _value.meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<DietMealModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DietPlanModelImplCopyWith<$Res>
    implements $DietPlanModelCopyWith<$Res> {
  factory _$$DietPlanModelImplCopyWith(
          _$DietPlanModelImpl value, $Res Function(_$DietPlanModelImpl) then) =
      __$$DietPlanModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? dietPlanId,
      int memberId,
      @JsonKey(fromJson: _text) String memberName,
      @JsonKey(fromJson: _textOrNull) String? trainerName,
      @JsonKey(fromJson: _text) String title,
      String planType,
      String startDate,
      String? endDate,
      int? dailyCalories,
      double? waterLiters,
      @JsonKey(fromJson: _textOrNull) String? notes,
      int? todayDayNumber,
      String? updatedAt,
      List<DietMealModel> meals});
}

/// @nodoc
class __$$DietPlanModelImplCopyWithImpl<$Res>
    extends _$DietPlanModelCopyWithImpl<$Res, _$DietPlanModelImpl>
    implements _$$DietPlanModelImplCopyWith<$Res> {
  __$$DietPlanModelImplCopyWithImpl(
      _$DietPlanModelImpl _value, $Res Function(_$DietPlanModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DietPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dietPlanId = freezed,
    Object? memberId = null,
    Object? memberName = null,
    Object? trainerName = freezed,
    Object? title = null,
    Object? planType = null,
    Object? startDate = null,
    Object? endDate = freezed,
    Object? dailyCalories = freezed,
    Object? waterLiters = freezed,
    Object? notes = freezed,
    Object? todayDayNumber = freezed,
    Object? updatedAt = freezed,
    Object? meals = null,
  }) {
    return _then(_$DietPlanModelImpl(
      dietPlanId: freezed == dietPlanId
          ? _value.dietPlanId
          : dietPlanId // ignore: cast_nullable_to_non_nullable
              as int?,
      memberId: null == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as int,
      memberName: null == memberName
          ? _value.memberName
          : memberName // ignore: cast_nullable_to_non_nullable
              as String,
      trainerName: freezed == trainerName
          ? _value.trainerName
          : trainerName // ignore: cast_nullable_to_non_nullable
              as String?,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      planType: null == planType
          ? _value.planType
          : planType // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyCalories: freezed == dailyCalories
          ? _value.dailyCalories
          : dailyCalories // ignore: cast_nullable_to_non_nullable
              as int?,
      waterLiters: freezed == waterLiters
          ? _value.waterLiters
          : waterLiters // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      todayDayNumber: freezed == todayDayNumber
          ? _value.todayDayNumber
          : todayDayNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      meals: null == meals
          ? _value._meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<DietMealModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DietPlanModelImpl implements _DietPlanModel {
  const _$DietPlanModelImpl(
      {this.dietPlanId,
      required this.memberId,
      @JsonKey(fromJson: _text) this.memberName = '',
      @JsonKey(fromJson: _textOrNull) this.trainerName,
      @JsonKey(fromJson: _text) this.title = '',
      this.planType = 'DAILY',
      required this.startDate,
      this.endDate,
      this.dailyCalories,
      this.waterLiters,
      @JsonKey(fromJson: _textOrNull) this.notes,
      this.todayDayNumber,
      this.updatedAt,
      final List<DietMealModel> meals = const []})
      : _meals = meals;

  factory _$DietPlanModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DietPlanModelImplFromJson(json);

  @override
  final int? dietPlanId;
  @override
  final int memberId;
  @override
  @JsonKey(fromJson: _text)
  final String memberName;
  @override
  @JsonKey(fromJson: _textOrNull)
  final String? trainerName;
  @override
  @JsonKey(fromJson: _text)
  final String title;
  @override
  @JsonKey()
  final String planType;
  @override
  final String startDate;
  @override
  final String? endDate;
  @override
  final int? dailyCalories;
  @override
  final double? waterLiters;
  @override
  @JsonKey(fromJson: _textOrNull)
  final String? notes;
  @override
  final int? todayDayNumber;
  @override
  final String? updatedAt;
  final List<DietMealModel> _meals;
  @override
  @JsonKey()
  List<DietMealModel> get meals {
    if (_meals is EqualUnmodifiableListView) return _meals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_meals);
  }

  @override
  String toString() {
    return 'DietPlanModel(dietPlanId: $dietPlanId, memberId: $memberId, memberName: $memberName, trainerName: $trainerName, title: $title, planType: $planType, startDate: $startDate, endDate: $endDate, dailyCalories: $dailyCalories, waterLiters: $waterLiters, notes: $notes, todayDayNumber: $todayDayNumber, updatedAt: $updatedAt, meals: $meals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DietPlanModelImpl &&
            (identical(other.dietPlanId, dietPlanId) ||
                other.dietPlanId == dietPlanId) &&
            (identical(other.memberId, memberId) ||
                other.memberId == memberId) &&
            (identical(other.memberName, memberName) ||
                other.memberName == memberName) &&
            (identical(other.trainerName, trainerName) ||
                other.trainerName == trainerName) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.planType, planType) ||
                other.planType == planType) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.dailyCalories, dailyCalories) ||
                other.dailyCalories == dailyCalories) &&
            (identical(other.waterLiters, waterLiters) ||
                other.waterLiters == waterLiters) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.todayDayNumber, todayDayNumber) ||
                other.todayDayNumber == todayDayNumber) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other._meals, _meals));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dietPlanId,
      memberId,
      memberName,
      trainerName,
      title,
      planType,
      startDate,
      endDate,
      dailyCalories,
      waterLiters,
      notes,
      todayDayNumber,
      updatedAt,
      const DeepCollectionEquality().hash(_meals));

  /// Create a copy of DietPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DietPlanModelImplCopyWith<_$DietPlanModelImpl> get copyWith =>
      __$$DietPlanModelImplCopyWithImpl<_$DietPlanModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DietPlanModelImplToJson(
      this,
    );
  }
}

abstract class _DietPlanModel implements DietPlanModel {
  const factory _DietPlanModel(
      {final int? dietPlanId,
      required final int memberId,
      @JsonKey(fromJson: _text) final String memberName,
      @JsonKey(fromJson: _textOrNull) final String? trainerName,
      @JsonKey(fromJson: _text) final String title,
      final String planType,
      required final String startDate,
      final String? endDate,
      final int? dailyCalories,
      final double? waterLiters,
      @JsonKey(fromJson: _textOrNull) final String? notes,
      final int? todayDayNumber,
      final String? updatedAt,
      final List<DietMealModel> meals}) = _$DietPlanModelImpl;

  factory _DietPlanModel.fromJson(Map<String, dynamic> json) =
      _$DietPlanModelImpl.fromJson;

  @override
  int? get dietPlanId;
  @override
  int get memberId;
  @override
  @JsonKey(fromJson: _text)
  String get memberName;
  @override
  @JsonKey(fromJson: _textOrNull)
  String? get trainerName;
  @override
  @JsonKey(fromJson: _text)
  String get title;
  @override
  String get planType;
  @override
  String get startDate;
  @override
  String? get endDate;
  @override
  int? get dailyCalories;
  @override
  double? get waterLiters;
  @override
  @JsonKey(fromJson: _textOrNull)
  String? get notes;
  @override
  int? get todayDayNumber;
  @override
  String? get updatedAt;
  @override
  List<DietMealModel> get meals;

  /// Create a copy of DietPlanModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DietPlanModelImplCopyWith<_$DietPlanModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DietDayModel _$DietDayModelFromJson(Map<String, dynamic> json) {
  return _DietDayModel.fromJson(json);
}

/// @nodoc
mixin _$DietDayModel {
  String get date => throw _privateConstructorUsedError;
  bool get hasPlan => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _textOrNull)
  String? get planTitle => throw _privateConstructorUsedError;
  String? get planType => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _textOrNull)
  String? get trainerName => throw _privateConstructorUsedError;
  int? get dailyCalories => throw _privateConstructorUsedError;
  double? get waterLiters => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _textOrNull)
  String? get notes => throw _privateConstructorUsedError;
  int get totalCalories => throw _privateConstructorUsedError;
  List<DietMealModel> get meals => throw _privateConstructorUsedError;

  /// Serializes this DietDayModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DietDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DietDayModelCopyWith<DietDayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DietDayModelCopyWith<$Res> {
  factory $DietDayModelCopyWith(
          DietDayModel value, $Res Function(DietDayModel) then) =
      _$DietDayModelCopyWithImpl<$Res, DietDayModel>;
  @useResult
  $Res call(
      {String date,
      bool hasPlan,
      @JsonKey(fromJson: _textOrNull) String? planTitle,
      String? planType,
      @JsonKey(fromJson: _textOrNull) String? trainerName,
      int? dailyCalories,
      double? waterLiters,
      @JsonKey(fromJson: _textOrNull) String? notes,
      int totalCalories,
      List<DietMealModel> meals});
}

/// @nodoc
class _$DietDayModelCopyWithImpl<$Res, $Val extends DietDayModel>
    implements $DietDayModelCopyWith<$Res> {
  _$DietDayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DietDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? planType = freezed,
    Object? trainerName = freezed,
    Object? dailyCalories = freezed,
    Object? waterLiters = freezed,
    Object? notes = freezed,
    Object? totalCalories = null,
    Object? meals = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      hasPlan: null == hasPlan
          ? _value.hasPlan
          : hasPlan // ignore: cast_nullable_to_non_nullable
              as bool,
      planTitle: freezed == planTitle
          ? _value.planTitle
          : planTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      planType: freezed == planType
          ? _value.planType
          : planType // ignore: cast_nullable_to_non_nullable
              as String?,
      trainerName: freezed == trainerName
          ? _value.trainerName
          : trainerName // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyCalories: freezed == dailyCalories
          ? _value.dailyCalories
          : dailyCalories // ignore: cast_nullable_to_non_nullable
              as int?,
      waterLiters: freezed == waterLiters
          ? _value.waterLiters
          : waterLiters // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      totalCalories: null == totalCalories
          ? _value.totalCalories
          : totalCalories // ignore: cast_nullable_to_non_nullable
              as int,
      meals: null == meals
          ? _value.meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<DietMealModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DietDayModelImplCopyWith<$Res>
    implements $DietDayModelCopyWith<$Res> {
  factory _$$DietDayModelImplCopyWith(
          _$DietDayModelImpl value, $Res Function(_$DietDayModelImpl) then) =
      __$$DietDayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String date,
      bool hasPlan,
      @JsonKey(fromJson: _textOrNull) String? planTitle,
      String? planType,
      @JsonKey(fromJson: _textOrNull) String? trainerName,
      int? dailyCalories,
      double? waterLiters,
      @JsonKey(fromJson: _textOrNull) String? notes,
      int totalCalories,
      List<DietMealModel> meals});
}

/// @nodoc
class __$$DietDayModelImplCopyWithImpl<$Res>
    extends _$DietDayModelCopyWithImpl<$Res, _$DietDayModelImpl>
    implements _$$DietDayModelImplCopyWith<$Res> {
  __$$DietDayModelImplCopyWithImpl(
      _$DietDayModelImpl _value, $Res Function(_$DietDayModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DietDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? hasPlan = null,
    Object? planTitle = freezed,
    Object? planType = freezed,
    Object? trainerName = freezed,
    Object? dailyCalories = freezed,
    Object? waterLiters = freezed,
    Object? notes = freezed,
    Object? totalCalories = null,
    Object? meals = null,
  }) {
    return _then(_$DietDayModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      hasPlan: null == hasPlan
          ? _value.hasPlan
          : hasPlan // ignore: cast_nullable_to_non_nullable
              as bool,
      planTitle: freezed == planTitle
          ? _value.planTitle
          : planTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      planType: freezed == planType
          ? _value.planType
          : planType // ignore: cast_nullable_to_non_nullable
              as String?,
      trainerName: freezed == trainerName
          ? _value.trainerName
          : trainerName // ignore: cast_nullable_to_non_nullable
              as String?,
      dailyCalories: freezed == dailyCalories
          ? _value.dailyCalories
          : dailyCalories // ignore: cast_nullable_to_non_nullable
              as int?,
      waterLiters: freezed == waterLiters
          ? _value.waterLiters
          : waterLiters // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      totalCalories: null == totalCalories
          ? _value.totalCalories
          : totalCalories // ignore: cast_nullable_to_non_nullable
              as int,
      meals: null == meals
          ? _value._meals
          : meals // ignore: cast_nullable_to_non_nullable
              as List<DietMealModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DietDayModelImpl implements _DietDayModel {
  const _$DietDayModelImpl(
      {required this.date,
      this.hasPlan = false,
      @JsonKey(fromJson: _textOrNull) this.planTitle,
      this.planType,
      @JsonKey(fromJson: _textOrNull) this.trainerName,
      this.dailyCalories,
      this.waterLiters,
      @JsonKey(fromJson: _textOrNull) this.notes,
      this.totalCalories = 0,
      final List<DietMealModel> meals = const []})
      : _meals = meals;

  factory _$DietDayModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DietDayModelImplFromJson(json);

  @override
  final String date;
  @override
  @JsonKey()
  final bool hasPlan;
  @override
  @JsonKey(fromJson: _textOrNull)
  final String? planTitle;
  @override
  final String? planType;
  @override
  @JsonKey(fromJson: _textOrNull)
  final String? trainerName;
  @override
  final int? dailyCalories;
  @override
  final double? waterLiters;
  @override
  @JsonKey(fromJson: _textOrNull)
  final String? notes;
  @override
  @JsonKey()
  final int totalCalories;
  final List<DietMealModel> _meals;
  @override
  @JsonKey()
  List<DietMealModel> get meals {
    if (_meals is EqualUnmodifiableListView) return _meals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_meals);
  }

  @override
  String toString() {
    return 'DietDayModel(date: $date, hasPlan: $hasPlan, planTitle: $planTitle, planType: $planType, trainerName: $trainerName, dailyCalories: $dailyCalories, waterLiters: $waterLiters, notes: $notes, totalCalories: $totalCalories, meals: $meals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DietDayModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.hasPlan, hasPlan) || other.hasPlan == hasPlan) &&
            (identical(other.planTitle, planTitle) ||
                other.planTitle == planTitle) &&
            (identical(other.planType, planType) ||
                other.planType == planType) &&
            (identical(other.trainerName, trainerName) ||
                other.trainerName == trainerName) &&
            (identical(other.dailyCalories, dailyCalories) ||
                other.dailyCalories == dailyCalories) &&
            (identical(other.waterLiters, waterLiters) ||
                other.waterLiters == waterLiters) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.totalCalories, totalCalories) ||
                other.totalCalories == totalCalories) &&
            const DeepCollectionEquality().equals(other._meals, _meals));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      date,
      hasPlan,
      planTitle,
      planType,
      trainerName,
      dailyCalories,
      waterLiters,
      notes,
      totalCalories,
      const DeepCollectionEquality().hash(_meals));

  /// Create a copy of DietDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DietDayModelImplCopyWith<_$DietDayModelImpl> get copyWith =>
      __$$DietDayModelImplCopyWithImpl<_$DietDayModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DietDayModelImplToJson(
      this,
    );
  }
}

abstract class _DietDayModel implements DietDayModel {
  const factory _DietDayModel(
      {required final String date,
      final bool hasPlan,
      @JsonKey(fromJson: _textOrNull) final String? planTitle,
      final String? planType,
      @JsonKey(fromJson: _textOrNull) final String? trainerName,
      final int? dailyCalories,
      final double? waterLiters,
      @JsonKey(fromJson: _textOrNull) final String? notes,
      final int totalCalories,
      final List<DietMealModel> meals}) = _$DietDayModelImpl;

  factory _DietDayModel.fromJson(Map<String, dynamic> json) =
      _$DietDayModelImpl.fromJson;

  @override
  String get date;
  @override
  bool get hasPlan;
  @override
  @JsonKey(fromJson: _textOrNull)
  String? get planTitle;
  @override
  String? get planType;
  @override
  @JsonKey(fromJson: _textOrNull)
  String? get trainerName;
  @override
  int? get dailyCalories;
  @override
  double? get waterLiters;
  @override
  @JsonKey(fromJson: _textOrNull)
  String? get notes;
  @override
  int get totalCalories;
  @override
  List<DietMealModel> get meals;

  /// Create a copy of DietDayModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DietDayModelImplCopyWith<_$DietDayModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
