import 'package:flutter/material.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';

class StatCard extends StatelessWidget {
  const StatCard({
    required this.icon,
    required this.value,
    required this.label,
    this.detail,
    super.key,
  });

  final IconData icon;
  final String value;
  final String label;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: scheme.primary),
            const SizedBox(height: 10),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 13, color: colors.muted)),
            if (detail != null)
              Text(
                detail!,
                style: TextStyle(fontSize: 11.5, color: colors.muted),
              ),
          ],
        ),
      ),
    );
  }
}

class StatSection extends StatelessWidget {
  const StatSection({
    required this.title,
    required this.child,
    this.trailing,
    super.key,
  });

  final String title;
  final Widget child;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (trailing != null)
                    Text(
                      trailing!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// A ranked line: position, artwork, title, play count and a bar showing the
/// count relative to the leader.
class RankedRow extends StatelessWidget {
  const RankedRow({
    required this.rank,
    required this.entry,
    required this.maxPlays,
    this.artwork,
    this.valueLabel,
    super.key,
  });

  final int rank;
  final RankedEntry entry;
  final int maxPlays;
  final ImageProvider? artwork;

  /// Replaces the play count ("3 h 20 m" for listening time).
  final String? valueLabel;

  static String initials(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    return words.take(2).map((w) => w[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text(
              '$rank',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: rank <= 3 ? scheme.primary : colors.muted,
              ),
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(artwork == null ? 22 : 8),
            child: SizedBox.square(
              dimension: 44,
              child: artwork == null
                  ? ColoredBox(
                      color: scheme.primary.withValues(alpha: 0.2),
                      child: Center(
                        child: Text(
                          initials(entry.title),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: scheme.primary,
                          ),
                        ),
                      ),
                    )
                  : Image(image: artwork!, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                if (entry.subtitle != null)
                  Text(
                    entry.subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: colors.muted),
                  ),
                const SizedBox(height: 5),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: maxPlays == 0 ? 0 : entry.plays / maxPlays,
                    minHeight: 4,
                    backgroundColor: colors.surface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            valueLabel ?? '${entry.plays}',
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
        ],
      ),
    );
  }
}

/// Period switch shared by the music and podcast statistics.
class StatPeriodSelector extends StatelessWidget {
  const StatPeriodSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final StatsPeriod selected;
  final ValueChanged<StatsPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SegmentedButton<StatsPeriod>(
        showSelectedIcon: false,
        segments: [
          for (final period in StatsPeriod.values)
            ButtonSegment(value: period, label: Text(context.tr(period.label))),
        ],
        selected: {selected},
        onSelectionChanged: (value) => onChanged(value.first),
      ),
    );
  }
}

/// "3 h 20 m", "2 d 4 h", "45 m".
String formatListeningTime(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  if (hours >= 24) {
    return tr('{d} d {h} h', {'d': duration.inDays, 'h': hours.remainder(24)});
  }
  if (hours > 0) return tr('{h} h {m} m', {'h': hours, 'm': minutes});
  return tr('{m} m', {'m': duration.inMinutes});
}
