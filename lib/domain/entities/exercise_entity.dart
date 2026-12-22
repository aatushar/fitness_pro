/// One movement in the exercise library (built-in or a gym's own).
class ExerciseEntity {
  final int id;
  final String name;
  final String muscleGroup;
  final String? targetMuscles;
  final String? equipment;
  final String? description;
  final List<String> instructions;
  final List<String> safetyTips;
  final String? youtubeUrl;
  final String? youtubeVideoId;
  final String? modelUrl;
  final String? imageUrl;
  final bool custom;
  final bool editable;

  const ExerciseEntity({
    required this.id,
    required this.name,
    required this.muscleGroup,
    this.targetMuscles,
    this.equipment,
    this.description,
    this.instructions = const [],
    this.safetyTips = const [],
    this.youtubeUrl,
    this.youtubeVideoId,
    this.modelUrl,
    this.imageUrl,
    this.custom = false,
    this.editable = false,
  });

  bool get hasVideo => youtubeVideoId != null && youtubeVideoId!.isNotEmpty;
  bool get hasModel => modelUrl != null && modelUrl!.isNotEmpty;
}

/// Muscle groups the backend accepts, in display order.
const List<String> kMuscleGroups = [
  'Chest',
  'Back',
  'Legs',
  'Shoulders',
  'Arms',
  'Core',
  'Cardio',
  'Full Body',
];
