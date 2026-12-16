import 'package:jplayer/src/l10n/app_language.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:jplayer/src/data/backend/stream_source.dart';
import 'package:jplayer/src/domain/providers/listening_stats_provider.dart';
import 'package:jplayer/src/domain/stats/listening_stats.dart';
import 'package:jplayer/src/presentation/themes/app_colors.dart';
import 'package:jplayer/src/presentation/utils/utils.dart';
import 'package:jplayer/src/presentation/widgets/page_back_button.dart';
import 'package:jplayer/src/presentation/widgets/scrollable_page_scaffold.dart';
import 'package:jplayer/src/presentation/widgets/stats/stat_charts.dart';
import 'package:jplayer/src/presentation/widgets/stats/stat_widgets.dart';
import 'package:jplayer/src/providers/image_service_provider.dart';

String _hourLabel(int hour) =>
    DateFormat.j().format(DateTime(2000, 1, 1, hour));

class StatsPage extends ConsumerStatefulWidget {
  const StatsPage({super.key});

  @override
  ConsumerState<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends ConsumerState<StatsPage> {
  StatsPeriod _period = StatsPeriod.month;

  @override
  Widget build(BuildContext context) {
    final device = DeviceType.fromScreenSize(MediaQuery.sizeOf(context));
    final pad = device.isMobile ? 16.0 : 30.0;
    final stats = ref.watch(listeningStatsProvider(_period));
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
                    Text(
                      context.tr('Statistics'),
                      style: TextStyle(
                        fontSize: device.isMobile ? 26 : 34,
                        fontWeight: FontWeight.w600,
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
          data: (data) => data.allTimePlays == 0
              ? [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.insights, size: 64, color: colors.muted),
                            const SizedBox(height: 16),
                            Text(
                              context.tr('No listening history yet'),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              context.tr(
                                'Play some music: every song you listen to is '
                                'recorded on this device and shows up here.',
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
                    sliver: SliverToBoxAdapter(child: _Body(stats: data)),
                  ),
                ],
        ),
      ],
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.stats});

  final ListeningStats stats;

  List<Widget> _ranked(
    WidgetRef ref,
    List<RankedEntry> entries, {
    required bool artwork,
    ImageKind kind = ImageKind.primary,
  }) {
    final images = ref.read(imageServiceProvider);
    final max = entries.isEmpty ? 0 : entries.first.plays;
    return [
      for (var i = 0; i < entries.length; i++)
        RankedRow(
          rank: i + 1,
          entry: entries[i],
          maxPlays: max,
          artwork: artwork && entries[i].cover != null
              ? images.itemImage(entries[i].cover!, kind: kind, size: 120)
              : null,
        ),
    ];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.from(context);
    final width = MediaQuery.sizeOf(context).width;
    final columns = width > 900 ? 3 : 2;
    final dayFormat = DateFormat.MMMEd();
    final monthFormat = DateFormat.yMMM();
    final today = DateTime.now();

    final tiles = [
      StatCard(
        icon: Icons.music_note,
        value: NumberFormat.decimalPattern().format(stats.totalPlays),
        label: context.tr('Plays'),
        detail: context.tr('{count} per active day', {
          'count': stats.playsPerActiveDay.toStringAsFixed(1),
        }),
      ),
      StatCard(
        icon: Icons.schedule,
        value: formatListeningTime(stats.listeningTime),
        label: context.tr('Listening time'),
      ),
      StatCard(
        icon: Icons.library_music_outlined,
        value: '${stats.uniqueSongs}',
        label: context.tr('Different songs'),
        detail: trn(stats.uniqueAlbums, '{count} album', '{count} albums'),
      ),
      StatCard(
        icon: Icons.people_outline,
        value: '${stats.uniqueArtists}',
        label: context.tr('Artists'),
        detail: context.tr('{count} new', {'count': stats.newArtists}),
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

    final daily = stats.dailyActivity;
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
                'No plays in the last {period}. Pick a longer period above.',
                {'period': context.tr(stats.period.label)},
              ),
              style: TextStyle(color: colors.muted),
            ),
          )
        else ...[
          StatSection(
            title: context.tr('Daily activity'),
            child: StatBarChart(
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
          StatSection(
            title: context.tr('Listening hours'),
            trailing: context.tr('Peak {hour}', {
              'hour': _hourLabel(stats.peakHour),
            }),
            child: StatBarChart(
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
            highlight: stats.monthlyActivity.length - 1,
            bars: [
              for (final month in stats.monthlyActivity)
                StatBar(
                  value: month.count,
                  label: DateFormat.MMM().format(month.day),
                  caption: monthFormat.format(month.day),
                ),
            ],
          ),
        ),
        if (stats.topSongs.isNotEmpty) ...[
          StatSection(
            title: context.tr('Most played songs'),
            child: Column(
              children: _ranked(ref, stats.topSongs, artwork: true),
            ),
          ),
          StatSection(
            title: context.tr('Top artists'),
            child: Column(
              children: _ranked(ref, stats.topArtists, artwork: false),
            ),
          ),
          if (stats.topAlbums.isNotEmpty)
            StatSection(
              title: context.tr('Top albums'),
              child: Column(
                children: _ranked(
                  ref,
                  stats.topAlbums,
                  artwork: true,
                  kind: ImageKind.album,
                ),
              ),
            ),
          StatSection(
            title: context.tr('Genres'),
            child: StatDonut(slices: stats.genres),
          ),
        ],
        StatSection(
          title: context.tr('Listening history'),
          trailing: context.tr('Last 26 weeks'),
          child: StatHeatmap(counts: stats.heatmap, today: today),
        ),
        if (stats.recent.isNotEmpty)
          StatSection(
            title: context.tr('Recent plays'),
            child: Column(
              children: [
                for (final play in stats.recent.take(10))
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image(
                            image: ref
                                .read(imageServiceProvider)
                                .itemImage(play.song, size: 80),
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                play.song.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${play.song.artistLabel} · '
                                '${play.song.albumName ?? ''}',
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
                            play.playedAt.toLocal(),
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
