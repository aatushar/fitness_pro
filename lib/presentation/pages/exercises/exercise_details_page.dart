import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import '../../../core/di/injection.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/exercise_entity.dart';
import '../../../domain/entities/workout_exercise_entity.dart';
import '../../blocs/exercise/exercise_details_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../../core/l10n/app_strings.dart';

/// One exercise's full details: description, instructions and safety tips,
/// plus a YouTube demonstration and/or 3D model when the exercise has them.
/// [scheduled] (when opened from a workout day) adds that day's sets/reps.
/// Pass either [exercise] (already in hand, e.g. from the library list) or
/// [exerciseId] (fetched fresh — a scheduled exercise only carries the id).
class ExerciseDetailsPage extends StatelessWidget {
  final ExerciseEntity? exercise;
  final int? exerciseId;
  final WorkoutExerciseEntity? scheduled;
  const ExerciseDetailsPage(
      {super.key, this.exercise, this.exerciseId, this.scheduled})
      : assert(exercise != null || exerciseId != null,
            'Pass exercise or exerciseId');

  @override
  Widget build(BuildContext context) {
    final known = exercise;
    if (known != null) {
      return _ExerciseDetailsView(exercise: known, scheduled: scheduled);
    }

    return BlocProvider(
      create: (_) => sl<ExerciseDetailsCubit>()..load(exerciseId!),
      child: Builder(builder: (context) {
        final palette = context.palette;
        return BlocBuilder<ExerciseDetailsCubit, ExerciseDetailsState>(
          builder: (context, state) => switch (state) {
            ExerciseDetailsLoading() => Scaffold(
                body: SafeArea(
                    child: Center(
                        child: CircularProgressIndicator(
                            color: AppColors.purple))),
              ),
            ExerciseDetailsFailure(:final message) => Scaffold(
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(children: [
                      Row(children: [const AppBackButton()]),
                      const SizedBox(height: 60),
                      Icon(Icons.cloud_off_rounded,
                          size: 44, color: palette.textMuted),
                      const SizedBox(height: 12),
                      Text(message,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 14, color: palette.textMuted)),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => context
                            .read<ExerciseDetailsCubit>()
                            .load(exerciseId!),
                        child: Text('Try again'.tr(context)),
                      ),
                    ]),
                  ),
                ),
              ),
            ExerciseDetailsLoaded(:final exercise) =>
              _ExerciseDetailsView(exercise: exercise, scheduled: scheduled),
          },
        );
      }),
    );
  }
}

enum _MediaTab { video, model }

class _ExerciseDetailsView extends StatefulWidget {
  final ExerciseEntity exercise;
  final WorkoutExerciseEntity? scheduled;
  const _ExerciseDetailsView({required this.exercise, this.scheduled});

  @override
  State<_ExerciseDetailsView> createState() => _ExerciseDetailsViewState();
}

class _ExerciseDetailsViewState extends State<_ExerciseDetailsView> {
  late _MediaTab _tab =
      widget.exercise.hasVideo ? _MediaTab.video : _MediaTab.model;
  YoutubePlayerController? _youtubeController;

  @override
  void initState() {
    super.initState();
    if (widget.exercise.hasVideo) {
      _youtubeController = YoutubePlayerController.fromVideoId(
        videoId: widget.exercise.youtubeVideoId!,
        autoPlay: false,
        params: const YoutubePlayerParams(
            showControls: true, showFullscreenButton: true),
      );
    }
  }

  @override
  void dispose() {
    _youtubeController?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final exercise = widget.exercise;
    final scheduled = widget.scheduled;
    final color = MuscleGroupStyle.colorFor(exercise.muscleGroup);

    final details = <String>[
      if (scheduled?.sets != null)
        AppStrings.t(
            context, '${scheduled!.sets} sets', '${scheduled.sets} সেট'),
      if (scheduled?.reps != null && scheduled!.reps!.isNotEmpty)
        AppStrings.t(
            context, '${scheduled.reps} reps', '${scheduled.reps} রেপ'),
      if (scheduled?.weightKg != null)
        AppStrings.t(context, '${_trimNum(scheduled!.weightKg!)} kg',
            '${_trimNum(scheduled.weightKg!)} কেজি'),
      if (scheduled?.durationSeconds != null)
        AppStrings.t(context, '${scheduled!.durationSeconds}s',
            '${scheduled.durationSeconds} সেকেন্ড'),
      if (scheduled?.restSeconds != null)
        AppStrings.t(context, 'Rest ${scheduled!.restSeconds}s',
            '${scheduled.restSeconds} সেকেন্ড বিশ্রাম'),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ResponsiveCenter(
            maxWidth: Breakpoints.formMaxWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const AppBackButton(),
                  Expanded(
                    child: Text(
                      'Exercise Details'.tr(context),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: palette.textPrimary,
                        letterSpacing: AppStrings.spacing(-0.3),
                      ),
                    ),
                  ),
                  const SizedBox(width: 38),
                ]),
                const SizedBox(height: 16),
                if (exercise.hasVideo || exercise.hasModel) ...[
                  if (exercise.hasVideo && exercise.hasModel)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(children: [
                        Expanded(
                            child: _MediaTabButton(
                          label: 'Video'.tr(context),
                          icon: Icons.play_circle_outline_rounded,
                          selected: _tab == _MediaTab.video,
                          onTap: () => setState(() => _tab = _MediaTab.video),
                        )),
                        const SizedBox(width: 8),
                        Expanded(
                            child: _MediaTabButton(
                          label: AppStrings.t(context, '3D View', '৩ডি ভিউ'),
                          icon: Icons.view_in_ar_rounded,
                          selected: _tab == _MediaTab.model,
                          onTap: () => setState(() => _tab = _MediaTab.model),
                        )),
                      ]),
                    ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child:
                          _tab == _MediaTab.video && _youtubeController != null
                              ? YoutubePlayer(controller: _youtubeController!)
                              : exercise.hasModel
                                  ? ModelViewer(
                                      src: exercise.modelUrl!,
                                      alt: exercise.name,
                                      autoRotate: true,
                                      cameraControls: true,
                                      backgroundColor:
                                          Theme.of(context).colorScheme.surface,
                                    )
                                  : _MediaFallback(exercise: exercise),
                    ),
                  ),
                ] else
                  _MediaFallback(exercise: exercise, bordered: true),
                const SizedBox(height: 16),
                Row(children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: color.withValues(
                          alpha: context.isDarkTheme ? 0.2 : 0.12),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(MuscleGroupStyle.iconFor(exercise.muscleGroup),
                        color: color, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exercise.name,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: palette.textPrimary),
                        ),
                        Text(
                          exercise.muscleGroup.tr(context),
                          style:
                              TextStyle(fontSize: 12, color: palette.textMuted),
                        ),
                      ],
                    ),
                  ),
                ]),
                if (details.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final d in details)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: palette.tintPurple,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(d,
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: palette.roleText)),
                      ),
                  ]),
                ],
                if (exercise.targetMuscles != null ||
                    exercise.equipment != null) ...[
                  const SizedBox(height: 16),
                  Row(children: [
                    if (exercise.targetMuscles != null)
                      Expanded(
                          child: _InfoBlock(
                              label: AppStrings.t(
                                  context, 'FOCUS AREA', 'লক্ষ্য অংশ'),
                              value: exercise.targetMuscles!)),
                    if (exercise.equipment != null)
                      Expanded(
                          child: _InfoBlock(
                              label: 'EQUIPMENT'.tr(context),
                              value: exercise.equipment!)),
                  ]),
                ],
                if (exercise.description != null) ...[
                  const SizedBox(height: 16),
                  Text(exercise.description!,
                      style:
                          TextStyle(fontSize: 13, color: palette.textPrimary)),
                ],
                if (exercise.instructions.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(
                    AppStrings.t(context, 'INSTRUCTIONS', 'নির্দেশনা'),
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: palette.label,
                        letterSpacing: AppStrings.spacing(0.09)),
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < exercise.instructions.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.digits('${i + 1}.'),
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.purple),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                                child: Text(exercise.instructions[i],
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: palette.textPrimary))),
                          ]),
                    ),
                ],
                if (exercise.safetyTips.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    AppStrings.t(context, 'SAFETY TIPS', 'সতর্কতা'),
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: palette.label,
                        letterSpacing: AppStrings.spacing(0.09)),
                  ),
                  const SizedBox(height: 8),
                  for (final tip in exercise.safetyTips)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.shield_outlined,
                                size: 16, color: AppColors.warning),
                            const SizedBox(width: 8),
                            Expanded(
                                child: Text(tip,
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: palette.textPrimary))),
                          ]),
                    ),
                ],
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _trimNum(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString();
}

class _MediaTabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _MediaTabButton(
      {required this.label,
      required this.icon,
      required this.selected,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color:
          selected ? AppColors.purple : Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon,
                size: 16, color: selected ? Colors.white : palette.textMuted),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : palette.textPrimary,
                )),
          ]),
        ),
      ),
    );
  }
}

class _MediaFallback extends StatelessWidget {
  final ExerciseEntity exercise;
  final bool bordered;
  const _MediaFallback({required this.exercise, this.bordered = false});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = MuscleGroupStyle.colorFor(exercise.muscleGroup);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36),
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDarkTheme ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(16),
        border: bordered ? Border.all(color: palette.border) : null,
      ),
      child: Column(children: [
        Icon(MuscleGroupStyle.iconFor(exercise.muscleGroup),
            size: 40, color: color),
        const SizedBox(height: 10),
        Text(
          AppStrings.t(context, 'No demonstration video or 3D model yet',
              'এখনো কোনো ভিডিও বা ৩ডি মডেল নেই'),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: palette.textMuted),
        ),
      ]),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String label;
  final String value;
  const _InfoBlock({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: palette.textMuted)),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: palette.textPrimary)),
        ],
      ),
    );
  }
}
