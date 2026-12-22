import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/layout/responsive.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/exercise_entity.dart';
import '../../blocs/exercise/exercise_form_cubit.dart';
import '../../widgets/app_back_button.dart';
import '../../widgets/form_dialog.dart';
import '../../../core/l10n/app_strings.dart';

/// Create or edit one library exercise. [existing] is null to create a new
/// one. Needs an [ExerciseFormCubit].
class ExerciseFormPage extends StatefulWidget {
  final ExerciseEntity? existing;
  const ExerciseFormPage({super.key, this.existing});

  @override
  State<ExerciseFormPage> createState() => _ExerciseFormPageState();
}

class _ExerciseFormPageState extends State<ExerciseFormPage> {
  late final _nameCtrl =
      TextEditingController(text: widget.existing?.name ?? '');
  late final _targetCtrl =
      TextEditingController(text: widget.existing?.targetMuscles ?? '');
  late final _equipmentCtrl =
      TextEditingController(text: widget.existing?.equipment ?? '');
  late final _descriptionCtrl =
      TextEditingController(text: widget.existing?.description ?? '');
  late final _instructionsCtrl = TextEditingController(
      text: (widget.existing?.instructions ?? const []).join('\n'));
  late final _safetyCtrl = TextEditingController(
      text: (widget.existing?.safetyTips ?? const []).join('\n'));
  late final _youtubeCtrl =
      TextEditingController(text: widget.existing?.youtubeUrl ?? '');
  late final _modelCtrl =
      TextEditingController(text: widget.existing?.modelUrl ?? '');
  late final _imageCtrl =
      TextEditingController(text: widget.existing?.imageUrl ?? '');
  late String _muscleGroup =
      widget.existing?.muscleGroup ?? kMuscleGroups.first;

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _targetCtrl,
      _equipmentCtrl,
      _descriptionCtrl,
      _instructionsCtrl,
      _safetyCtrl,
      _youtubeCtrl,
      _modelCtrl,
      _imageCtrl
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save(BuildContext context) {
    if (_nameCtrl.text.trim().isEmpty) {
      showMessage(context, 'Enter the exercise name.'.tr(context), error: true);
      return;
    }
    final draft = ExerciseEntity(
      id: widget.existing?.id ?? 0,
      name: _nameCtrl.text.trim(),
      muscleGroup: _muscleGroup,
      targetMuscles: _blankToNull(_targetCtrl.text),
      equipment: _blankToNull(_equipmentCtrl.text),
      description: _blankToNull(_descriptionCtrl.text),
      instructions: _lines(_instructionsCtrl.text),
      safetyTips: _lines(_safetyCtrl.text),
      youtubeUrl: _blankToNull(_youtubeCtrl.text),
      modelUrl: _blankToNull(_modelCtrl.text),
      imageUrl: _blankToNull(_imageCtrl.text),
    );
    final cubit = context.read<ExerciseFormCubit>();
    widget.existing == null ? cubit.create(draft) : cubit.update(draft);
  }

  static String? _blankToNull(String v) => v.trim().isEmpty ? null : v.trim();
  static List<String> _lines(String v) =>
      v.split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();

  InputDecoration _decoration(String label, {String? hint}) => InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      );

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return BlocListener<ExerciseFormCubit, ExerciseFormState>(
      listener: (context, state) {
        if (state is ExerciseFormSuccess) context.pop(state.exercise);
        if (state is ExerciseFormFailure) {
          showMessage(context, state.message, error: true);
        }
      },
      child: Scaffold(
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
                        widget.existing == null
                            ? 'Add Exercise'.tr(context)
                            : 'Edit Exercise'.tr(context),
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
                  const SizedBox(height: 20),
                  TextField(
                      controller: _nameCtrl,
                      decoration: _decoration('Exercise name'.tr(context))),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _muscleGroup,
                    isExpanded: true,
                    decoration: _decoration('Muscle group'.tr(context)),
                    items: [
                      for (final g in kMuscleGroups)
                        DropdownMenuItem(value: g, child: Text(g.tr(context))),
                    ],
                    onChanged: (v) =>
                        setState(() => _muscleGroup = v ?? _muscleGroup),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _targetCtrl,
                      decoration: _decoration('Target muscles'.tr(context),
                          hint: 'e.g. Chest, Shoulders, Triceps'.tr(context))),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _equipmentCtrl,
                      decoration: _decoration('Equipment'.tr(context),
                          hint: 'e.g. Dumbbell'.tr(context))),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _descriptionCtrl,
                      maxLines: 2,
                      decoration: _decoration('Description'.tr(context))),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _instructionsCtrl,
                      maxLines: 5,
                      decoration: _decoration('Instructions'.tr(context),
                          hint: AppStrings.t(context, 'One step per line',
                              'প্রতি লাইনে একটি ধাপ'))),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _safetyCtrl,
                      maxLines: 3,
                      decoration: _decoration('Safety tips'.tr(context),
                          hint: AppStrings.t(context, 'One tip per line',
                              'প্রতি লাইনে একটি পরামর্শ'))),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _youtubeCtrl,
                      decoration: _decoration('YouTube video link'.tr(context),
                          hint: 'https://youtube.com/watch?v=...')),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _modelCtrl,
                      decoration: _decoration(AppStrings.t(
                          context,
                          '3D model link (.glb/.gltf)',
                          '3D মডেল লিংক (.glb/.gltf)'))),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _imageCtrl,
                      decoration: _decoration('Image link'.tr(context))),
                  const SizedBox(height: 20),
                  BlocBuilder<ExerciseFormCubit, ExerciseFormState>(
                    builder: (context, state) {
                      final saving = state is ExerciseFormSaving;
                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: saving ? null : () => _save(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.purple,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          child: saving
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2, color: Colors.white),
                                )
                              : FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text('Save'.tr(context))),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
