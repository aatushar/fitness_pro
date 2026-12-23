import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/diet_plan_entity.dart';

const _weekdaysEn = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _weekdaysBn = ['সোম', 'মঙ্গল', 'বুধ', 'বৃহঃ', 'শুক্র', 'শনি', 'রবি'];

/// Short name of a day in a plan's cycle: "Every day", "Mon", "15".
String dietDayLabel(BuildContext context, DietPlanType type, int dayNumber) =>
    switch (type) {
      DietPlanType.daily => AppStrings.t(context, 'Every day', 'প্রতিদিন'),
      DietPlanType.weekly => AppStrings.t(
          context, _weekdaysEn[dayNumber - 1], _weekdaysBn[dayNumber - 1]),
      DietPlanType.monthly => AppStrings.digits('$dayNumber'),
    };

/// Longer heading for a day: "Every day", "Monday menu", "Day 15 menu".
String dietDayTitle(BuildContext context, DietPlanType type, int dayNumber) =>
    switch (type) {
      DietPlanType.daily => AppStrings.t(context, 'Every day', 'প্রতিদিন'),
      DietPlanType.weekly => AppStrings.t(
          context,
          '${const [
            'Monday',
            'Tuesday',
            'Wednesday',
            'Thursday',
            'Friday',
            'Saturday',
            'Sunday'
          ][dayNumber - 1]} menu',
          '${const [
            'সোমবার',
            'মঙ্গলবার',
            'বুধবার',
            'বৃহস্পতিবার',
            'শুক্রবার',
            'শনিবার',
            'রবিবার'
          ][dayNumber - 1]}-এর মেনু'),
      DietPlanType.monthly => AppStrings.t(context, 'Day $dayNumber menu',
          'মাসের ${AppStrings.digits('$dayNumber')} তারিখের মেনু'),
    };

String dietPlanTypeLabel(BuildContext context, DietPlanType type) =>
    switch (type) {
      DietPlanType.daily => AppStrings.t(context, 'Daily', 'দৈনিক'),
      DietPlanType.weekly => AppStrings.t(context, 'Weekly', 'সাপ্তাহিক'),
      DietPlanType.monthly => AppStrings.t(context, 'Monthly', 'মাসিক'),
    };

String kcalText(BuildContext context, int kcal) => AppStrings.t(
    context, '$kcal kcal', '${AppStrings.digits('$kcal')} ক্যালরি');

String litresText(BuildContext context, double l) {
  final v =
      l == l.roundToDouble() ? l.toStringAsFixed(0) : l.toStringAsFixed(1);
  return AppStrings.t(
      context, '$v L water', '${AppStrings.digits(v)} লিটার পানি');
}

/// "From 1 Dec 2026" or "1 Dec 2026 – 31 Jan 2027".
String dietDateRange(BuildContext context, DateTime start, DateTime? end) =>
    end == null
        ? AppStrings.t(
            context, 'From ${formatDate(start)}', '${formatDate(start)} থেকে')
        : '${formatDate(start)} – ${formatDate(end)}';

IconData dietMealIcon(DietMealType type) => switch (type) {
      DietMealType.breakfast => Icons.free_breakfast_outlined,
      DietMealType.morningSnack => Icons.apple_rounded,
      DietMealType.lunch => Icons.lunch_dining_outlined,
      DietMealType.eveningSnack => Icons.cookie_outlined,
      DietMealType.dinner => Icons.dinner_dining_outlined,
      DietMealType.beforeBed => Icons.nightlight_outlined,
    };

Color dietMealColor(DietMealType type) => switch (type) {
      DietMealType.breakfast => AppColors.warning,
      DietMealType.morningSnack => AppColors.success,
      DietMealType.lunch => AppColors.purple,
      DietMealType.eveningSnack => AppColors.info,
      DietMealType.dinner => AppColors.purple,
      DietMealType.beforeBed => AppColors.info,
    };

/// One meal: icon, type and time, what to eat, calories and a note.
class DietMealTile extends StatelessWidget {
  final DietMealEntity meal;
  final Widget? trailing;
  final VoidCallback? onTap;

  const DietMealTile(
      {super.key, required this.meal, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = dietMealColor(meal.mealType);
    final heading = [
      meal.mealType.label,
      if (meal.mealTime != null && meal.mealTime!.isNotEmpty) meal.mealTime!,
    ].join(' · ');

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color:
                    color.withValues(alpha: context.isDarkTheme ? 0.2 : 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(dietMealIcon(meal.mealType), color: color, size: 19),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(
                      child: Text(
                        heading,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: palette.textPrimary,
                        ),
                      ),
                    ),
                    if (meal.calories != null) ...[
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          kcalText(context, meal.calories!),
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: palette.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ]),
                  const SizedBox(height: 3),
                  Text(meal.items,
                      style:
                          TextStyle(fontSize: 13, color: palette.textPrimary)),
                  if (meal.notes != null && meal.notes!.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(meal.notes!,
                        style: TextStyle(
                            fontSize: 11,
                            fontStyle: FontStyle.italic,
                            color: palette.textMuted)),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 4), trailing!],
          ],
        ),
      ),
    );
  }
}

/// Small pill such as "1800 kcal" or "3 L water".
class DietTargetChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const DietTargetChip(
      {super.key,
      required this.icon,
      required this.label,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: context.isDarkTheme ? 0.2 : 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 5),
        Flexible(
          child: Text(label,
              style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w600, color: color)),
        ),
      ]),
    );
  }
}

/// Scrollable row of the cycle's days (weekdays or dates); hidden for daily
/// plans. [todayNumber] gets a dot; [hasMeals] dims days with no meals yet.
class DietDayPicker extends StatelessWidget {
  final DietPlanType type;
  final int selected;
  final int? todayNumber;
  final bool Function(int dayNumber) hasMeals;
  final ValueChanged<int> onSelected;

  const DietDayPicker({
    super.key,
    required this.type,
    required this.selected,
    required this.hasMeals,
    required this.onSelected,
    this.todayNumber,
  });

  @override
  Widget build(BuildContext context) {
    if (type == DietPlanType.daily) return const SizedBox.shrink();
    final palette = context.palette;
    return SizedBox(
      height: 54,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: type.dayNumbers.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, i) {
          final day = type.dayNumbers[i];
          final isSelected = day == selected;
          final filled = hasMeals(day);
          final (bg, fg) = isSelected
              ? (AppColors.purple, Colors.white)
              : filled
                  ? (palette.tintPurple, AppColors.purple)
                  : (palette.surfaceAlt, palette.textMuted);
          return Semantics(
            selected: isSelected,
            button: true,
            child: InkWell(
              onTap: () => onSelected(day),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                constraints: const BoxConstraints(minWidth: 46),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        dietDayLabel(context, type, day),
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: fg),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: day == todayNumber
                            ? (isSelected ? Colors.white : AppColors.purple)
                            : Colors.transparent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
