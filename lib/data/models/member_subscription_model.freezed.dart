// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_subscription_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MemberSubscriptionModel _$MemberSubscriptionModelFromJson(
    Map<String, dynamic> json) {
  return _MemberSubscriptionModel.fromJson(json);
}

/// @nodoc
mixin _$MemberSubscriptionModel {
  int get userId => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;

  /// Empty when the member gave no email (it is optional).
  String get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get endDate => throw _privateConstructorUsedError;
  String? get expiresAt => throw _privateConstructorUsedError;
  int get daysLeft => throw _privateConstructorUsedError;
  double? get lastAmount => throw _privateConstructorUsedError;

  /// Serializes this MemberSubscriptionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MemberSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MemberSubscriptionModelCopyWith<MemberSubscriptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberSubscriptionModelCopyWith<$Res> {
  factory $MemberSubscriptionModelCopyWith(MemberSubscriptionModel value,
          $Res Function(MemberSubscriptionModel) then) =
      _$MemberSubscriptionModelCopyWithImpl<$Res, MemberSubscriptionModel>;
  @useResult
  $Res call(
      {int userId,
      String username,
      String email,
      String? phone,
      String status,
      String? endDate,
      String? expiresAt,
      int daysLeft,
      double? lastAmount});
}

/// @nodoc
class _$MemberSubscriptionModelCopyWithImpl<$Res,
        $Val extends MemberSubscriptionModel>
    implements $MemberSubscriptionModelCopyWith<$Res> {
  _$MemberSubscriptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MemberSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? username = null,
    Object? email = null,
    Object? phone = freezed,
    Object? status = null,
    Object? endDate = freezed,
    Object? expiresAt = freezed,
    Object? daysLeft = null,
    Object? lastAmount = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      daysLeft: null == daysLeft
          ? _value.daysLeft
          : daysLeft // ignore: cast_nullable_to_non_nullable
              as int,
      lastAmount: freezed == lastAmount
          ? _value.lastAmount
          : lastAmount // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MemberSubscriptionModelImplCopyWith<$Res>
    implements $MemberSubscriptionModelCopyWith<$Res> {
  factory _$$MemberSubscriptionModelImplCopyWith(
          _$MemberSubscriptionModelImpl value,
          $Res Function(_$MemberSubscriptionModelImpl) then) =
      __$$MemberSubscriptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int userId,
      String username,
      String email,
      String? phone,
      String status,
      String? endDate,
      String? expiresAt,
      int daysLeft,
      double? lastAmount});
}

/// @nodoc
class __$$MemberSubscriptionModelImplCopyWithImpl<$Res>
    extends _$MemberSubscriptionModelCopyWithImpl<$Res,
        _$MemberSubscriptionModelImpl>
    implements _$$MemberSubscriptionModelImplCopyWith<$Res> {
  __$$MemberSubscriptionModelImplCopyWithImpl(
      _$MemberSubscriptionModelImpl _value,
      $Res Function(_$MemberSubscriptionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of MemberSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? username = null,
    Object? email = null,
    Object? phone = freezed,
    Object? status = null,
    Object? endDate = freezed,
    Object? expiresAt = freezed,
    Object? daysLeft = null,
    Object? lastAmount = freezed,
  }) {
    return _then(_$MemberSubscriptionModelImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      daysLeft: null == daysLeft
          ? _value.daysLeft
          : daysLeft // ignore: cast_nullable_to_non_nullable
              as int,
      lastAmount: freezed == lastAmount
          ? _value.lastAmount
          : lastAmount // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MemberSubscriptionModelImpl implements _MemberSubscriptionModel {
  const _$MemberSubscriptionModelImpl(
      {required this.userId,
      required this.username,
      this.email = '',
      this.phone,
      required this.status,
      this.endDate,
      this.expiresAt,
      this.daysLeft = 0,
      this.lastAmount});

  factory _$MemberSubscriptionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$MemberSubscriptionModelImplFromJson(json);

  @override
  final int userId;
  @override
  final String username;

  /// Empty when the member gave no email (it is optional).
  @override
  @JsonKey()
  final String email;
  @override
  final String? phone;
  @override
  final String status;
  @override
  final String? endDate;
  @override
  final String? expiresAt;
  @override
  @JsonKey()
  final int daysLeft;
  @override
  final double? lastAmount;

  @override
  String toString() {
    return 'MemberSubscriptionModel(userId: $userId, username: $username, email: $email, phone: $phone, status: $status, endDate: $endDate, expiresAt: $expiresAt, daysLeft: $daysLeft, lastAmount: $lastAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MemberSubscriptionModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.daysLeft, daysLeft) ||
                other.daysLeft == daysLeft) &&
            (identical(other.lastAmount, lastAmount) ||
                other.lastAmount == lastAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userId, username, email, phone,
      status, endDate, expiresAt, daysLeft, lastAmount);

  /// Create a copy of MemberSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MemberSubscriptionModelImplCopyWith<_$MemberSubscriptionModelImpl>
      get copyWith => __$$MemberSubscriptionModelImplCopyWithImpl<
          _$MemberSubscriptionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MemberSubscriptionModelImplToJson(
      this,
    );
  }
}

abstract class _MemberSubscriptionModel implements MemberSubscriptionModel {
  const factory _MemberSubscriptionModel(
      {required final int userId,
      required final String username,
      final String email,
      final String? phone,
      required final String status,
      final String? endDate,
      final String? expiresAt,
      final int daysLeft,
      final double? lastAmount}) = _$MemberSubscriptionModelImpl;

  factory _MemberSubscriptionModel.fromJson(Map<String, dynamic> json) =
      _$MemberSubscriptionModelImpl.fromJson;

  @override
  int get userId;
  @override
  String get username;

  /// Empty when the member gave no email (it is optional).
  @override
  String get email;
  @override
  String? get phone;
  @override
  String get status;
  @override
  String? get endDate;
  @override
  String? get expiresAt;
  @override
  int get daysLeft;
  @override
  double? get lastAmount;

  /// Create a copy of MemberSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MemberSubscriptionModelImplCopyWith<_$MemberSubscriptionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
