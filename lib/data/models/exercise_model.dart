import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/l10n/server_text.dart';
import '../../domain/entities/exercise_entity.dart';

part 'exercise_model.freezed.dart';
part 'exercise_model.g.dart';

@freezed
class ExerciseModel with _$ExerciseModel {
  const factory ExerciseModel({
    required int id,
    required String name,
    required String muscleGroup,
    String? targetMuscles,
    String? equipment,
    String? description,
    @Default([]) List<String> instructions,
    @Default([]) List<String> safetyTips,
    String? youtubeUrl,
    String? youtubeVideoId,
    String? modelUrl,
    String? imageUrl,
    @Default(false) bool custom,
    @Default(false) bool editable,
  }) = _ExerciseModel;

  factory ExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$ExerciseModelFromJson(json);
}

extension ExerciseModelMapper on ExerciseModel {
  ExerciseEntity toEntity() => ExerciseEntity(
        id: id,
        name: serverTextRequired(name),
        muscleGroup: muscleGroup,
        targetMuscles: serverText(targetMuscles),
        equipment: serverText(equipment),
        description: serverText(description),
        instructions: instructions.map(serverTextRequired).toList(),
        safetyTips: safetyTips.map(serverTextRequired).toList(),
        youtubeUrl: youtubeUrl,
        youtubeVideoId: youtubeVideoId,
        modelUrl: modelUrl,
        imageUrl: imageUrl,
        custom: custom,
        editable: editable,
      );
}

extension ExerciseEntityMapper on ExerciseEntity {
  Map<String, dynamic> toRequestJson() => {
        'name': name,
        'muscleGroup': muscleGroup,
        'targetMuscles': targetMuscles,
        'equipment': equipment,
        'description': description,
        'instructions': instructions,
        'safetyTips': safetyTips,
        'youtubeUrl': youtubeUrl,
        'modelUrl': modelUrl,
        'imageUrl': imageUrl,
      };
}
