// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diet_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DietMealModelImpl _$$DietMealModelImplFromJson(Map<String, dynamic> json) =>
    _$DietMealModelImpl(
      mealId: (json['mealId'] as num?)?.toInt(),
      dayNumber: (json['dayNumber'] as num?)?.toInt() ?? 0,
      mealType: json['mealType'] as String? ?? 'BREAKFAST',
      mealTime: _textOrNull(json['mealTime'] as String?),
      items: json['items'] == null ? '' : _text(json['items'] as String),
      calories: (json['calories'] as num?)?.toInt(),
      notes: _textOrNull(json['notes'] as String?),
    );

Map<String, dynamic> _$$DietMealModelImplToJson(_$DietMealModelImpl instance) =>
    <String, dynamic>{
      'mealId': instance.mealId,
      'dayNumber': instance.dayNumber,
      'mealType': instance.mealType,
      'mealTime': instance.mealTime,
      'items': instance.items,
      'calories': instance.calories,
      'notes': instance.notes,
    };

_$DietPlanModelImpl _$$DietPlanModelImplFromJson(Map<String, dynamic> json) =>
    _$DietPlanModelImpl(
      dietPlanId: (json['dietPlanId'] as num?)?.toInt(),
      memberId: (json['memberId'] as num).toInt(),
      memberName:
          json['memberName'] == null ? '' : _text(json['memberName'] as String),
      trainerName: _textOrNull(json['trainerName'] as String?),
      title: json['title'] == null ? '' : _text(json['title'] as String),
      planType: json['planType'] as String? ?? 'DAILY',
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String?,
      dailyCalories: (json['dailyCalories'] as num?)?.toInt(),
      waterLiters: (json['waterLiters'] as num?)?.toDouble(),
      notes: _textOrNull(json['notes'] as String?),
      todayDayNumber: (json['todayDayNumber'] as num?)?.toInt(),
      updatedAt: json['updatedAt'] as String?,
      meals: (json['meals'] as List<dynamic>?)
              ?.map((e) => DietMealModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$DietPlanModelImplToJson(_$DietPlanModelImpl instance) =>
    <String, dynamic>{
      'dietPlanId': instance.dietPlanId,
      'memberId': instance.memberId,
      'memberName': instance.memberName,
      'trainerName': instance.trainerName,
      'title': instance.title,
      'planType': instance.planType,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'dailyCalories': instance.dailyCalories,
      'waterLiters': instance.waterLiters,
      'notes': instance.notes,
      'todayDayNumber': instance.todayDayNumber,
      'updatedAt': instance.updatedAt,
      'meals': instance.meals,
    };

_$DietDayModelImpl _$$DietDayModelImplFromJson(Map<String, dynamic> json) =>
    _$DietDayModelImpl(
      date: json['date'] as String,
      hasPlan: json['hasPlan'] as bool? ?? false,
      planTitle: _textOrNull(json['planTitle'] as String?),
      planType: json['planType'] as String?,
      trainerName: _textOrNull(json['trainerName'] as String?),
      dailyCalories: (json['dailyCalories'] as num?)?.toInt(),
      waterLiters: (json['waterLiters'] as num?)?.toDouble(),
      notes: _textOrNull(json['notes'] as String?),
      totalCalories: (json['totalCalories'] as num?)?.toInt() ?? 0,
      meals: (json['meals'] as List<dynamic>?)
              ?.map((e) => DietMealModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$DietDayModelImplToJson(_$DietDayModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'hasPlan': instance.hasPlan,
      'planTitle': instance.planTitle,
      'planType': instance.planType,
      'trainerName': instance.trainerName,
      'dailyCalories': instance.dailyCalories,
      'waterLiters': instance.waterLiters,
      'notes': instance.notes,
      'totalCalories': instance.totalCalories,
      'meals': instance.meals,
    };
