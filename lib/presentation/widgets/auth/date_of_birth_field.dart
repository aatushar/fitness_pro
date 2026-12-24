import 'package:flutter/material.dart';

import '../../../core/format/formatters.dart';
import '../../../core/l10n/app_strings.dart';
import '../labeled_text_field.dart';

/// "DATE OF BIRTH" field of the auth forms: tapping it opens a date picker.
/// Shows [value] (or a hint) and reports the picked date through [onChanged].
class DateOfBirthField extends StatefulWidget {
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;

  const DateOfBirthField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<DateOfBirthField> createState() => _DateOfBirthFieldState();
}

class _DateOfBirthFieldState extends State<DateOfBirthField> {
  final _controller = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _show();
  }

  @override
  void didUpdateWidget(DateOfBirthField old) {
    super.didUpdateWidget(old);
    _show();
  }

  /// Written in the chosen language (month name, Bangla digits).
  void _show() {
    final value = widget.value;
    _controller.text = value == null ? '' : formatDate(value);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: widget.value ?? DateTime(now.year - 20, 1, 1),
      firstDate: DateTime(now.year - 100),
      lastDate: now,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      helpText: 'Date of birth'.tr(context),
    );
    if (picked != null) {
      widget.onChanged(DateTime(picked.year, picked.month, picked.day));
    }
  }

  @override
  Widget build(BuildContext context) {
    return LabeledTextField(
      label: 'DATE OF BIRTH'.tr(context),
      controller: _controller,
      icon: Icons.cake_outlined,
      hint: 'Pick your date of birth'.tr(context),
      readOnly: true,
      onTap: _pick,
    );
  }
}
