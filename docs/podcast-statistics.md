# Podcast statistics

Podcasts have their own statistics, separate from the music ones: an episode
lasts an hour, so what matters is **time**, not play counts. Open them from the
**Podcasts** tab (the chart button) or, on TV, the **Statistics** button.

<p align="center">
  <img src="screenshots/podcast-statistics.png" width="40%" alt="Podcast statistics">
  <img src="screenshots/podcast-statistics-fr.png" width="40%" alt="Statistiques des podcasts (French)">
</p>

## What it shows

Pick a period: **7 days, 30 days, 90 days, 1 year, All time**.

| Section | Content |
|---|---|
| Summary cards | Listening time (and per active day), episodes listened, episodes finished (and the share of those started), episodes in progress, current and best streak, active days |
| Daily listening | Minutes per day (up to the last 90 days); tap a bar to read it |
| Time per show | Donut chart of the shows you spent most time on |
| Most listened shows / episodes | Ranked by time, with the number of episodes for a show |
| Listening hours | Minutes by hour of day, with the peak hour |
| Day of the week | Minutes Monday to Sunday |
| Last 12 months | Monthly minutes over the whole history |
| Listening history | Heatmap of the last 26 weeks |
| Recently listened | The last episodes with the time spent and when |

## Where the data comes from

While an episode plays, JellyBox adds up the **time actually played**: the
position moves by a few seconds at a time while playing. A seek (a big jump)
or a pause adds nothing, so skipping 20 minutes ahead is not counted as
listening. The total is written, in batches of 15 s and on pause, into the
`PodcastListens` table (schema v24): one row per episode and clock hour, with
the episode and show titles so history survives unsubscribing.

*Finished* and *in progress* come from the saved positions
(`PodcastProgress`): an episode is finished when less than 30 s remain or when
you mark it as played.

- Nothing is sent anywhere; it works with every server.
- History starts when you update to this version; it is kept per server
  account and removed with it.
- Hours and days use the device's local time zone.

## Technical map

- Pure computation: `lib/src/domain/stats/podcast_stats.dart`
  (`computePodcastStats`)
- Listening-time tracking: `PodcastProgressRecorder` in
  `lib/src/domain/providers/podcast_provider.dart`
- Storage: `PodcastDatabase.addListen` / `listens`,
  `assets/db/migrations/podcast_listens_v24.sql`
- Provider: `lib/src/domain/providers/podcast_stats_provider.dart`
- Page: `lib/src/presentation/pages/stats/podcast_stats_page.dart`; TV:
  `lib/src/presentation/tv/pages/tv_podcast_stats_page.dart`
- Tests: `test/domain/stats/podcast_stats_test.dart`,
  `test/data/storages/podcast_database_test.dart`,
  `test/domain/providers/podcast_progress_recorder_test.dart`
