// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'password_changed_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PasswordChangedModel _$PasswordChangedModelFromJson(Map<String, dynamic> json) {
  return _PasswordChangedModel.fromJson(json);
}

/// @nodoc
mixin _$PasswordChangedModel {
  String? get accessToken => throw _privateConstructorUsedError;
  String? get refreshToken => throw _privateConstructorUsedError;

  /// Serializes this PasswordChangedModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PasswordChangedModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PasswordChangedModelCopyWith<PasswordChangedModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PasswordChangedModelCopyWith<$Res> {
  factory $PasswordChangedModelCopyWith(PasswordChangedModel value,
          $Res Function(PasswordChangedModel) then) =
      _$PasswordChangedModelCopyWithImpl<$Res, PasswordChangedModel>;
  @useResult
  $Res call({String? accessToken, String? refreshToken});
}

/// @nodoc
class _$PasswordChangedModelCopyWithImpl<$Res,
        $Val extends PasswordChangedModel>
    implements $PasswordChangedModelCopyWith<$Res> {
  _$PasswordChangedModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PasswordChangedModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
  }) {
    return _then(_value.copyWith(
      accessToken: freezed == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PasswordChangedModelImplCopyWith<$Res>
    implements $PasswordChangedModelCopyWith<$Res> {
  factory _$$PasswordChangedModelImplCopyWith(_$PasswordChangedModelImpl value,
          $Res Function(_$PasswordChangedModelImpl) then) =
      __$$PasswordChangedModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? accessToken, String? refreshToken});
}

/// @nodoc
class __$$PasswordChangedModelImplCopyWithImpl<$Res>
    extends _$PasswordChangedModelCopyWithImpl<$Res, _$PasswordChangedModelImpl>
    implements _$$PasswordChangedModelImplCopyWith<$Res> {
  __$$PasswordChangedModelImplCopyWithImpl(_$PasswordChangedModelImpl _value,
      $Res Function(_$PasswordChangedModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of PasswordChangedModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
  }) {
    return _then(_$PasswordChangedModelImpl(
      accessToken: freezed == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PasswordChangedModelImpl implements _PasswordChangedModel {
  const _$PasswordChangedModelImpl({this.accessToken, this.refreshToken});

  factory _$PasswordChangedModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PasswordChangedModelImplFromJson(json);

  @override
  final String? accessToken;
  @override
  final String? refreshToken;

  @override
  String toString() {
    return 'PasswordChangedModel(accessToken: $accessToken, refreshToken: $refreshToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordChangedModelImpl &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accessToken, refreshToken);

  /// Create a copy of PasswordChangedModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordChangedModelImplCopyWith<_$PasswordChangedModelImpl>
      get copyWith =>
          __$$PasswordChangedModelImplCopyWithImpl<_$PasswordChangedModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PasswordChangedModelImplToJson(
      this,
    );
  }
}

abstract class _PasswordChangedModel implements PasswordChangedModel {
  const factory _PasswordChangedModel(
      {final String? accessToken,
      final String? refreshToken}) = _$PasswordChangedModelImpl;

  factory _PasswordChangedModel.fromJson(Map<String, dynamic> json) =
      _$PasswordChangedModelImpl.fromJson;

  @override
  String? get accessToken;
  @override
  String? get refreshToken;

  /// Create a copy of PasswordChangedModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PasswordChangedModelImplCopyWith<_$PasswordChangedModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
