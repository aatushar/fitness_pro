// freezed copies @JsonKey onto the generated fields, which is where it applies.
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/bangla_text.dart';
import '../../domain/entities/diet_plan_entity.dart';
part 'diet_models.freezed.dart';
part 'diet_models.g.dart';

String _text(String value) => normalizeBangla(value);
String? _textOrNull(String? value) => normalizeBanglaOrNull(value);

@freezed
class DietMealModel with _$DietMealModel {
  const factory DietMealModel({
    int? mealId,
    @Default(0) int dayNumber,
    @Default('BREAKFAST') String mealType,
    @JsonKey(fromJson: _textOrNull) String? mealTime,
    @JsonKey(fromJson: _text) @Default('') String items,
    int? calories,
    @JsonKey(fromJson: _textOrNull) String? notes,
  }) = _DietMealModel;

  factory DietMealModel.fromJson(Map<String, dynamic> json) =>
      _$DietMealModelFromJson(json);
}

@freezed
class DietPlanModel with _$DietPlanModel {
  const factory DietPlanModel({
    int? dietPlanId,
    required int memberId,
    @JsonKey(fromJson: _text) @Default('') String memberName,
    @JsonKey(fromJson: _textOrNull) String? trainerName,
    @JsonKey(fromJson: _text) @Default('') String title,
    @Default('DAILY') String planType,
    required String startDate,
    String? endDate,
    int? dailyCalories,
    double? waterLiters,
    @JsonKey(fromJson: _textOrNull) String? notes,
    int? todayDayNumber,
    String? updatedAt,
    @Default([]) List<DietMealModel> meals,
  }) = _DietPlanModel;

  factory DietPlanModel.fromJson(Map<String, dynamic> json) =>
      _$DietPlanModelFromJson(json);
}

@freezed
class DietDayModel with _$DietDayModel {
  const factory DietDayModel({
    required String date,
    @Default(false) bool hasPlan,
    @JsonKey(fromJson: _textOrNull) String? planTitle,
    String? planType,
    @JsonKey(fromJson: _textOrNull) String? trainerName,
    int? dailyCalories,
    double? waterLiters,
    @JsonKey(fromJson: _textOrNull) String? notes,
    @Default(0) int totalCalories,
    @Default([]) List<DietMealModel> meals,
  }) = _DietDayModel;

  factory DietDayModel.fromJson(Map<String, dynamic> json) =>
      _$DietDayModelFromJson(json);
}

DateTime _date(String value) => DateTime.tryParse(value) ?? DateTime.now();

extension DietMealModelMapper on DietMealModel {
  DietMealEntity toEntity() => DietMealEntity(
        id: mealId,
        dayNumber: dayNumber,
        mealType: DietMealType.fromCode(mealType),
        mealTime: mealTime,
        items: items,
        calories: calories,
        notes: notes,
      );
}

extension DietPlanModelMapper on DietPlanModel {
  DietPlanEntity toEntity() => DietPlanEntity(
        id: dietPlanId,
        memberId: memberId,
        memberName: memberName,
        trainerName: trainerName,
        title: title,
        planType: DietPlanType.fromCode(planType),
        startDate: _date(startDate),
        endDate: endDate == null ? null : DateTime.tryParse(endDate!),
        dailyCalories: dailyCalories,
        waterLiters: waterLiters,
        notes: notes,
        todayDayNumber: todayDayNumber,
        updatedAt: updatedAt == null ? null : DateTime.tryParse(updatedAt!),
        meals: meals.map((m) => m.toEntity()).toList(),
      );
}

extension DietDayModelMapper on DietDayModel {
  DietDayEntity toEntity() => DietDayEntity(
        date: _date(date),
        hasPlan: hasPlan,
        planTitle: planTitle,
        planType: planType == null ? null : DietPlanType.fromCode(planType),
        trainerName: trainerName,
        dailyCalories: dailyCalories,
        waterLiters: waterLiters,
        notes: notes,
        totalCalories: totalCalories,
        meals: meals.map((m) => m.toEntity()).toList(),
      );
}

String _iso(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String? _blankToNull(String? s) =>
    (s == null || s.trim().isEmpty) ? null : s.trim();

/// The PUT body for `/api/trainer/diet-plans/{memberId}`.
Map<String, dynamic> saveDietPlanBody(DietPlanEntity plan) => {
      'title': plan.title.trim(),
      'planType': plan.planType.code,
      'startDate': _iso(plan.startDate),
      'endDate': plan.endDate == null ? null : _iso(plan.endDate!),
      'dailyCalories': plan.dailyCalories,
      'waterLiters': plan.waterLiters,
      'notes': _blankToNull(plan.notes),
      'meals': [
        for (final m in plan.meals)
          {
            'dayNumber': m.dayNumber,
            'mealType': m.mealType.code,
            'mealTime': _blankToNull(m.mealTime),
            'items': m.items.trim(),
            'calories': m.calories,
            'notes': _blankToNull(m.notes),
          },
      ],
    };
