// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ForgotPasswordRequestModelImpl _$$ForgotPasswordRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ForgotPasswordRequestModelImpl(
      phone: json['phone'] as String,
      dateOfBirth: json['dateOfBirth'] as String,
      newPassword: json['newPassword'] as String,
    );

Map<String, dynamic> _$$ForgotPasswordRequestModelImplToJson(
        _$ForgotPasswordRequestModelImpl instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'dateOfBirth': instance.dateOfBirth,
      'newPassword': instance.newPassword,
    };
