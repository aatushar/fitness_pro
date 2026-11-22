// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'initiate_payment_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InitiatePaymentRequestModel _$InitiatePaymentRequestModelFromJson(
    Map<String, dynamic> json) {
  return _InitiatePaymentRequestModel.fromJson(json);
}

/// @nodoc
mixin _$InitiatePaymentRequestModel {
  int get months => throw _privateConstructorUsedError;

  /// Serializes this InitiatePaymentRequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InitiatePaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InitiatePaymentRequestModelCopyWith<InitiatePaymentRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InitiatePaymentRequestModelCopyWith<$Res> {
  factory $InitiatePaymentRequestModelCopyWith(
          InitiatePaymentRequestModel value,
          $Res Function(InitiatePaymentRequestModel) then) =
      _$InitiatePaymentRequestModelCopyWithImpl<$Res,
          InitiatePaymentRequestModel>;
  @useResult
  $Res call({int months});
}

/// @nodoc
class _$InitiatePaymentRequestModelCopyWithImpl<$Res,
        $Val extends InitiatePaymentRequestModel>
    implements $InitiatePaymentRequestModelCopyWith<$Res> {
  _$InitiatePaymentRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InitiatePaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? months = null,
  }) {
    return _then(_value.copyWith(
      months: null == months
          ? _value.months
          : months // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InitiatePaymentRequestModelImplCopyWith<$Res>
    implements $InitiatePaymentRequestModelCopyWith<$Res> {
  factory _$$InitiatePaymentRequestModelImplCopyWith(
          _$InitiatePaymentRequestModelImpl value,
          $Res Function(_$InitiatePaymentRequestModelImpl) then) =
      __$$InitiatePaymentRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int months});
}

/// @nodoc
class __$$InitiatePaymentRequestModelImplCopyWithImpl<$Res>
    extends _$InitiatePaymentRequestModelCopyWithImpl<$Res,
        _$InitiatePaymentRequestModelImpl>
    implements _$$InitiatePaymentRequestModelImplCopyWith<$Res> {
  __$$InitiatePaymentRequestModelImplCopyWithImpl(
      _$InitiatePaymentRequestModelImpl _value,
      $Res Function(_$InitiatePaymentRequestModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of InitiatePaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? months = null,
  }) {
    return _then(_$InitiatePaymentRequestModelImpl(
      months: null == months
          ? _value.months
          : months // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InitiatePaymentRequestModelImpl
    implements _InitiatePaymentRequestModel {
  const _$InitiatePaymentRequestModelImpl({required this.months});

  factory _$InitiatePaymentRequestModelImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$InitiatePaymentRequestModelImplFromJson(json);

  @override
  final int months;

  @override
  String toString() {
    return 'InitiatePaymentRequestModel(months: $months)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitiatePaymentRequestModelImpl &&
            (identical(other.months, months) || other.months == months));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, months);

  /// Create a copy of InitiatePaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitiatePaymentRequestModelImplCopyWith<_$InitiatePaymentRequestModelImpl>
      get copyWith => __$$InitiatePaymentRequestModelImplCopyWithImpl<
          _$InitiatePaymentRequestModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InitiatePaymentRequestModelImplToJson(
      this,
    );
  }
}

abstract class _InitiatePaymentRequestModel
    implements InitiatePaymentRequestModel {
  const factory _InitiatePaymentRequestModel({required final int months}) =
      _$InitiatePaymentRequestModelImpl;

  factory _InitiatePaymentRequestModel.fromJson(Map<String, dynamic> json) =
      _$InitiatePaymentRequestModelImpl.fromJson;

  @override
  int get months;

  /// Create a copy of InitiatePaymentRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitiatePaymentRequestModelImplCopyWith<_$InitiatePaymentRequestModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
