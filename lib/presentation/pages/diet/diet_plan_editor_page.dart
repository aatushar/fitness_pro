import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/format/formatters.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/diet_plan_entity.dart';
import '../../blocs/diet/diet_plan_editor_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/diet/diet_widgets.dart';
import '../../widgets/form_dialog.dart';

/// Trainer writes one member's diet chart: a daily, weekly or monthly menu
/// plus targets and advice. Needs a [DietPlanEditorCubit].
class DietPlanEditorPage extends StatelessWidget {
  final String memberName;
  const DietPlanEditorPage({super.key, required this.memberName});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<DietPlanEditorCubit, DietPlanEditorState>(
          builder: (context, state) => ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ResponsiveCenter(
                maxWidth: Breakpoints.formMaxWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const AppBackButton(),
                      Expanded(
                        child: Column(children: [
                          Text(
                            AppStrings.t(context, 'Diet Plan', 'ডায়েট প্ল্যান'),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: palette.textPrimary,
                            ),
                          ),
                          Text(memberName,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 12, color: palette.textMuted)),
                        ]),
                      ),
                      if (state is DietPlanEditorLoaded && !state.plan.isNew)
                        PopupMenuButton<String>(
                          tooltip: AppStrings.t(context, 'More', 'আরও'),
                          onSelected: (_) => _delete(context),
                          itemBuilder: (_) => [
                            PopupMenuItem(
                              value: 'delete',
                              child: Text(AppStrings.t(
                                  context, 'Remove diet plan', 'ডায়েট প্ল্যান মুছুন')),
                            ),
                          ],
                        )
                      else
                        const SizedBox(width: 38),
                    ]),
                    const SizedBox(height: 20),
                    switch (state) {
                      DietPlanEditorLoading() => const Padding(
                          padding: EdgeInsets.symmetric(vertical: 80),
                          child: Center(
                              child: CircularProgressIndicator(
                                  color: AppColors.purple)),
                        ),
                      DietPlanEditorFailure(:final message) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Center(
                            child: Text(message,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: palette.textMuted)),
                          ),
                        ),
                      DietPlanEditorLoaded(:final plan, :final saving) =>
                        _DietPlanForm(
                          // A saved or removed plan resets the form.
                          key: ValueKey('${plan.id}-${plan.updatedAt}'),
                          plan: plan,
                          saving: saving,
                        ),
                    },
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _delete(BuildContext context) async {
    final cubit = context.read<DietPlanEditorCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final removed = AppStrings.t(context, 'Diet plan removed.', 'ডায়েট প্ল্যান মুছে ফেলা হয়েছে।');
    final ok = await confirmAction(
      context,
      title: AppStrings.t(context, 'Remove diet plan?', 'ডায়েট প্ল্যান মুছবেন?'),
      message: AppStrings.t(
          context,
          '$memberName will no longer see this diet chart.',
          '$memberName আর এই ডায়েট চার্ট দেখতে পাবেন না।'),
    );
    if (!ok) return;
    final error = await cubit.delete();
    messenger.showSnackBar(SnackBar(
      content: Text(error ?? removed),
      backgroundColor: error == null ? AppColors.success : AppColors.danger,
    ));
  }
}

class _DietPlanForm extends StatefulWidget {
  final DietPlanEntity plan;
  final bool saving;
  const _DietPlanForm({super.key, required this.plan, required this.saving});

  @override
  State<_DietPlanForm> createState() => _DietPlanFormState();
}

class _DietPlanFormState extends State<_DietPlanForm> {
  late final _title = TextEditingController(text: widget.plan.title);
  late final _calories =
      TextEditingController(text: widget.plan.dailyCalories?.toString() ?? '');
  late final _water = TextEditingController(
      text: widget.plan.waterLiters == null ? '' : _num(widget.plan.waterLiters!));
  late final _notes = TextEditingController(text: widget.plan.notes ?? '');
  late DietPlanType _type = widget.plan.planType;
  late DateTime _start = widget.plan.startDate;
  late DateTime? _end = widget.plan.endDate;
  late List<DietMealEntity> _meals = List.of(widget.plan.meals);
  late int _day = widget.plan.planType.dayNumberFor(DateTime.now());

  static String _num(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

  @override
  void dispose() {
    _title.dispose();
    _calories.dispose();
    _water.dispose();
    _notes.dispose();
    super.dispose();
  }

  List<DietMealEntity> get _dayMeals {
    final meals = [for (final m in _meals) if (m.dayNumber == _day) m];
    meals.sort((a, b) => a.mealType.index.compareTo(b.mealType.index));
    return meals;
  }

  // ── Plan type ──────────────────────────────────────────────

  /// The selected day's menu becomes the menu of every day of the new type.
  Future<void> _changeType(DietPlanType type) async {
    if (type == _type) return;
    final current = _dayMeals;
    final others = _meals.length - current.length;
    if (others > 0) {
      final ok = await confirmAction(
        context,
        title: AppStrings.t(context, 'Change plan type?', 'প্ল্যানের ধরন বদলাবেন?'),
        message: AppStrings.t(
          context,
          "The menu of ${dietDayTitle(context, _type, _day).toLowerCase()} will be used for every day of the new plan. Other days' meals will be removed.",
          '${dietDayTitle(context, _type, _day)} নতুন প্ল্যানের সব দিনে বসবে। বাকি দিনের খাবার মুছে যাবে।',
        ),
        confirmLabel: AppStrings.t(context, 'Change', 'বদলান'),
      );
      if (!ok || !mounted) return;
    }
    setState(() {
      _type = type;
      _meals = [
        for (final day in type.dayNumbers)
          for (final m in current) m.copyWith(dayNumber: day),
      ];
      _day = type.dayNumberFor(DateTime.now());
    });
  }

  // ── Meals ──────────────────────────────────────────────────

  Future<void> _editMeal([DietMealEntity? existing]) async {
    final result = await showModalBottomSheet<DietMealEntity>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _MealForm(dayNumber: _day, existing: existing),
    );
    if (result == null) return;
    setState(() {
      final i = existing == null ? -1 : _meals.indexOf(existing);
      if (i >= 0) {
        _meals[i] = result;
      } else {
        _meals.add(result);
      }
    });
  }

  void _removeMeal(DietMealEntity meal) => setState(() => _meals.remove(meal));

  Future<void> _copyDayToAll() async {
    final current = _dayMeals;
    if (current.isEmpty) return;
    final ok = await confirmAction(
      context,
      title: AppStrings.t(context, 'Copy to every day?', 'সব দিনে কপি করবেন?'),
      message: AppStrings.t(
        context,
        "Every day's meals will be replaced with this day's menu.",
        'সব দিনের খাবার এই দিনের মেনু দিয়ে বদলে যাবে।',
      ),
      confirmLabel: AppStrings.t(context, 'Copy', 'কপি করুন'),
    );
    if (!ok || !mounted) return;
    setState(() {
      _meals = [
        for (final day in _type.dayNumbers)
          for (final m in current)
            day == _day ? m : m.copyWith(dayNumber: day),
      ];
    });
  }

  // ── Dates ──────────────────────────────────────────────────

  Future<void> _pickStart() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _start,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      _start = picked;
      if (_end != null && _end!.isBefore(picked)) _end = null;
    });
  }

  Future<void> _pickEnd() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _end ?? _start.add(const Duration(days: 30)),
      firstDate: _start,
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _end = picked);
  }

  // ── Save ───────────────────────────────────────────────────

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    String? problem;
    if (_title.text.trim().isEmpty) {
      problem = AppStrings.t(context, 'Give the plan a title.', 'প্ল্যানের একটা নাম দিন।');
    } else if (_meals.isEmpty) {
      problem = AppStrings.t(context, 'Add at least one meal.', 'অন্তত একটা খাবার যোগ করুন।');
    }
    if (problem != null) {
      messenger.showSnackBar(
          SnackBar(content: Text(problem), backgroundColor: AppColors.danger));
      return;
    }
    final saved = AppStrings.t(context, 'Diet plan saved. The member has been notified.',
        'ডায়েট প্ল্যান সেভ হয়েছে। সদস্যকে জানানো হয়েছে।');
    final p = widget.plan;
    final error = await context.read<DietPlanEditorCubit>().save(DietPlanEntity(
          id: p.id,
          memberId: p.memberId,
          memberName: p.memberName,
          title: _title.text.trim(),
          planType: _type,
          startDate: _start,
          endDate: _end,
          dailyCalories: int.tryParse(_calories.text.trim()),
          waterLiters: double.tryParse(_water.text.trim().replaceAll(',', '.')),
          notes: _notes.text.trim(),
          meals: _meals,
        ));
    messenger.showSnackBar(SnackBar(
      content: Text(error ?? saved),
      backgroundColor: error == null ? AppColors.success : AppColors.danger,
    ));
  }

  // ── UI ─────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final dayMeals = _dayMeals;
    final dayKcal = dayMeals.fold<int>(0, (s, m) => s + (m.calories ?? 0));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Field(
                controller: _title,
                label: AppStrings.t(context, 'Plan title', 'প্ল্যানের নাম'),
                hint: AppStrings.t(context, 'e.g. Weight loss diet', 'যেমন: ওজন কমানোর ডায়েট'),
                icon: Icons.title_rounded,
              ),
              const SizedBox(height: 14),
              _Label(AppStrings.t(context, 'Plan type', 'প্ল্যানের ধরন')),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<DietPlanType>(
                  segments: [
                    for (final t in DietPlanType.values)
                      ButtonSegment(
                        value: t,
                        label: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(dietPlanTypeLabel(context, t)),
                        ),
                      ),
                  ],
                  selected: {_type},
                  showSelectedIcon: false,
                  onSelectionChanged: (s) => _changeType(s.first),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                switch (_type) {
                  DietPlanType.daily => AppStrings.t(context,
                      'One menu, the same every day.', 'একটাই মেনু, প্রতিদিন একই।'),
                  DietPlanType.weekly => AppStrings.t(context,
                      'A different menu for each weekday.', 'সপ্তাহের প্রতিটি দিনের আলাদা মেনু।'),
                  DietPlanType.monthly => AppStrings.t(context,
                      'A menu for each date of the month (1–31).',
                      'মাসের প্রতিটি তারিখের (১–৩১) আলাদা মেনু।'),
                },
                style: TextStyle(fontSize: 11, color: palette.textMuted),
              ),
              const SizedBox(height: 14),
              Row(children: [
                Expanded(
                  child: _DateBox(
                    label: AppStrings.t(context, 'Start', 'শুরু'),
                    value: formatDate(_start),
                    onTap: _pickStart,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _DateBox(
                    label: AppStrings.t(context, 'End (optional)', 'শেষ (ঐচ্ছিক)'),
                    value: _end == null
                        ? AppStrings.t(context, 'No end', 'শেষ নেই')
                        : formatDate(_end!),
                    onTap: _pickEnd,
                    onClear: _end == null ? null : () => setState(() => _end = null),
                  ),
                ),
              ]),
              const SizedBox(height: 14),
              Row(children: [
                Expanded(
                  child: _Field(
                    controller: _calories,
                    label: AppStrings.t(context, 'Calories / day', 'দৈনিক ক্যালরি'),
                    hint: '1800',
                    icon: Icons.local_fire_department_outlined,
                    keyboardType: TextInputType.number,
                    formatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _Field(
                    controller: _water,
                    label: AppStrings.t(context, 'Water (L) / day', 'দৈনিক পানি (লিটার)'),
                    hint: '3',
                    icon: Icons.water_drop_outlined,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    formatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                  ),
                ),
              ]),
              const SizedBox(height: 14),
              _Field(
                controller: _notes,
                label: AppStrings.t(context, 'Advice (optional)', 'পরামর্শ (ঐচ্ছিক)'),
                hint: AppStrings.t(context, 'e.g. No sugar. Walk 20 min after dinner.',
                    'যেমন: চিনি নয়। রাতের খাবারের পর ২০ মিনিট হাঁটুন।'),
                icon: Icons.tips_and_updates_outlined,
                maxLines: 3,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        DietDayPicker(
          type: _type,
          selected: _day,
          todayNumber: _type.dayNumberFor(DateTime.now()),
          hasMeals: (d) => _meals.any((m) => m.dayNumber == d),
          onSelected: (d) => setState(() => _day = d),
        ),
        if (_type != DietPlanType.daily) const SizedBox(height: 12),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Text(
                    dietDayTitle(context, _type, _day),
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: palette.textPrimary),
                  ),
                ),
                if (_type != DietPlanType.daily && dayMeals.isNotEmpty)
                  Flexible(
                    child: TextButton.icon(
                      onPressed: _copyDayToAll,
                      icon: const Icon(Icons.copy_all_rounded, size: 16),
                      label: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(AppStrings.t(context, 'Copy to all days', 'সব দিনে কপি')),
                      ),
                    ),
                  ),
              ]),
              if (dayKcal > 0)
                Text(
                  AppStrings.t(context, 'Total ${kcalText(context, dayKcal)}',
                      'মোট ${kcalText(context, dayKcal)}'),
                  style: TextStyle(fontSize: 11, color: palette.textMuted),
                ),
              const SizedBox(height: 4),
              if (dayMeals.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    AppStrings.t(context, 'No meals yet. Add breakfast, lunch, dinner…',
                        'এখনো কোনো খাবার নেই। সকালের নাস্তা, দুপুর, রাতের খাবার যোগ করুন…'),
                    style: TextStyle(fontSize: 12, color: palette.textMuted),
                  ),
                )
              else
                for (final meal in dayMeals)
                  DietMealTile(
                    meal: meal,
                    onTap: () => _editMeal(meal),
                    trailing: IconButton(
                      tooltip: AppStrings.t(context, 'Remove meal', 'খাবার মুছুন'),
                      icon: Icon(Icons.delete_outline_rounded,
                          size: 20, color: palette.textMuted),
                      onPressed: () => _removeMeal(meal),
                    ),
                  ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _editMeal(),
                  icon: const Icon(Icons.add_rounded),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(AppStrings.t(context, 'Add meal', 'খাবার যোগ করুন')),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: FilledButton.icon(
            onPressed: widget.saving ? null : _save,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.purple,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            icon: widget.saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.save_outlined),
            label: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(AppStrings.t(context, 'Save diet plan', 'ডায়েট প্ল্যান সেভ করুন')),
            ),
          ),
        ),
      ],
    );
  }
}

/// Bottom-sheet form for one meal; pops the finished [DietMealEntity].
class _MealForm extends StatefulWidget {
  final int dayNumber;
  final DietMealEntity? existing;
  const _MealForm({required this.dayNumber, this.existing});

  @override
  State<_MealForm> createState() => _MealFormState();
}

class _MealFormState extends State<_MealForm> {
  late DietMealType _type = widget.existing?.mealType ?? DietMealType.breakfast;
  late final _time = TextEditingController(text: widget.existing?.mealTime ?? '');
  late final _items = TextEditingController(text: widget.existing?.items ?? '');
  late final _calories =
      TextEditingController(text: widget.existing?.calories?.toString() ?? '');
  late final _notes = TextEditingController(text: widget.existing?.notes ?? '');
  bool _showError = false;

  @override
  void dispose() {
    _time.dispose();
    _items.dispose();
    _calories.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _done() {
    if (_items.text.trim().isEmpty) {
      setState(() => _showError = true);
      return;
    }
    Navigator.of(context).pop(DietMealEntity(
      id: widget.existing?.id,
      dayNumber: widget.dayNumber,
      mealType: _type,
      mealTime: _time.text.trim(),
      items: _items.text.trim(),
      calories: int.tryParse(_calories.text.trim()),
      notes: _notes.text.trim(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.formMaxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.existing == null
                    ? AppStrings.t(context, 'Add meal', 'খাবার যোগ করুন')
                    : AppStrings.t(context, 'Edit meal', 'খাবার এডিট করুন'),
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: palette.textPrimary),
              ),
              const SizedBox(height: 14),
              _Label(AppStrings.t(context, 'Meal', 'খাবারের সময়')),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: [
                for (final t in DietMealType.values)
                  ChoiceChip(
                    label: Text(t.label),
                    avatar: Icon(dietMealIcon(t), size: 16),
                    selected: t == _type,
                    onSelected: (_) => setState(() => _type = t),
                  ),
              ]),
              const SizedBox(height: 14),
              _Field(
                controller: _items,
                label: AppStrings.t(context, 'What to eat', 'কী খাবেন'),
                hint: AppStrings.t(context, 'e.g. 2 boiled eggs, 1 brown bread, 1 banana',
                    'যেমন: ২টা সেদ্ধ ডিম, ১টা লাল আটার রুটি, ১টা কলা'),
                icon: Icons.restaurant_rounded,
                maxLines: 3,
                errorText: _showError
                    ? AppStrings.t(context, 'Write what to eat.', 'কী খাবেন লিখুন।')
                    : null,
              ),
              const SizedBox(height: 14),
              Row(children: [
                Expanded(
                  child: _Field(
                    controller: _time,
                    label: AppStrings.t(context, 'Time (optional)', 'সময় (ঐচ্ছিক)'),
                    hint: '08:00',
                    icon: Icons.schedule_rounded,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _Field(
                    controller: _calories,
                    label: AppStrings.t(context, 'Calories', 'ক্যালরি'),
                    hint: '350',
                    icon: Icons.local_fire_department_outlined,
                    keyboardType: TextInputType.number,
                    formatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ),
              ]),
              const SizedBox(height: 14),
              _Field(
                controller: _notes,
                label: AppStrings.t(context, 'Note (optional)', 'নোট (ঐচ্ছিক)'),
                hint: AppStrings.t(context, 'e.g. Without oil', 'যেমন: তেল ছাড়া'),
                icon: Icons.sticky_note_2_outlined,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: FilledButton(
                  onPressed: _done,
                  style: FilledButton.styleFrom(backgroundColor: AppColors.purple),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(AppStrings.t(context, 'Done', 'ঠিক আছে')),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: context.palette.label,
        ),
      );
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? formatters;
  final int maxLines;
  final String? errorText;

  const _Field({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.formatters,
    this.maxLines = 1,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    OutlineInputBorder outline(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color, width: width),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(label),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: maxLines > 1 ? TextInputType.multiline : keyboardType,
          inputFormatters: formatters,
          minLines: 1,
          maxLines: maxLines,
          style: TextStyle(fontSize: 14, color: palette.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: palette.textMuted, fontSize: 13),
            prefixIcon: Icon(icon, color: palette.textMuted, size: 18),
            errorText: errorText,
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
            border: outline(palette.border),
            enabledBorder: outline(palette.border),
            focusedBorder: outline(AppColors.purple, 1.5),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
      ],
    );
  }
}

class _DateBox extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  const _DateBox(
      {required this.label, required this.value, required this.onTap, this.onClear});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(label),
        const SizedBox(height: 6),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: palette.border),
            ),
            child: Row(children: [
              Icon(Icons.event_outlined, size: 18, color: palette.textMuted),
              const SizedBox(width: 8),
              Expanded(
                child: Text(value,
                    style: TextStyle(fontSize: 13, color: palette.textPrimary)),
              ),
              if (onClear != null)
                InkWell(
                  onTap: onClear,
                  child: Icon(Icons.close_rounded,
                      size: 16, color: palette.textMuted),
                ),
            ]),
          ),
        ),
      ],
    );
  }
}
