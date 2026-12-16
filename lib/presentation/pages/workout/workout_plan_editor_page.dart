import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/workout_day_entity.dart';
import '../../../domain/entities/workout_exercise_entity.dart';
import '../../../domain/entities/workout_plan_entity.dart';
import '../../blocs/workout/workout_plan_editor_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/form_dialog.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../../core/l10n/app_strings.dart';

const _dayLabels = {
  'MONDAY': 'Monday',
  'TUESDAY': 'Tuesday',
  'WEDNESDAY': 'Wednesday',
  'THURSDAY': 'Thursday',
  'FRIDAY': 'Friday',
  'SATURDAY': 'Saturday',
  'SUNDAY': 'Sunday',
};
const _dayLabelsBn = {
  'MONDAY': 'সোমবার',
  'TUESDAY': 'মঙ্গলবার',
  'WEDNESDAY': 'বুধবার',
  'THURSDAY': 'বৃহস্পতিবার',
  'FRIDAY': 'শুক্রবার',
  'SATURDAY': 'শনিবার',
  'SUNDAY': 'রবিবার',
};

/// Trainer builds/edits one member's weekly workout plan: a day-of-week
/// accordion, each with a rest-day switch and an editable exercise list.
/// Needs a [WorkoutPlanEditorCubit] already loaded for [memberId].
class WorkoutPlanEditorPage extends StatelessWidget {
  final int memberId;
  final String memberName;
  const WorkoutPlanEditorPage(
      {super.key, required this.memberId, required this.memberName});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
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
                      AppStrings.t(
                          context, 'Workout Plan', 'ওয়ার্কআউট প্ল্যান'),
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
                const SizedBox(height: 4),
                Text(
                  memberName,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: palette.textMuted),
                ),
                const SizedBox(height: 20),
                BlocBuilder<WorkoutPlanEditorCubit, WorkoutPlanEditorState>(
                  builder: (context, state) {
                    return switch (state) {
                      WorkoutPlanEditorLoading() => const Padding(
                          padding: EdgeInsets.symmetric(vertical: 80),
                          child: Center(
                              child: CircularProgressIndicator(
                                  color: AppColors.purple)),
                        ),
                      WorkoutPlanEditorFailure(:final message) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 60),
                          child: Column(children: [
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
                                  .read<WorkoutPlanEditorCubit>()
                                  .load(
                                      memberId: memberId,
                                      memberName: memberName),
                              child: Text('Try again'.tr(context)),
                            ),
                          ]),
                        ),
                      WorkoutPlanEditorLoaded(:final plan) =>
                        _EditorForm(key: ValueKey(memberId), initialPlan: plan),
                    };
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EditorForm extends StatefulWidget {
  final WorkoutPlanEntity initialPlan;
  const _EditorForm({super.key, required this.initialPlan});

  @override
  State<_EditorForm> createState() => _EditorFormState();
}

class _EditorFormState extends State<_EditorForm> {
  late final TextEditingController _titleCtrl;
  late List<_DayFormState> _days;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.initialPlan.title);
    _days = widget.initialPlan.days.map(_DayFormState.from).toList();
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    for (final d in _days) {
      d.dispose();
    }
    super.dispose();
  }

  WorkoutPlanEntity _buildEntity() => WorkoutPlanEntity(
        planId: widget.initialPlan.planId,
        memberId: widget.initialPlan.memberId,
        memberName: widget.initialPlan.memberName,
        title: _titleCtrl.text,
        days: _days.map((d) => d.toEntity()).toList(),
      );

  Future<void> _save() async {
    final error =
        await context.read<WorkoutPlanEditorCubit>().save(_buildEntity());
    if (!mounted) return;
    showMessage(context, error ?? 'Workout plan saved.'.tr(context),
        error: error != null);
  }

  Future<void> _delete() async {
    final ok = await confirmAction(context,
        title: 'Remove workout plan?'.tr(context),
        message: AppStrings.t(
            context,
            'This member will no longer see a workout plan until you set a new one.',
            'আপনি নতুন প্ল্যান না দেওয়া পর্যন্ত এই মেম্বার কোনো ওয়ার্কআউট প্ল্যান দেখতে পাবে না।'));
    if (!ok || !mounted) return;
    final error =
        await context.read<WorkoutPlanEditorCubit>().deletePlanForMember();
    if (!mounted) return;
    showMessage(context, error ?? 'Workout plan removed.'.tr(context),
        error: error != null);
    if (error == null) {
      setState(() {
        _titleCtrl.text = 'Workout Plan';
        for (final d in _days) {
          d.resetToRestDay();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PLAN TITLE'.tr(context),
          style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: palette.label,
              letterSpacing: AppStrings.spacing(0.09)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _titleCtrl,
          decoration: InputDecoration(
            hintText: 'e.g. Strength Builder'.tr(context),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 20),
        for (var i = 0; i < _days.length; i++)
          _DayEditorCard(day: _days[i], onChanged: () => setState(() {})),
        const SizedBox(height: 8),
        BlocBuilder<WorkoutPlanEditorCubit, WorkoutPlanEditorState>(
          builder: (context, state) {
            final saving = state is WorkoutPlanEditorLoaded && state.saving;
            final hasPlan = widget.initialPlan.planId != null;
            return Column(children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: saving ? null : _save,
                  icon: saving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.save_rounded, size: 18),
                  label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('Save Plan'.tr(context))),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
              if (hasPlan) ...[
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: saving ? null : _delete,
                    icon: const Icon(Icons.delete_outline_rounded,
                        size: 18, color: AppColors.danger),
                    label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('Remove plan'.tr(context),
                          style: const TextStyle(color: AppColors.danger)),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.danger),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ]);
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ── Per-day editor ───────────────────────────────────────────────

class _DayFormState {
  final String dayOfWeek;
  bool restDay;
  final TextEditingController dayTitleCtrl;
  List<_ExerciseFormState> exercises;

  _DayFormState({
    required this.dayOfWeek,
    required this.restDay,
    required this.dayTitleCtrl,
    required this.exercises,
  });

  factory _DayFormState.from(WorkoutDayEntity d) => _DayFormState(
        dayOfWeek: d.dayOfWeek,
        restDay: d.restDay,
        dayTitleCtrl: TextEditingController(text: d.dayTitle ?? ''),
        exercises: d.exercises.map(_ExerciseFormState.from).toList(),
      );

  void resetToRestDay() {
    restDay = true;
    dayTitleCtrl.text = '';
    for (final e in exercises) {
      e.dispose();
    }
    exercises = [];
  }

  void dispose() {
    dayTitleCtrl.dispose();
    for (final e in exercises) {
      e.dispose();
    }
  }

  WorkoutDayEntity toEntity() => WorkoutDayEntity(
        dayOfWeek: dayOfWeek,
        restDay: restDay,
        dayTitle:
            dayTitleCtrl.text.trim().isEmpty ? null : dayTitleCtrl.text.trim(),
        exercises: exercises.map((e) => e.toEntity()).toList(),
      );
}

class _ExerciseFormState {
  final Key listKey = UniqueKey();
  final TextEditingController nameCtrl;
  final TextEditingController setsCtrl;
  final TextEditingController repsCtrl;
  final TextEditingController restCtrl;
  final TextEditingController notesCtrl;
  String? muscleGroup;

  _ExerciseFormState({
    required this.nameCtrl,
    required this.setsCtrl,
    required this.repsCtrl,
    required this.restCtrl,
    required this.notesCtrl,
    this.muscleGroup,
  });

  factory _ExerciseFormState.from(WorkoutExerciseEntity e) =>
      _ExerciseFormState(
        nameCtrl: TextEditingController(text: e.name),
        setsCtrl: TextEditingController(text: e.sets?.toString() ?? ''),
        repsCtrl: TextEditingController(text: e.reps ?? ''),
        restCtrl: TextEditingController(text: e.restSeconds?.toString() ?? ''),
        notesCtrl: TextEditingController(text: e.notes ?? ''),
        muscleGroup: e.muscleGroup,
      );

  factory _ExerciseFormState.blank() => _ExerciseFormState(
        nameCtrl: TextEditingController(),
        setsCtrl: TextEditingController(),
        repsCtrl: TextEditingController(),
        restCtrl: TextEditingController(),
        notesCtrl: TextEditingController(),
      );

  void dispose() {
    nameCtrl.dispose();
    setsCtrl.dispose();
    repsCtrl.dispose();
    restCtrl.dispose();
    notesCtrl.dispose();
  }

  WorkoutExerciseEntity toEntity() => WorkoutExerciseEntity(
        name: nameCtrl.text.trim(),
        muscleGroup: muscleGroup,
        sets: int.tryParse(setsCtrl.text.trim()),
        reps: repsCtrl.text.trim().isEmpty ? null : repsCtrl.text.trim(),
        restSeconds: int.tryParse(restCtrl.text.trim()),
        notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
      );
}

class _DayEditorCard extends StatelessWidget {
  final _DayFormState day;
  final VoidCallback onChanged;
  const _DayEditorCard({required this.day, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isBangla = AppStrings.of(context) == AppLanguage.bangla;
    final label = isBangla
        ? (_dayLabelsBn[day.dayOfWeek] ?? day.dayOfWeek)
        : (_dayLabels[day.dayOfWeek] ?? day.dayOfWeek);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.border),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: const Border(),
          initiallyExpanded: !day.restDay && day.exercises.isNotEmpty,
          title: Text(
            label,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: palette.textPrimary),
          ),
          subtitle: Text(
            day.restDay
                ? AppStrings.t(context, 'Rest day', 'বিশ্রামের দিন')
                : AppStrings.t(context, '${day.exercises.length} exercises',
                    '${day.exercises.length}টি exercise'),
            style: TextStyle(fontSize: 11, color: palette.textMuted),
          ),
          trailing: Switch(
            value: !day.restDay,
            activeThumbColor: AppColors.purple,
            onChanged: (active) {
              day.restDay = !active;
              onChanged();
            },
          ),
          children: day.restDay
              ? []
              : [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: day.dayTitleCtrl,
                          decoration: InputDecoration(
                            labelText: AppStrings.t(context,
                                'Day label (optional)', 'দিনের লেবেল (ঐচ্ছিক)'),
                            hintText: 'e.g. Push Day'.tr(context),
                            isDense: true,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                        const SizedBox(height: 12),
                        for (var i = 0; i < day.exercises.length; i++)
                          _ExerciseEditorRow(
                            key: day.exercises[i].listKey,
                            exercise: day.exercises[i],
                            onRemove: () {
                              day.exercises[i].dispose();
                              day.exercises.removeAt(i);
                              onChanged();
                            },
                          ),
                        const SizedBox(height: 4),
                        OutlinedButton.icon(
                          onPressed: () {
                            day.exercises.add(_ExerciseFormState.blank());
                            onChanged();
                          },
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('Add Exercise'.tr(context))),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.purple,
                            side: const BorderSide(color: AppColors.purple),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
        ),
      ),
    );
  }
}

class _ExerciseEditorRow extends StatelessWidget {
  final _ExerciseFormState exercise;
  final VoidCallback onRemove;
  const _ExerciseEditorRow(
      {super.key, required this.exercise, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    OutlineInputBorder border() =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(10));

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: palette.tintPurple.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: TextField(
                controller: exercise.nameCtrl,
                decoration: InputDecoration(
                  labelText: 'Exercise name'.tr(context),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close_rounded, color: AppColors.danger),
              onPressed: onRemove,
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
              child: TextField(
                controller: exercise.setsCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Sets'.tr(context),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: exercise.repsCtrl,
                decoration: InputDecoration(
                  labelText: 'Reps'.tr(context),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: exercise.restCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: AppStrings.t(context, 'Rest (s)', 'বিশ্রাম (সে)'),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                ),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          DropdownButtonFormField<String?>(
            initialValue: exercise.muscleGroup,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: 'Muscle group'.tr(context),
              isDense: true,
              border: border(),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surface,
            ),
            items: [
              DropdownMenuItem<String?>(
                  value: null, child: Text('None'.tr(context))),
              for (final g in MuscleGroupStyle.groups)
                DropdownMenuItem<String?>(
                  value: g,
                  child: Row(children: [
                    Icon(MuscleGroupStyle.iconFor(g),
                        size: 16, color: MuscleGroupStyle.colorFor(g)),
                    const SizedBox(width: 8),
                    Flexible(
                      child:
                          Text(g.tr(context), overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                ),
            ],
            onChanged: (v) => exercise.muscleGroup = v,
          ),
          const SizedBox(height: 8),
          TextField(
            controller: exercise.notesCtrl,
            decoration: InputDecoration(
              labelText: 'Notes (optional)'.tr(context),
              isDense: true,
              border: border(),
              filled: true,
              fillColor: Theme.of(context).colorScheme.surface,
            ),
          ),
        ],
      ),
    );
  }
}
