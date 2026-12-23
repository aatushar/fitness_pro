import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../blocs/diet/today_diet_cubit.dart';
import '../dashboard/dashboard_cards.dart';
import 'diet_widgets.dart';

/// Member dashboard: today's meals from the trainer's diet chart, with a
/// link to the whole chart. Needs a [TodayDietCubit].
class TodayDietCard extends StatelessWidget {
  const TodayDietCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return BlocBuilder<TodayDietCubit, TodayDietState>(
      builder: (context, state) => SurfaceCard(
        child: switch (state) {
          TodayDietLoading() => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(
                  child: CircularProgressIndicator(color: AppColors.purple)),
            ),
          TodayDietFailure(:final message) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message,
                    style: TextStyle(fontSize: 12, color: palette.textMuted)),
                TextButton(
                  onPressed: () => context.read<TodayDietCubit>().load(),
                  child: Text('Try again'.tr(context)),
                ),
              ],
            ),
          TodayDietLoaded(:final day) when !day.hasPlan => Row(children: [
              const IconBadge(
                  icon: Icons.restaurant_menu_rounded, color: AppColors.purple),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  AppStrings.t(
                    context,
                    "Your trainer hasn't set a diet plan for today yet.",
                    'আপনার ট্রেইনার এখনো আজকের ডায়েট প্ল্যান দেননি।',
                  ),
                  style: TextStyle(fontSize: 12, color: palette.textMuted),
                ),
              ),
            ]),
          TodayDietLoaded(:final day) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const IconBadge(
                      icon: Icons.restaurant_menu_rounded,
                      color: AppColors.purple),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          day.planTitle ?? '',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: palette.textPrimary,
                          ),
                        ),
                        if (day.trainerName != null)
                          Text(
                            AppStrings.t(context, 'By ${day.trainerName}',
                                'দিয়েছেন: ${day.trainerName}'),
                            style: TextStyle(
                                fontSize: 11, color: palette.textMuted),
                          ),
                      ],
                    ),
                  ),
                ]),
                const SizedBox(height: 10),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  if (day.totalCalories > 0 || day.dailyCalories != null)
                    DietTargetChip(
                      icon: Icons.local_fire_department_outlined,
                      color: AppColors.warning,
                      label: day.dailyCalories == null
                          ? kcalText(context, day.totalCalories)
                          : '${AppStrings.digits('${day.totalCalories}')} / ${kcalText(context, day.dailyCalories!)}',
                    ),
                  if (day.waterLiters != null)
                    DietTargetChip(
                      icon: Icons.water_drop_outlined,
                      color: AppColors.info,
                      label: litresText(context, day.waterLiters!),
                    ),
                ]),
                const SizedBox(height: 6),
                if (day.meals.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      AppStrings.t(context, 'No meals planned for today.',
                          'আজকের জন্য কোনো খাবার ঠিক করা নেই।'),
                      style: TextStyle(fontSize: 12, color: palette.textMuted),
                    ),
                  )
                else
                  for (final meal in day.meals) DietMealTile(meal: meal),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => context.push(AppRoutes.myDietPlan),
                    icon: const Icon(Icons.menu_book_outlined, size: 16),
                    label: Text(
                        AppStrings.t(context, 'Full diet chart', 'পুরো ডায়েট চার্ট')),
                  ),
                ),
              ],
            ),
        },
      ),
    );
  }
}
