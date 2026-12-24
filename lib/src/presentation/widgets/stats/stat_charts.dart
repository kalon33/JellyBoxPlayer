import 'package:jplayer/src/l10n/intl_message.dart';

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';

/// Categorical palette for genre slices (fixed, readable on dark and light).
const statPalette = <Color>[
  Color(0xFF6366F1),
  Color(0xFFF59E0B),
  Color(0xFF10B981),
  Color(0xFFEF4444),
  Color(0xFF8B5CF6),
  Color(0xFFEC4899),
  Color(0xFF14B8A6),
  Color(0xFFF97316),
];

class StatBar {
  const StatBar({required this.value, required this.label, this.caption});

  final int value;

  /// Axis label; empty to skip.
  final String label;

  /// Shown above the chart when the bar is tapped.
  final String? caption;
}

/// Vertical bars with a tap-to-read caption. [highlight] is drawn in the
/// accent colour (peak hour, today, …).
class StatBarChart extends StatefulWidget {
  const StatBarChart({
    required this.bars,
    this.highlight,
    this.height = 140,
    this.unit = 'plays',
    super.key,
  });

  final List<StatBar> bars;
  final int? highlight;
  final double height;
  final String unit;

  @override
  State<StatBarChart> createState() => _StatBarChartState();
}

class _StatBarChartState extends State<StatBarChart> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final scheme = Theme.of(context).colorScheme;
    final selected = _selected;
    final bars = widget.bars;
    final caption = selected != null && selected < bars.length
        ? '${bars[selected].caption ?? bars[selected].label} · '
              '${bars[selected].value} ${context.tr(widget.unit)}'
        : ' ';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(caption, style: TextStyle(fontSize: 12, color: colors.muted)),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) => GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (details) {
              if (bars.isEmpty) return;
              final slot = constraints.maxWidth / bars.length;
              setState(
                () => _selected = (details.localPosition.dx / slot)
                    .floor()
                    .clamp(0, bars.length - 1),
              );
            },
            child: CustomPaint(
              size: Size(constraints.maxWidth, widget.height),
              painter: _BarPainter(
                bars: bars,
                highlight: widget.highlight,
                selected: selected,
                base: scheme.primary.withValues(alpha: 0.45),
                accent: scheme.primary,
                selectedColor: scheme.onSurface,
                labelColor: colors.muted,
                grid: colors.card,
                fontFamily: DefaultTextStyle.of(context).style.fontFamily,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BarPainter extends CustomPainter {
  _BarPainter({
    required this.bars,
    required this.highlight,
    required this.selected,
    required this.base,
    required this.accent,
    required this.selectedColor,
    required this.labelColor,
    required this.grid,
    required this.fontFamily,
  });

  final String? fontFamily;
  final List<StatBar> bars;
  final int? highlight;
  final int? selected;
  final Color base;
  final Color accent;
  final Color selectedColor;
  final Color labelColor;
  final Color grid;

  @override
  void paint(Canvas canvas, Size size) {
    if (bars.isEmpty) return;
    const labelBand = 18.0;
    final plotHeight = size.height - labelBand;
    final maxValue = bars.map((b) => b.value).fold<int>(1, math.max);
    final slot = size.width / bars.length;
    final barWidth = math.max(2.0, slot * 0.64);
    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (final fraction in const [0.0, 0.5, 1.0]) {
      final y = plotHeight * (1 - fraction);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    for (var i = 0; i < bars.length; i++) {
      final bar = bars[i];
      final h = bar.value == 0
          ? 0.0
          : math.max(2.0, plotHeight * bar.value / maxValue);
      final x = i * slot + (slot - barWidth) / 2;
      final rect = RRect.fromRectAndCorners(
        Rect.fromLTWH(x, plotHeight - h, barWidth, h),
        topLeft: const Radius.circular(3),
        topRight: const Radius.circular(3),
      );
      final color = i == selected
          ? selectedColor
          : (i == highlight ? accent : base);
      canvas.drawRRect(rect, Paint()..color = color);
      if (bar.label.isNotEmpty) {
        final painter = TextPainter(
          text: TextSpan(
            text: bar.label,
            style: TextStyle(
              fontSize: 10,
              color: labelColor,
              fontFamily: fontFamily,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        final dx = (x + barWidth / 2 - painter.width / 2).clamp(
          0.0,
          size.width - painter.width,
        );
        painter.paint(canvas, Offset(dx, plotHeight + 4));
      }
    }
  }

  @override
  bool shouldRepaint(_BarPainter old) =>
      old.bars != bars ||
      old.selected != selected ||
      old.highlight != highlight ||
      old.base != base;
}

/// Donut chart with its legend, for genre shares.
class StatDonut extends StatelessWidget {
  const StatDonut({required this.slices, this.size = 150, super.key});

  final List<GenreShare> slices;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final total = slices.fold<int>(0, (sum, s) => sum + s.plays);
    if (total == 0) {
      return Text(
        context.tr('No data yet.'),
        style: TextStyle(color: colors.muted),
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox.square(
          dimension: size,
          child: CustomPaint(
            painter: _DonutPainter([
              for (final s in slices) s.plays.toDouble(),
            ], track: colors.card),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < slices.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: statPalette[i % statPalette.length],
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          slices[i].name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                      Text(
                        '${(100 * slices[i].plays / total).round()}%',
                        style: TextStyle(fontSize: 12, color: colors.muted),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.values, {required this.track});

  final List<double> values;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<double>(0, (a, b) => a + b);
    final stroke = size.width * 0.2;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = track,
    );
    var start = -math.pi / 2;
    const gap = 0.03;
    for (var i = 0; i < values.length; i++) {
      final sweep = values[i] / total * math.pi * 2;
      canvas.drawArc(
        rect,
        start + gap / 2,
        math.max(0.001, sweep - gap),
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeCap = StrokeCap.butt
          ..color = statPalette[i % statPalette.length],
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) => old.values != values;
}

/// GitHub-style calendar: one column per week, Monday at the top.
class StatHeatmap extends StatelessWidget {
  const StatHeatmap({
    required this.counts,
    required this.today,
    this.weeks = 26,
    super.key,
  });

  final Map<DateTime, int> counts;
  final DateTime today;
  final int weeks;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        const monthBand = 16.0;
        final cell = math.min(
          18.0,
          (constraints.maxWidth - (weeks - 1) * 3) / weeks,
        );
        final height = monthBand + 7 * cell + 6 * 3;
        return CustomPaint(
          size: Size(constraints.maxWidth, height),
          painter: _HeatmapPainter(
            counts: counts,
            today: DateTime(today.year, today.month, today.day),
            weeks: weeks,
            cell: cell,
            empty: colors.card,
            full: scheme.primary,
            label: colors.muted,
            fontFamily: DefaultTextStyle.of(context).style.fontFamily,
          ),
        );
      },
    );
  }
}

class _HeatmapPainter extends CustomPainter {
  _HeatmapPainter({
    required this.counts,
    required this.today,
    required this.weeks,
    required this.cell,
    required this.empty,
    required this.full,
    required this.label,
    required this.fontFamily,
  });

  final String? fontFamily;
  final Map<DateTime, int> counts;
  final DateTime today;
  final int weeks;
  final double cell;
  final Color empty;
  final Color full;
  final Color label;

  @override
  void paint(Canvas canvas, Size size) {
    const gap = 3.0;
    const top = 16.0;
    final maxCount = counts.values.fold<int>(1, math.max);
    // Column 0 starts on the Monday `weeks - 1` weeks before this week's.
    final thisMonday = DateTime(
      today.year,
      today.month,
      today.day - (today.weekday - 1),
    );
    final first = DateTime(
      thisMonday.year,
      thisMonday.month,
      thisMonday.day - 7 * (weeks - 1),
    );
    var lastMonth = -1;
    for (var w = 0; w < weeks; w++) {
      final weekStart = DateTime(first.year, first.month, first.day + 7 * w);
      if (weekStart.month != lastMonth && weekStart.day <= 7) {
        lastMonth = weekStart.month;
        final painter = TextPainter(
          text: TextSpan(
            text: DateFormat.MMM().format(weekStart),
            style: TextStyle(
              fontSize: 10,
              color: label,
              fontFamily: fontFamily,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        painter.paint(canvas, Offset(w * (cell + gap), 0));
      }
      for (var d = 0; d < 7; d++) {
        final day = DateTime(
          weekStart.year,
          weekStart.month,
          weekStart.day + d,
        );
        if (day.isAfter(today)) continue;
        final count = counts[day] ?? 0;
        final level = count == 0 ? 0.0 : 0.25 + 0.75 * (count / maxCount);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * (cell + gap), top + d * (cell + gap), cell, cell),
            const Radius.circular(3),
          ),
          Paint()..color = Color.lerp(empty, full, level)!,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_HeatmapPainter old) =>
      old.counts != counts || old.today != today || old.full != full;
}
