// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_session_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CheckoutSessionModel _$CheckoutSessionModelFromJson(Map<String, dynamic> json) {
  return _CheckoutSessionModel.fromJson(json);
}

/// @nodoc
mixin _$CheckoutSessionModel {
  String get checkoutUrl => throw _privateConstructorUsedError;
  String get orderId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;

  /// Serializes this CheckoutSessionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CheckoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckoutSessionModelCopyWith<CheckoutSessionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckoutSessionModelCopyWith<$Res> {
  factory $CheckoutSessionModelCopyWith(CheckoutSessionModel value,
          $Res Function(CheckoutSessionModel) then) =
      _$CheckoutSessionModelCopyWithImpl<$Res, CheckoutSessionModel>;
  @useResult
  $Res call({String checkoutUrl, String orderId, double amount});
}

/// @nodoc
class _$CheckoutSessionModelCopyWithImpl<$Res,
        $Val extends CheckoutSessionModel>
    implements $CheckoutSessionModelCopyWith<$Res> {
  _$CheckoutSessionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? checkoutUrl = null,
    Object? orderId = null,
    Object? amount = null,
  }) {
    return _then(_value.copyWith(
      checkoutUrl: null == checkoutUrl
          ? _value.checkoutUrl
          : checkoutUrl // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckoutSessionModelImplCopyWith<$Res>
    implements $CheckoutSessionModelCopyWith<$Res> {
  factory _$$CheckoutSessionModelImplCopyWith(_$CheckoutSessionModelImpl value,
          $Res Function(_$CheckoutSessionModelImpl) then) =
      __$$CheckoutSessionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String checkoutUrl, String orderId, double amount});
}

/// @nodoc
class __$$CheckoutSessionModelImplCopyWithImpl<$Res>
    extends _$CheckoutSessionModelCopyWithImpl<$Res, _$CheckoutSessionModelImpl>
    implements _$$CheckoutSessionModelImplCopyWith<$Res> {
  __$$CheckoutSessionModelImplCopyWithImpl(_$CheckoutSessionModelImpl _value,
      $Res Function(_$CheckoutSessionModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CheckoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? checkoutUrl = null,
    Object? orderId = null,
    Object? amount = null,
  }) {
    return _then(_$CheckoutSessionModelImpl(
      checkoutUrl: null == checkoutUrl
          ? _value.checkoutUrl
          : checkoutUrl // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckoutSessionModelImpl implements _CheckoutSessionModel {
  const _$CheckoutSessionModelImpl(
      {required this.checkoutUrl, required this.orderId, required this.amount});

  factory _$CheckoutSessionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckoutSessionModelImplFromJson(json);

  @override
  final String checkoutUrl;
  @override
  final String orderId;
  @override
  final double amount;

  @override
  String toString() {
    return 'CheckoutSessionModel(checkoutUrl: $checkoutUrl, orderId: $orderId, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckoutSessionModelImpl &&
            (identical(other.checkoutUrl, checkoutUrl) ||
                other.checkoutUrl == checkoutUrl) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, checkoutUrl, orderId, amount);

  /// Create a copy of CheckoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckoutSessionModelImplCopyWith<_$CheckoutSessionModelImpl>
      get copyWith =>
          __$$CheckoutSessionModelImplCopyWithImpl<_$CheckoutSessionModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckoutSessionModelImplToJson(
      this,
    );
  }
}

abstract class _CheckoutSessionModel implements CheckoutSessionModel {
  const factory _CheckoutSessionModel(
      {required final String checkoutUrl,
      required final String orderId,
      required final double amount}) = _$CheckoutSessionModelImpl;

  factory _CheckoutSessionModel.fromJson(Map<String, dynamic> json) =
      _$CheckoutSessionModelImpl.fromJson;

  @override
  String get checkoutUrl;
  @override
  String get orderId;
  @override
  double get amount;

  /// Create a copy of CheckoutSessionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckoutSessionModelImplCopyWith<_$CheckoutSessionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
