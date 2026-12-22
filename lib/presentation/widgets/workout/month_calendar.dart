import 'package:flutter/material.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';

bool _sameDate(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

const _weekdayLettersEn = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
const _weekdayLettersBn = ['সো', 'ম', 'বু', 'বৃ', 'শু', 'শ', 'র'];

/// A Monday-first month grid: a weekday header row, then one cell per date
/// (blank-padded so the 1st lands under its real weekday). Tapping a date
/// calls [onSelect]; [dotColorFor] paints a small status dot under a date's
/// number (e.g. done/pending), and [isOutOfRange] dims dates the plan
/// doesn't cover.
class MonthCalendarGrid extends StatelessWidget {
  final DateTime month;
  final DateTime? selectedDate;
  final DateTime today;
  final ValueChanged<DateTime>? onSelect;
  final Color? Function(DateTime date)? dotColorFor;
  final bool Function(DateTime date)? isOutOfRange;

  const MonthCalendarGrid({
    super.key,
    required this.month,
    required this.today,
    this.selectedDate,
    this.onSelect,
    this.dotColorFor,
    this.isOutOfRange,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isBangla = AppStrings.of(context) == AppLanguage.bangla;
    final first = DateTime(month.year, month.month, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    // DateTime.weekday: Monday=1..Sunday=7; we want a Monday-first grid.
    final leading = first.weekday - 1;
    final cells = <DateTime?>[
      for (var i = 0; i < leading; i++) null,
      for (var d = 1; d <= daysInMonth; d++)
        DateTime(month.year, month.month, d),
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final letters = isBangla ? _weekdayLettersBn : _weekdayLettersEn;

    return Column(
      children: [
        Row(
          children: [
            for (final l in letters)
              Expanded(
                child: Center(
                  child: Text(
                    l,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: palette.textMuted),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        for (var row = 0; row < cells.length ~/ 7; row++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                for (var col = 0; col < 7; col++)
                  Expanded(
                      child: _Cell(
                    date: cells[row * 7 + col],
                    today: today,
                    selected: selectedDate != null &&
                        cells[row * 7 + col] != null &&
                        _sameDate(selectedDate!, cells[row * 7 + col]!),
                    dotColor: cells[row * 7 + col] == null
                        ? null
                        : dotColorFor?.call(cells[row * 7 + col]!),
                    outOfRange: cells[row * 7 + col] == null
                        ? false
                        : (isOutOfRange?.call(cells[row * 7 + col]!) ?? false),
                    onTap: cells[row * 7 + col] == null ? null : onSelect,
                  )),
              ],
            ),
          ),
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  final DateTime? date;
  final DateTime today;
  final bool selected;
  final Color? dotColor;
  final bool outOfRange;
  final ValueChanged<DateTime>? onTap;

  const _Cell({
    required this.date,
    required this.today,
    required this.selected,
    required this.dotColor,
    required this.outOfRange,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final d = date;
    if (d == null) return const AspectRatio(aspectRatio: 1, child: SizedBox());

    final isToday = _sameDate(d, today);
    final (bg, fg) = switch (true) {
      _ when selected => (AppColors.purple, Colors.white),
      _ when outOfRange => (
          Colors.transparent,
          palette.textMuted.withValues(alpha: 0.4)
        ),
      _ => (Colors.transparent, palette.textPrimary),
    };

    return AspectRatio(
      aspectRatio: 1,
      child: GestureDetector(
        onTap: onTap == null ? null : () => onTap!(d),
        child: Container(
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: isToday && !selected
                ? Border.all(color: AppColors.purple, width: 1.4)
                : null,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppStrings.digits('${d.day}'),
                  style: TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700, color: fg),
                ),
                if (dotColor != null) ...[
                  const SizedBox(height: 2),
                  Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                        color: selected ? Colors.white : dotColor,
                        shape: BoxShape.circle),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
