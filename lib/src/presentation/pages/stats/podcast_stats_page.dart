import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:jplayer/src/domain/providers/providers.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/domain/stats/podcast_stats.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';
import 'package:jplayer/src/presentation/utils/utils.dart';
import 'package:jplayer/src/presentation/widgets/page_back_button.dart';
import 'package:jplayer/src/presentation/widgets/scrollable_page_scaffold.dart';
import 'package:jplayer/src/presentation/widgets/stats/stat_charts.dart';
import 'package:jplayer/src/presentation/widgets/stats/stat_widgets.dart';

String _hourLabel(int hour) =>
    DateFormat.j().format(DateTime(2000, 1, 1, hour));

/// Listening statistics for podcasts, separate from the music ones: time is
/// what matters here (an episode lasts an hour), not play counts.
class PodcastStatsPage extends ConsumerStatefulWidget {
  const PodcastStatsPage({super.key});

  @override
  ConsumerState<PodcastStatsPage> createState() => _PodcastStatsPageState();
}

class _PodcastStatsPageState extends ConsumerState<PodcastStatsPage> {
  StatsPeriod _period = StatsPeriod.month;

  @override
  Widget build(BuildContext context) {
    final device = DeviceType.fromScreenSize(MediaQuery.sizeOf(context));
    final pad = device.isMobile ? 16.0 : 30.0;
    final stats = ref.watch(podcastStatsProvider(_period));
    final colors = AppColors.from(context);

    return ScrollablePageScaffold(
      useGradientBackground: true,
      contentPadding: EdgeInsets.only(
        top: MediaQuery.paddingOf(context).top + 12,
        bottom: 30,
      ),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: pad),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const PageBackButton(),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        context.tr('Podcast statistics'),
                        style: TextStyle(
                          fontSize: device.isMobile ? 24 : 34,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                StatPeriodSelector(
                  selected: _period,
                  onChanged: (value) => setState(() => _period = value),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        ...stats.when(
          loading: () => [
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
          error: (error, _) => [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  context.tr('Could not load statistics: {error}', {
                    'error': error,
                  }),
                ),
              ),
            ),
          ],
          data: (data) => data.allTimeListened == Duration.zero
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.podcasts, size: 64, color: colors.muted),
                            const SizedBox(height: 16),
                            Text(
                              context.tr('No podcast listening yet'),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.tr(
                                'Listen to an episode: the time you spend on '
                                'each show is recorded on this device and '
                                'shows up here.',
                              ),
                              textAlign: TextAlign.center,
                              style: TextStyle(color: colors.muted),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ]
              : [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: pad),
                    sliver: SliverToBoxAdapter(
                      child: PodcastStatsBody(stats: data),
                    ),
                  ),
                ],
        ),
      ],
    );
  }
}

/// The cards and charts, shared with the screenshot test and the TV page.
class PodcastStatsBody extends StatelessWidget {
  const PodcastStatsBody({required this.stats, super.key});

  final PodcastStats stats;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.from(context);
    final width = MediaQuery.sizeOf(context).width;
    final columns = width > 900 ? 3 : 2;
    final dayFormat = DateFormat.MMMEd();
    final monthFormat = DateFormat.yMMM();
    final unit = context.tr('min');
    final completion = stats.completionRate;

    final tiles = [
      StatCard(
        icon: Icons.headphones_outlined,
        value: formatListeningTime(stats.listened),
        label: context.tr('Listening time'),
        detail: context.tr('{time} per active day', {
          'time': formatListeningTime(stats.perActiveDay),
        }),
      ),
      StatCard(
        icon: Icons.podcasts,
        value: '${stats.episodesStarted}',
        label: context.tr('Episodes listened'),
        detail: trn(stats.shows, '{count} show', '{count} shows'),
      ),
      StatCard(
        icon: Icons.check_circle_outline,
        value: '${stats.episodesCompleted}',
        label: context.tr('Episodes finished'),
        detail: completion == null
            ? null
            : context.tr('{percent}% of those started', {
                'percent': (completion * 100).round(),
              }),
      ),
      StatCard(
        icon: Icons.pause_circle_outline,
        value: '${stats.episodesInProgress}',
        label: context.tr('In progress'),
        detail: context.tr('Waiting to be resumed'),
      ),
      StatCard(
        icon: Icons.local_fire_department_outlined,
        value: context.tr('{d} d', {'d': stats.currentStreak}),
        label: context.tr('Current streak'),
        detail: context.tr('Best: {d} d', {'d': stats.longestStreak}),
      ),
      StatCard(
        icon: Icons.event_available_outlined,
        value: '${stats.activeDays}',
        label: context.tr('Active days'),
      ),
    ];

    final daily = stats.dailyMinutes;
    final dailyLabelEvery = daily.length > 30
        ? 14
        : (daily.length > 10 ? 5 : 1);
    final weekdayNames = [
      for (var i = 0; i < 7; i++)
        DateFormat.E().format(DateTime(2024, 1, 1 + i)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: width > 900 ? 2.2 : 1.55,
          children: tiles,
        ),
        const SizedBox(height: 16),
        if (stats.isEmpty)
          StatSection(
            title: context.tr('Nothing in this period'),
            child: Text(
              context.tr(
                'No podcast listening in the last {period}. '
                'Pick a longer period above.',
                {'period': context.tr(stats.period.label)},
              ),
              style: TextStyle(color: colors.muted),
            ),
          )
        else ...[
          StatSection(
            title: context.tr('Daily listening'),
            trailing: context.tr('Minutes per day'),
            child: StatBarChart(
              unit: unit,
              highlight: daily.length - 1,
              bars: [
                for (var i = 0; i < daily.length; i++)
                  StatBar(
                    value: daily[i].count,
                    label: (daily.length - 1 - i) % dailyLabelEvery == 0
                        ? DateFormat.Md().format(daily[i].day)
                        : '',
                    caption: dayFormat.format(daily[i].day),
                  ),
              ],
            ),
          ),
          if (stats.showShares.isNotEmpty)
            StatSection(
              title: context.tr('Time per show'),
              child: StatDonut(
                slices: [
                  for (final share in stats.showShares)
                    GenreShare(share.name, share.minutes),
                ],
              ),
            ),
          StatSection(
            title: context.tr('Most listened shows'),
            child: _Ranking(entries: stats.topShows),
          ),
          StatSection(
            title: context.tr('Most listened episodes'),
            child: _Ranking(entries: stats.topEpisodes.take(5).toList()),
          ),
          StatSection(
            title: context.tr('Listening hours'),
            trailing: context.tr('Peak {hour}', {
              'hour': _hourLabel(stats.peakHour),
            }),
            child: StatBarChart(
              unit: unit,
              highlight: stats.peakHour,
              bars: [
                for (var h = 0; h < 24; h++)
                  StatBar(
                    value: stats.hourly[h],
                    label: h % 3 == 0 ? _hourLabel(h) : '',
                    caption: _hourLabel(h),
                  ),
              ],
            ),
          ),
          StatSection(
            title: context.tr('Day of the week'),
            trailing: context.tr('Most: {day}', {
              'day': weekdayNames[stats.peakWeekday],
            }),
            child: StatBarChart(
              unit: unit,
              highlight: stats.peakWeekday,
              bars: [
                for (var d = 0; d < 7; d++)
                  StatBar(value: stats.weekday[d], label: weekdayNames[d]),
              ],
            ),
          ),
        ],
        StatSection(
          title: context.tr('Last 12 months'),
          child: StatBarChart(
            unit: unit,
            highlight: stats.monthlyMinutes.length - 1,
            bars: [
              for (final month in stats.monthlyMinutes)
                StatBar(
                  value: month.count,
                  label: DateFormat.MMM().format(month.day),
                  caption: monthFormat.format(month.day),
                ),
            ],
          ),
        ),
        StatSection(
          title: context.tr('Listening history'),
          trailing: context.tr('Last 26 weeks'),
          child: StatHeatmap(counts: stats.heatmap, today: DateTime.now()),
        ),
        if (stats.recent.isNotEmpty)
          StatSection(
            title: context.tr('Recently listened'),
            child: Column(
              children: [
                for (final listen in stats.recent.take(8))
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                listen.episodeTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${listen.channelTitle} · '
                                '${formatListeningTime(listen.listened)}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          DateFormat.MMMd().add_Hm().format(
                            listen.at.toLocal(),
                          ),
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

class _Ranking extends StatelessWidget {
  const _Ranking({required this.entries});

  final List<RankedEntry> entries;

  @override
  Widget build(BuildContext context) {
    final max = entries.isEmpty ? 0 : entries.first.plays;
    return Column(
      children: [
        for (var i = 0; i < entries.length; i++)
          RankedRow(
            rank: i + 1,
            entry: entries[i],
            maxPlays: max,
            valueLabel: formatListeningTime(entries[i].listened),
          ),
      ],
    );
  }
}
