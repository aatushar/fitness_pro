import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Picks an icon/colour for an exercise's muscle group, purely client-side
/// (the server just stores free text) so a new group name never crashes —
/// it falls back to a generic dumbbell.
class MuscleGroupStyle {
  MuscleGroupStyle._();

  static const List<String> groups = [
    'Chest', 'Back', 'Legs', 'Shoulders', 'Arms', 'Core', 'Cardio', 'Full Body',
  ];

  static IconData iconFor(String? group) => switch (group) {
        'Chest' => Icons.fitness_center_rounded,
        'Back' => Icons.rowing_rounded,
        'Legs' => Icons.directions_walk_rounded,
        'Shoulders' => Icons.accessibility_new_rounded,
        'Arms' => Icons.sports_martial_arts_rounded,
        'Core' => Icons.self_improvement_rounded,
        'Cardio' => Icons.directions_run_rounded,
        'Full Body' => Icons.sports_gymnastics_rounded,
        _ => Icons.fitness_center_rounded,
      };

  static Color colorFor(String? group) => switch (group) {
        'Chest' => AppColors.danger,
        'Back' => AppColors.info,
        'Legs' => AppColors.success,
        'Shoulders' => AppColors.warning,
        'Arms' => AppColors.purpleDeep,
        'Core' => AppColors.purpleLight,
        'Cardio' => AppColors.purple,
        'Full Body' => AppColors.purpleDark,
        _ => AppColors.purple,
      };
}
