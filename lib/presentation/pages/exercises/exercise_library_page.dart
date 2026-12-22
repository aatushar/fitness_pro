import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/exercise_entity.dart';
import '../../blocs/exercise/exercise_library_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/dashboard/dashboard_cards.dart';
import '../../widgets/form_dialog.dart';
import '../../widgets/workout/muscle_group_style.dart';
import '../../../core/l10n/app_strings.dart';

/// The exercise library. In selection mode ([selectionMode] true, opened to
/// add exercises to a schedule) it pops the chosen [ExerciseEntity] list when
/// the trainer confirms; otherwise it's a browse/manage screen. Needs an
/// [ExerciseLibraryCubit].
class ExerciseLibraryPage extends StatefulWidget {
  final bool selectionMode;
  const ExerciseLibraryPage({super.key, this.selectionMode = false});

  @override
  State<ExerciseLibraryPage> createState() => _ExerciseLibraryPageState();
}

class _ExerciseLibraryPageState extends State<ExerciseLibraryPage> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _delete(BuildContext context, ExerciseEntity exercise) async {
    final ok = await confirmAction(context,
        title: 'Remove exercise?'.tr(context),
        message: AppStrings.t(
            context,
            '${exercise.name} will no longer appear in the library. Schedules that already use it keep their own copy.',
            '${exercise.name} আর লাইব্রেরিতে দেখা যাবে না। যেসব শিডিউলে এটি আগে থেকে যোগ করা আছে, সেখানে আগের কপিটাই থাকবে।'));
    if (!ok || !context.mounted) return;
    final error =
        await context.read<ExerciseLibraryCubit>().delete(exercise.id);
    if (context.mounted) {
      showMessage(context, error ?? 'Exercise removed.'.tr(context),
          error: error != null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ExerciseLibraryCubit, ExerciseLibraryState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () => context.read<ExerciseLibraryCubit>().load(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 90),
                children: [
                  ResponsiveCenter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const AppBackButton(),
                          Expanded(
                            child: Text(
                              widget.selectionMode
                                  ? 'Add Exercises'.tr(context)
                                  : 'All Exercises'.tr(context),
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
                        TextField(
                          controller: _searchCtrl,
                          onChanged: (v) =>
                              context.read<ExerciseLibraryCubit>().setSearch(v),
                          decoration: InputDecoration(
                            hintText: 'Search exercises'.tr(context),
                            prefixIcon: const Icon(Icons.search_rounded),
                            isDense: true,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (state is ExerciseLibraryLoaded)
                          SizedBox(
                            height: 34,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                _GroupChip(
                                  label: 'All'.tr(context),
                                  selected: state.muscleGroup == null,
                                  onTap: () => context
                                      .read<ExerciseLibraryCubit>()
                                      .setMuscleGroup(null),
                                ),
                                for (final g in kMuscleGroups)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: _GroupChip(
                                      label: g.tr(context),
                                      selected: state.muscleGroup == g,
                                      onTap: () => context
                                          .read<ExerciseLibraryCubit>()
                                          .setMuscleGroup(g),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 12),
                        switch (state) {
                          ExerciseLibraryLoading() => const Padding(
                              padding: EdgeInsets.symmetric(vertical: 60),
                              child: Center(
                                  child: CircularProgressIndicator(
                                      color: AppColors.purple)),
                            ),
                          ExerciseLibraryFailure(:final message) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 60),
                              child: Column(children: [
                                Icon(Icons.cloud_off_rounded,
                                    size: 44, color: palette.textMuted),
                                const SizedBox(height: 12),
                                Text(message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: palette.textMuted)),
                                const SizedBox(height: 8),
                                TextButton(
                                  onPressed: () => context
                                      .read<ExerciseLibraryCubit>()
                                      .load(),
                                  child: Text('Try again'.tr(context)),
                                ),
                              ]),
                            ),
                          ExerciseLibraryLoaded(
                            :final visible,
                            :final selected
                          ) =>
                            visible.isEmpty
                                ? Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 60),
                                    child: Center(
                                      child: Text(
                                          'No exercises found.'.tr(context),
                                          style: TextStyle(
                                              fontSize: 13,
                                              color: palette.textMuted)),
                                    ),
                                  )
                                : Column(children: [
                                    for (final e in visible)
                                      _ExerciseTile(
                                        exercise: e,
                                        selectionMode: widget.selectionMode,
                                        selected: selected.containsKey(e.id),
                                        onTap: () => widget.selectionMode
                                            ? context
                                                .read<ExerciseLibraryCubit>()
                                                .toggleSelected(e)
                                            : context.push(
                                                AppRoutes.exerciseDetails,
                                                extra: {'exercise': e}),
                                        onEdit: e.editable
                                            ? () => context.push(
                                                AppRoutes.exerciseForm,
                                                extra: {'exercise': e})
                                            : null,
                                        onDelete: e.editable
                                            ? () => _delete(context, e)
                                            : null,
                                      ),
                                  ]),
                        },
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: widget.selectionMode
          ? BlocBuilder<ExerciseLibraryCubit, ExerciseLibraryState>(
              builder: (context, state) {
                final selected = state is ExerciseLibraryLoaded
                    ? state.selected.values.toList()
                    : <ExerciseEntity>[];
                if (selected.isEmpty) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: () => context.pop(selected),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.purple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          AppStrings.t(
                              context,
                              'Add ${selected.length} exercise${selected.length == 1 ? '' : 's'}',
                              '${selected.length}টি exercise যোগ করুন'),
                        ),
                      ),
                    ),
                  ),
                );
              },
            )
          : FloatingActionButton(
              backgroundColor: AppColors.purple,
              onPressed: () => context.push(AppRoutes.exerciseForm),
              child: const Icon(Icons.add_rounded, color: Colors.white),
            ),
    );
  }
}

class _GroupChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _GroupChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.only(right: 0),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: AppColors.purple,
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : palette.textPrimary,
        ),
        showCheckmark: false,
        onSelected: (_) => onTap(),
      ),
    );
  }
}

class _ExerciseTile extends StatelessWidget {
  final ExerciseEntity exercise;
  final bool selectionMode;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const _ExerciseTile({
    required this.exercise,
    required this.selectionMode,
    required this.selected,
    required this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = MuscleGroupStyle.colorFor(exercise.muscleGroup);
    final tintAlpha = context.isDarkTheme ? 0.2 : 0.12;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SurfaceCard(
        padding: EdgeInsets.zero,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(children: [
              if (selectionMode) ...[
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: selected ? AppColors.purple : palette.textMuted,
                ),
                const SizedBox(width: 10),
              ],
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: tintAlpha),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(MuscleGroupStyle.iconFor(exercise.muscleGroup),
                    color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exercise.name,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: palette.textPrimary),
                    ),
                    if (exercise.targetMuscles != null &&
                        exercise.targetMuscles!.isNotEmpty)
                      Text(
                        exercise.targetMuscles!,
                        style:
                            TextStyle(fontSize: 11, color: palette.textMuted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              if (!selectionMode && (onEdit != null || onDelete != null))
                PopupMenuButton<String>(
                  tooltip: 'Actions'.tr(context),
                  onSelected: (a) {
                    if (a == 'edit') onEdit?.call();
                    if (a == 'delete') onDelete?.call();
                  },
                  itemBuilder: (_) => [
                    if (onEdit != null)
                      PopupMenuItem(
                          value: 'edit', child: Text('Edit'.tr(context))),
                    if (onDelete != null)
                      PopupMenuItem(
                          value: 'delete', child: Text('Remove'.tr(context))),
                  ],
                )
              else if (!selectionMode)
                Icon(Icons.chevron_right_rounded, color: palette.textMuted),
            ]),
          ),
        ),
      ),
    );
  }
}
