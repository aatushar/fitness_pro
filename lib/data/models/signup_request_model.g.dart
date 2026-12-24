// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignupRequestModelImpl _$$SignupRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SignupRequestModelImpl(
      username: json['username'] as String,
      email: json['email'] as String?,
      phone: json['phone'] as String,
      dateOfBirth: json['dateOfBirth'] as String,
      password: json['password'] as String,
      role: (json['role'] as List<dynamic>).map((e) => e as String).toList(),
      gymsId: (json['gymsId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$SignupRequestModelImplToJson(
        _$SignupRequestModelImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      if (instance.email case final value?) 'email': value,
      'phone': instance.phone,
      'dateOfBirth': instance.dateOfBirth,
      'password': instance.password,
      'role': instance.role,
      if (instance.gymsId case final value?) 'gymsId': value,
    };
