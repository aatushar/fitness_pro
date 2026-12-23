import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_palette.dart';
import '../../../domain/entities/bmi_category.dart';
import '../../../domain/entities/bmi_record_entity.dart';
import '../../blocs/bmi/bmi_cubit.dart';
import 'bmi_card.dart' show bmiColor;

/// "68" for 68.0, "68.5" otherwise, in the app's digits.
String _kg(double v) => AppStrings.digits(
    v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1));

/// Height, weight and BMI from the member's latest BMI Calculator reading.
/// Needs a [BmiCubit] above it.
class BodyStatsRow extends StatelessWidget {
  const BodyStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return BlocBuilder<BmiCubit, BmiState>(
      builder: (context, state) {
        final latest = state.overview?.latest;
        final stats = [
          (
            '📏',
            latest == null ? '—' : _kg(latest.heightCm),
            'cm'.tr(context),
            'Height'.tr(context),
            palette.textPrimary,
          ),
          (
            '⚖️',
            latest == null ? '—' : _kg(latest.weightKg),
            'kg'.tr(context),
            'Weight'.tr(context),
            palette.textPrimary,
          ),
          (
            '❤️',
            latest == null
                ? '—'
                : AppStrings.digits(latest.bmi.toStringAsFixed(1)),
            '',
            latest == null ? 'BMI'.tr(context) : latest.category.label,
            latest == null ? palette.textPrimary : bmiColor(latest.category),
          ),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < stats.length; i++)
                  Expanded(
                    child: Container(
                      margin:
                          EdgeInsets.only(right: i < stats.length - 1 ? 8 : 0),
                      padding: const EdgeInsets.symmetric(
                          vertical: 14, horizontal: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: palette.border),
                      ),
                      child: Column(children: [
                        Text(stats[i].$1, style: const TextStyle(fontSize: 18)),
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text.rich(
                            TextSpan(children: [
                              TextSpan(
                                text: stats[i].$2,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: stats[i].$5,
                                ),
                              ),
                              if (stats[i].$3.isNotEmpty)
                                TextSpan(
                                  text: ' ${stats[i].$3}',
                                  style: TextStyle(
                                      fontSize: 10, color: palette.textMuted),
                                ),
                            ]),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          stats[i].$4,
                          textAlign: TextAlign.center,
                          style:
                              TextStyle(fontSize: 9, color: palette.textMuted),
                        ),
                      ]),
                    ),
                  ),
              ],
            ),
            if (latest == null && state.status != BmiStatus.loading) ...[
              const SizedBox(height: 8),
              Text(
                AppStrings.t(
                  context,
                  'Calculate your BMI to fill in your body stats.',
                  'বডি স্ট্যাটস দেখতে আপনার BMI হিসাব করুন।',
                ),
                style: TextStyle(fontSize: 11, color: palette.textMuted),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Weight from every saved BMI reading (oldest first), redrawn as soon as a
/// new reading is saved. Needs a [BmiCubit] above it.
class WeightProgressCard extends StatelessWidget {
  const WeightProgressCard({super.key});

  static String _date(DateTime d) => '${d.day}/${d.month}';

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return BlocBuilder<BmiCubit, BmiState>(
      builder: (context, state) {
        final history = state.overview?.history ?? const <BmiRecordEntity>[];
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: palette.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Text(
                    AppStrings.t(
                      context,
                      history.length == 1
                          ? '1 reading'
                          : '${history.length} readings',
                      '${AppStrings.digits('${history.length}')}টি রিডিং',
                    ),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: palette.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.purple.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Weight (kg)'.tr(context),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.purple,
                      ),
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 16),
              if (state.status == BmiStatus.loading && history.isEmpty)
                const SizedBox(
                  height: 100,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (history.isEmpty)
                Text(
                  AppStrings.t(
                    context,
                    'Save your weight in the BMI calculator to start your progress graph.',
                    'প্রগ্রেস গ্রাফ শুরু করতে BMI ক্যালকুলেটরে আপনার ওজন সেভ করুন।',
                  ),
                  style: TextStyle(fontSize: 12, color: palette.textMuted),
                )
              else
                _WeightGraph(history: history, dateOf: _date),
            ],
          ),
        );
      },
    );
  }
}

class _WeightGraph extends StatelessWidget {
  final List<BmiRecordEntity> history;
  final String Function(DateTime) dateOf;
  const _WeightGraph({required this.history, required this.dateOf});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final weights = [for (final r in history) r.weightKg];
    final minW = weights.reduce((a, b) => a < b ? a : b);
    final maxW = weights.reduce((a, b) => a > b ? a : b);
    final start = weights.first;
    final current = weights.last;
    final change = current - start;
    final (healthyMin, healthyMax) =
        BmiCategory.healthyWeightRange(history.last.heightCm);
    final showEveryDate = history.length <= 6;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 100,
          width: double.infinity,
          // Draws in again whenever a new reading arrives.
          child: TweenAnimationBuilder<double>(
            key: ValueKey('${history.length}-${history.last.id}'),
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, t, _) => CustomPaint(
              painter: WeightGraphPainter(
                data: weights,
                minVal: minW - 2,
                maxVal: maxW + 2,
                progress: t,
                lineColor: AppColors.purple,
                fillColor: AppColors.purple.withValues(
                  alpha: context.isDarkTheme ? 0.2 : 0.1,
                ),
                dotBorderColor: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (showEveryDate)
          Row(children: [
            for (var i = 0; i < history.length; i++)
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: history.length == 1
                      ? Alignment.center
                      : i == 0
                          ? Alignment.centerLeft
                          : i == history.length - 1
                              ? Alignment.centerRight
                              : Alignment.center,
                  child: Text(
                    AppStrings.digits(dateOf(history[i].createdAt)),
                    style: TextStyle(fontSize: 9, color: palette.textMuted),
                  ),
                ),
              ),
          ])
        else
          Row(children: [
            Expanded(
              child: Text(AppStrings.digits(dateOf(history.first.createdAt)),
                  style: TextStyle(fontSize: 9, color: palette.textMuted)),
            ),
            Expanded(
              child: Text(AppStrings.digits(dateOf(history.last.createdAt)),
                  textAlign: TextAlign.end,
                  style: TextStyle(fontSize: 9, color: palette.textMuted)),
            ),
          ]),
        const SizedBox(height: 12),
        Row(children: [
          _GraphStat(
            label: 'Start'.tr(context),
            value: '${_kg(start)} ${'kg'.tr(context)}',
            color: palette.textMuted,
          ),
          _GraphStat(
            label: 'Change'.tr(context),
            value: change.abs() < 0.05
                ? '0 ${'kg'.tr(context)}'
                : '${change < 0 ? '↓' : '↑'} ${_kg(change.abs())} ${'kg'.tr(context)}',
            color: change.abs() < 0.05
                ? palette.textMuted
                : change < 0
                    ? AppColors.success
                    : AppColors.warning,
          ),
          _GraphStat(
            label: 'Current'.tr(context),
            value: '${_kg(current)} ${'kg'.tr(context)}',
            color: AppColors.purple,
          ),
          _GraphStat(
            label: 'Healthy range'.tr(context),
            value: AppStrings.digits(
                '${healthyMin.toStringAsFixed(0)}–${healthyMax.toStringAsFixed(0)}'),
            color: AppColors.success,
          ),
        ]),
        if (history.length == 1) ...[
          const SizedBox(height: 8),
          Text(
            AppStrings.t(
              context,
              'Save another BMI reading later to see the trend.',
              'ট্রেন্ড দেখতে পরে আরেকটি BMI রিডিং সেভ করুন।',
            ),
            style: TextStyle(fontSize: 11, color: palette.textMuted),
          ),
        ],
      ],
    );
  }
}

class _GraphStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _GraphStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 9, color: context.palette.textMuted),
        ),
      ]),
    );
  }
}

/// Smooth line + area of [data] (oldest first). [progress] 0→1 reveals it
/// left to right. One reading draws a single dot in the middle.
class WeightGraphPainter extends CustomPainter {
  final List<double> data;
  final double minVal;
  final double maxVal;
  final double progress;
  final Color lineColor;
  final Color fillColor;
  final Color dotBorderColor;

  WeightGraphPainter({
    required this.data,
    required this.minVal,
    required this.maxVal,
    this.progress = 1,
    required this.lineColor,
    required this.fillColor,
    required this.dotBorderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    // Stroke and dot sizes were designed for a 100px-tall graph.
    final scale = size.shortestSide / 100;
    final range = maxVal - minVal;
    double y(double v) => range == 0
        ? size.height / 2
        : size.height - ((v - minVal) / range * size.height);

    final dotRadius = 3.5 * scale;
    final dotFill = Paint()..color = lineColor;
    final dotBorder = Paint()
      ..color = dotBorderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 * scale;

    if (data.length == 1) {
      final p = Offset(size.width / 2, y(data.first));
      canvas.drawCircle(p, dotRadius * progress, dotFill);
      canvas.drawCircle(p, dotRadius * progress, dotBorder);
      return;
    }

    final points = <Offset>[
      for (var i = 0; i < data.length; i++)
        Offset(i / (data.length - 1) * size.width, y(data[i])),
    ];

    canvas.save();
    canvas.clipRect(Rect.fromLTWH(-dotRadius * 2, -dotRadius * 2,
        size.width * progress + dotRadius * 2, size.height + dotRadius * 4));

    // Fill
    final fillPath = Path()..moveTo(points.first.dx, size.height);
    for (final p in points) {
      fillPath.lineTo(p.dx, p.dy);
    }
    fillPath
      ..lineTo(points.last.dx, size.height)
      ..close();
    canvas.drawPath(fillPath, Paint()..color = fillColor);

    // Line
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 2.5 * scale
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      final midX = (points[i - 1].dx + points[i].dx) / 2;
      linePath.cubicTo(midX, points[i - 1].dy, midX, points[i].dy, points[i].dx,
          points[i].dy);
    }
    canvas.drawPath(linePath, linePaint);

    // Dots
    for (final p in points) {
      canvas.drawCircle(p, dotRadius, dotFill);
      canvas.drawCircle(p, dotRadius, dotBorder);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(WeightGraphPainter old) =>
      old.data != data ||
      old.progress != progress ||
      old.minVal != minVal ||
      old.maxVal != maxVal ||
      old.lineColor != lineColor ||
      old.fillColor != fillColor ||
      old.dotBorderColor != dotBorderColor;
}
