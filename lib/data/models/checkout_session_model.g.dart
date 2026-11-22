// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckoutSessionModelImpl _$$CheckoutSessionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CheckoutSessionModelImpl(
      checkoutUrl: json['checkoutUrl'] as String,
      orderId: json['orderId'] as String,
      amount: (json['amount'] as num).toDouble(),
    );

Map<String, dynamic> _$$CheckoutSessionModelImplToJson(
        _$CheckoutSessionModelImpl instance) =>
    <String, dynamic>{
      'checkoutUrl': instance.checkoutUrl,
      'orderId': instance.orderId,
      'amount': instance.amount,
    };
