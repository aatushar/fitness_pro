import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/format/formatters.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/exercise_entity.dart';
import '../../../domain/entities/workout_day_entity.dart';
import '../../../domain/entities/workout_exercise_entity.dart';
import '../../../domain/entities/workout_plan_entity.dart';
import '../../blocs/workout/workout_plan_editor_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/form_dialog.dart';
import '../../widgets/workout/month_calendar.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../../core/l10n/app_strings.dart';

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
String _dateKey(DateTime d) => '${d.year}-${d.month}-${d.day}';

/// Trainer builds/edits one member's monthly workout schedule: pick a start
/// and end date, tap any date on the calendar, and fill in rest or exercises
/// for it. Needs a [WorkoutPlanEditorCubit] already loaded for [memberId].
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
                Text(memberName,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: palette.textMuted)),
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
                      WorkoutPlanEditorLoaded(:final plan) => _EditorForm(
                          key: ValueKey(plan.planId ?? -memberId),
                          initialPlan: plan),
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
  late DateTime _startDate;
  late DateTime _endDate;
  late DateTime _displayedMonth;
  late DateTime _selectedDate;
  late DateTime _today;
  final Map<String, _DayFormState> _dayForms = {};

  @override
  void initState() {
    super.initState();
    final plan = widget.initialPlan;
    _titleCtrl = TextEditingController(text: plan.title);
    _today = _dateOnly(plan.today ?? DateTime.now());
    _startDate = plan.startDate ?? _today;
    _endDate = plan.endDate ?? _today.add(const Duration(days: 27));
    for (final d in plan.days) {
      _dayForms[_dateKey(d.date)] = _DayFormState.from(d);
    }
    _selectedDate = _today.isBefore(_startDate)
        ? _startDate
        : (_today.isAfter(_endDate) ? _endDate : _today);
    _displayedMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    for (final d in _dayForms.values) {
      d.dispose();
    }
    super.dispose();
  }

  _DayFormState get _selectedForm => _dayForms.putIfAbsent(
      _dateKey(_selectedDate), () => _DayFormState.blank());

  bool get _selectedLocked => _selectedDate.isBefore(_today);

  Future<void> _pickRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: _today.subtract(const Duration(days: 365)),
      lastDate: _today.add(const Duration(days: 365)),
      initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
    );
    if (picked == null) return;
    setState(() {
      _startDate = _dateOnly(picked.start);
      _endDate = _dateOnly(picked.end);
      if (_selectedDate.isBefore(_startDate)) _selectedDate = _startDate;
      if (_selectedDate.isAfter(_endDate)) _selectedDate = _endDate;
      _displayedMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    });
  }

  Future<void> _addFromLibrary() async {
    final picked = await context.push<List<ExerciseEntity>>(
      AppRoutes.exercises,
      extra: {'selectionMode': true},
    );
    if (picked == null || picked.isEmpty || !mounted) return;
    setState(() {
      _selectedForm.restDay = false;
      for (final ex in picked) {
        _selectedForm.exercises.add(_ExerciseFormState.fromLibrary(ex));
      }
    });
  }

  WorkoutPlanEntity _buildPlan() {
    final days = <WorkoutDayEntity>[
      for (final entry in _dayForms.entries)
        if (entry.value.restDay || entry.value.exercises.isNotEmpty)
          entry.toDayEntity(),
    ];
    return widget.initialPlan.copyWith(
      title: _titleCtrl.text,
      startDate: _startDate,
      endDate: _endDate,
      days: days,
    );
  }

  Future<void> _save() async {
    final error =
        await context.read<WorkoutPlanEditorCubit>().save(_buildPlan());
    if (!mounted) return;
    showMessage(context, error ?? 'Workout plan saved.'.tr(context),
        error: error != null);
  }

  Future<void> _delete() async {
    final ok = await confirmAction(context,
        title: 'Remove workout plan?'.tr(context),
        message: AppStrings.t(
            context,
            'This ends the schedule today. Completed history is kept.',
            'এটি আজ থেকে শিডিউল বন্ধ করে দেবে। সম্পন্ন করা ইতিহাস ঠিকই থাকবে।'));
    if (!ok || !mounted) return;
    final error =
        await context.read<WorkoutPlanEditorCubit>().deletePlanForMember();
    if (!mounted) return;
    showMessage(context, error ?? 'Workout plan removed.'.tr(context),
        error: error != null);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final form = _selectedForm;
    final locked = _selectedLocked;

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
        const SizedBox(height: 14),
        InkWell(
          onTap: _pickRange,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: palette.border),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(children: [
              const Icon(Icons.date_range_rounded,
                  color: AppColors.purple, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${formatDate(_startDate)}  —  ${formatDate(_endDate)}',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: palette.textPrimary),
                ),
              ),
              Icon(Icons.edit_outlined, size: 16, color: palette.textMuted),
            ]),
          ),
        ),
        const SizedBox(height: 18),
        Row(children: [
          IconButton(
            onPressed: () => setState(() => _displayedMonth =
                DateTime(_displayedMonth.year, _displayedMonth.month - 1, 1)),
            icon: const Icon(Icons.chevron_left_rounded),
          ),
          Expanded(
            child: Text(
              _monthLabel(context, _displayedMonth),
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: palette.textPrimary),
            ),
          ),
          IconButton(
            onPressed: () => setState(() => _displayedMonth =
                DateTime(_displayedMonth.year, _displayedMonth.month + 1, 1)),
            icon: const Icon(Icons.chevron_right_rounded),
          ),
        ]),
        MonthCalendarGrid(
          month: _displayedMonth,
          today: _today,
          selectedDate: _selectedDate,
          onSelect: (d) => setState(() => _selectedDate = d),
          isOutOfRange: (d) => d.isBefore(_startDate) || d.isAfter(_endDate),
          dotColorFor: (d) {
            final f = _dayForms[_dateKey(d)];
            if (f == null) return null;
            if (f.restDay) return palette.textMuted;
            if (f.exercises.isNotEmpty) return AppColors.purple;
            return null;
          },
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: palette.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Text(
                    formatDate(_selectedDate),
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: palette.textPrimary),
                  ),
                ),
                if (locked)
                  _StatusChipText(
                      text: AppStrings.t(context, 'History', 'ইতিহাস'))
                else
                  Flexible(
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Flexible(
                        child: Text(
                          'Rest day'.tr(context),
                          overflow: TextOverflow.ellipsis,
                          style:
                              TextStyle(fontSize: 12, color: palette.textMuted),
                        ),
                      ),
                      Switch(
                        value: !form.restDay,
                        activeThumbColor: AppColors.purple,
                        onChanged: (active) =>
                            setState(() => form.restDay = !active),
                      ),
                    ]),
                  ),
              ]),
              if (locked)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    AppStrings.t(
                        context,
                        'This date is in the past and can\'t be edited.',
                        'এই তারিখ অতীতের, তাই এটি পরিবর্তন করা যাবে না।'),
                    style: TextStyle(fontSize: 12, color: palette.textMuted),
                  ),
                ),
              if (!locked && !form.restDay) ...[
                const SizedBox(height: 10),
                TextField(
                  controller: form.dayTitleCtrl,
                  decoration: InputDecoration(
                    labelText: AppStrings.t(context, 'Day label (optional)',
                        'দিনের লেবেল (ঐচ্ছিক)'),
                    hintText: 'e.g. Push Day'.tr(context),
                    isDense: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 12),
                for (var i = 0; i < form.exercises.length; i++)
                  _ExerciseEditorRow(
                    key: form.exercises[i].listKey,
                    exercise: form.exercises[i],
                    onRemove: () {
                      if (form.exercises[i].completed) {
                        showMessage(
                            context,
                            AppStrings.t(
                                context,
                                'Already completed; this can\'t be removed.',
                                'ইতিমধ্যে সম্পন্ন হয়েছে; এটি সরানো যাবে না।'),
                            error: true);
                        return;
                      }
                      setState(() {
                        form.exercises[i].dispose();
                        form.exercises.removeAt(i);
                      });
                    },
                  ),
                const SizedBox(height: 4),
                Row(children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _addFromLibrary,
                      icon: const Icon(Icons.fitness_center_rounded, size: 18),
                      label: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text('Add from library'.tr(context))),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.purple,
                        side: const BorderSide(color: AppColors.purple),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ]),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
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

  static String _monthLabel(BuildContext context, DateTime month) {
    const en = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    const bn = [
      'জানুয়ারি',
      'ফেব্রুয়ারি',
      'মার্চ',
      'এপ্রিল',
      'মে',
      'জুন',
      'জুলাই',
      'আগস্ট',
      'সেপ্টেম্বর',
      'অক্টোবর',
      'নভেম্বর',
      'ডিসেম্বর'
    ];
    final name =
        AppStrings.t(context, en[month.month - 1], bn[month.month - 1]);
    return '$name ${AppStrings.digits('${month.year}')}';
  }
}

class _StatusChipText extends StatelessWidget {
  final String text;
  const _StatusChipText({required this.text});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: palette.surfaceAlt, borderRadius: BorderRadius.circular(20)),
      child: Text(text,
          style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: palette.textMuted)),
    );
  }
}

// ── Per-day editable state ──────────────────────────────────────

class _DayFormState {
  bool restDay;
  final TextEditingController dayTitleCtrl;
  List<_ExerciseFormState> exercises;

  _DayFormState(
      {required this.restDay,
      required this.dayTitleCtrl,
      required this.exercises});

  factory _DayFormState.blank() => _DayFormState(
      restDay: false, dayTitleCtrl: TextEditingController(), exercises: []);

  factory _DayFormState.from(WorkoutDayEntity d) => _DayFormState(
        restDay: d.restDay,
        dayTitleCtrl: TextEditingController(text: d.dayTitle ?? ''),
        exercises: d.exercises.map(_ExerciseFormState.from).toList(),
      );

  void dispose() {
    dayTitleCtrl.dispose();
    for (final e in exercises) {
      e.dispose();
    }
  }

  List<WorkoutExerciseEntity> toExerciseEntities() =>
      exercises.map((e) => e.toEntity()).toList();
  String? get trimmedTitle =>
      dayTitleCtrl.text.trim().isEmpty ? null : dayTitleCtrl.text.trim();
}

extension on MapEntry<String, _DayFormState> {
  WorkoutDayEntity toDayEntity() {
    final parts = key.split('-').map(int.parse).toList();
    return WorkoutDayEntity(
      date: DateTime(parts[0], parts[1], parts[2]),
      restDay: value.restDay,
      dayTitle: value.trimmedTitle,
      exercises: value.toExerciseEntities(),
    );
  }
}

class _ExerciseFormState {
  final Key listKey = UniqueKey();
  final int? exerciseId;
  final int? libraryExerciseId;
  final bool completed;
  final TextEditingController nameCtrl;
  final TextEditingController setsCtrl;
  final TextEditingController repsCtrl;
  final TextEditingController weightCtrl;
  final TextEditingController restCtrl;
  final TextEditingController durationCtrl;
  final TextEditingController notesCtrl;
  String? muscleGroup;
  String? equipment;

  _ExerciseFormState({
    this.exerciseId,
    this.libraryExerciseId,
    this.completed = false,
    required this.nameCtrl,
    required this.setsCtrl,
    required this.repsCtrl,
    required this.weightCtrl,
    required this.restCtrl,
    required this.durationCtrl,
    required this.notesCtrl,
    this.muscleGroup,
    this.equipment,
  });

  factory _ExerciseFormState.from(WorkoutExerciseEntity e) =>
      _ExerciseFormState(
        exerciseId: e.exerciseId,
        libraryExerciseId: e.libraryExerciseId,
        completed: e.completed == true,
        nameCtrl: TextEditingController(text: e.name),
        setsCtrl: TextEditingController(text: e.sets?.toString() ?? ''),
        repsCtrl: TextEditingController(text: e.reps ?? ''),
        weightCtrl: TextEditingController(
            text: e.weightKg == null ? '' : _trimNum(e.weightKg!)),
        restCtrl: TextEditingController(text: e.restSeconds?.toString() ?? ''),
        durationCtrl:
            TextEditingController(text: e.durationSeconds?.toString() ?? ''),
        notesCtrl: TextEditingController(text: e.notes ?? ''),
        muscleGroup: e.muscleGroup,
        equipment: e.equipment,
      );

  factory _ExerciseFormState.fromLibrary(ExerciseEntity ex) =>
      _ExerciseFormState(
        libraryExerciseId: ex.id,
        nameCtrl: TextEditingController(text: ex.name),
        setsCtrl: TextEditingController(text: '3'),
        repsCtrl: TextEditingController(text: '10'),
        weightCtrl: TextEditingController(),
        restCtrl: TextEditingController(),
        durationCtrl: TextEditingController(),
        notesCtrl: TextEditingController(),
        muscleGroup: ex.muscleGroup,
        equipment: ex.equipment,
      );

  static String _trimNum(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  void dispose() {
    nameCtrl.dispose();
    setsCtrl.dispose();
    repsCtrl.dispose();
    weightCtrl.dispose();
    restCtrl.dispose();
    durationCtrl.dispose();
    notesCtrl.dispose();
  }

  WorkoutExerciseEntity toEntity() => WorkoutExerciseEntity(
        exerciseId: exerciseId,
        libraryExerciseId: libraryExerciseId,
        name: nameCtrl.text.trim(),
        muscleGroup: muscleGroup,
        equipment: equipment,
        sets: int.tryParse(setsCtrl.text.trim()),
        reps: repsCtrl.text.trim().isEmpty ? null : repsCtrl.text.trim(),
        weightKg: double.tryParse(weightCtrl.text.trim()),
        restSeconds: int.tryParse(restCtrl.text.trim()),
        durationSeconds: int.tryParse(durationCtrl.text.trim()),
        notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
        completed: completed,
      );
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
    final fromLibrary = exercise.libraryExerciseId != null;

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
            if (fromLibrary) ...[
              Icon(MuscleGroupStyle.iconFor(exercise.muscleGroup),
                  size: 18,
                  color: MuscleGroupStyle.colorFor(exercise.muscleGroup)),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: fromLibrary
                  ? Text(exercise.nameCtrl.text,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: palette.textPrimary))
                  : TextField(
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
                onPressed: onRemove),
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
                  fillColor: Theme.of(context).colorScheme.surface),
            )),
            const SizedBox(width: 8),
            Expanded(
                child: TextField(
              controller: exercise.repsCtrl,
              decoration: InputDecoration(
                  labelText: 'Reps'.tr(context),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface),
            )),
            const SizedBox(width: 8),
            Expanded(
                child: TextField(
              controller: exercise.weightCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                  labelText: AppStrings.t(context, 'Kg', 'কেজি'),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface),
            )),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(
                child: TextField(
              controller: exercise.restCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText: AppStrings.t(context, 'Rest (s)', 'বিশ্রাম (সে)'),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface),
            )),
            const SizedBox(width: 8),
            Expanded(
                child: TextField(
              controller: exercise.durationCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText:
                      AppStrings.t(context, 'Duration (s)', 'সময়কাল (সে)'),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface),
            )),
          ]),
          if (!fromLibrary) ...[
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              initialValue: exercise.muscleGroup,
              isExpanded: true,
              decoration: InputDecoration(
                  labelText: 'Muscle group'.tr(context),
                  isDense: true,
                  border: border(),
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface),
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
                          child: Text(g.tr(context),
                              overflow: TextOverflow.ellipsis)),
                    ]),
                  ),
              ],
              onChanged: (v) => exercise.muscleGroup = v,
            ),
          ],
          const SizedBox(height: 8),
          TextField(
            controller: exercise.notesCtrl,
            decoration: InputDecoration(
                labelText: 'Notes (optional)'.tr(context),
                isDense: true,
                border: border(),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface),
          ),
        ],
      ),
    );
  }
}
