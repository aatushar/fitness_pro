import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/diet_plan_entity.dart';
import '../../blocs/diet/my_diet_plan_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/diet/diet_widgets.dart';

/// The member's whole diet chart from their trainer: targets and advice, then
/// the menu of the chosen day (today first). Needs a [MyDietPlanCubit].
class MyDietPlanPage extends StatelessWidget {
  const MyDietPlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MyDietPlanCubit, MyDietPlanState>(
          builder: (context, state) => RefreshIndicator(
            onRefresh: () => context.read<MyDietPlanCubit>().load(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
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
                          child: Text(
                            AppStrings.t(context, 'My Diet Chart', 'আমার ডায়েট চার্ট'),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: palette.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 38),
                      ]),
                      const SizedBox(height: 20),
                      switch (state) {
                        MyDietPlanLoading() => const Padding(
                            padding: EdgeInsets.symmetric(vertical: 80),
                            child: Center(
                                child: CircularProgressIndicator(
                                    color: AppColors.purple)),
                          ),
                        MyDietPlanFailure(:final message) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 40),
                            child: Column(children: [
                              Text(message,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: palette.textMuted)),
                              TextButton(
                                onPressed: () =>
                                    context.read<MyDietPlanCubit>().load(),
                                child: Text('Try again'.tr(context)),
                              ),
                            ]),
                          ),
                        MyDietPlanLoaded(plan: null) => SurfaceCard(
                            child: Column(children: [
                              const Icon(Icons.restaurant_menu_rounded,
                                  size: 40, color: AppColors.purple),
                              const SizedBox(height: 10),
                              Text(
                                AppStrings.t(
                                  context,
                                  "Your trainer hasn't made a diet chart for you yet.",
                                  'আপনার ট্রেইনার এখনো আপনার জন্য ডায়েট চার্ট বানাননি।',
                                ),
                                textAlign: TextAlign.center,
                                style: TextStyle(color: palette.textMuted),
                              ),
                            ]),
                          ),
                        MyDietPlanLoaded(:final plan?) => _DietChart(plan: plan),
                      },
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DietChart extends StatefulWidget {
  final DietPlanEntity plan;
  const _DietChart({required this.plan});

  @override
  State<_DietChart> createState() => _DietChartState();
}

class _DietChartState extends State<_DietChart> {
  late int _day = widget.plan.todayNumber;

  @override
  void didUpdateWidget(_DietChart old) {
    super.didUpdateWidget(old);
    if (!widget.plan.planType.dayNumbers.contains(_day)) {
      _day = widget.plan.todayNumber;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final plan = widget.plan;
    final meals = plan.mealsOn(_day);
    final dayKcal = plan.caloriesOn(_day);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(plan.title,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: palette.textPrimary)),
              const SizedBox(height: 4),
              Text(
                [
                  dietPlanTypeLabel(context, plan.planType),
                  dietDateRange(context, plan.startDate, plan.endDate),
                  if (plan.trainerName != null)
                    AppStrings.t(context, 'By ${plan.trainerName}',
                        'দিয়েছেন: ${plan.trainerName}'),
                ].join(' · '),
                style: TextStyle(fontSize: 11, color: palette.textMuted),
              ),
              if (plan.dailyCalories != null || plan.waterLiters != null) ...[
                const SizedBox(height: 10),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  if (plan.dailyCalories != null)
                    DietTargetChip(
                      icon: Icons.local_fire_department_outlined,
                      color: AppColors.warning,
                      label: AppStrings.t(
                          context,
                          'Target ${kcalText(context, plan.dailyCalories!)}/day',
                          'লক্ষ্য দিনে ${kcalText(context, plan.dailyCalories!)}'),
                    ),
                  if (plan.waterLiters != null)
                    DietTargetChip(
                      icon: Icons.water_drop_outlined,
                      color: AppColors.info,
                      label: litresText(context, plan.waterLiters!),
                    ),
                ]),
              ],
              if (plan.notes != null && plan.notes!.isNotEmpty) ...[
                const SizedBox(height: 10),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.tips_and_updates_outlined,
                      size: 16, color: palette.textMuted),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(plan.notes!,
                        style: TextStyle(
                            fontSize: 12, color: palette.textPrimary)),
                  ),
                ]),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        DietDayPicker(
          type: plan.planType,
          selected: _day,
          todayNumber: plan.todayNumber,
          hasMeals: (d) => plan.mealsOn(d).isNotEmpty,
          onSelected: (d) => setState(() => _day = d),
        ),
        if (plan.planType != DietPlanType.daily) const SizedBox(height: 12),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Text(
                    dietDayTitle(context, plan.planType, _day),
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: palette.textPrimary),
                  ),
                ),
                if (_day == plan.todayNumber &&
                    plan.planType != DietPlanType.daily)
                  StatusChip(
                      label: AppStrings.t(context, 'Today', 'আজ'),
                      tone: ChipTone.info),
              ]),
              if (dayKcal > 0)
                Text(
                  AppStrings.t(context, 'Total ${kcalText(context, dayKcal)}',
                      'মোট ${kcalText(context, dayKcal)}'),
                  style: TextStyle(fontSize: 11, color: palette.textMuted),
                ),
              const SizedBox(height: 6),
              if (meals.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    AppStrings.t(context, 'No meals planned for this day.',
                        'এই দিনের জন্য কোনো খাবার ঠিক করা নেই।'),
                    style: TextStyle(fontSize: 12, color: palette.textMuted),
                  ),
                )
              else
                for (final meal in meals) DietMealTile(meal: meal),
            ],
          ),
        ),
      ],
    );
  }
}
