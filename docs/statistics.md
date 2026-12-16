# Listening statistics

**Statistics** (a card at the top of Home) shows detailed charts of what you
listen to. It is modelled on the *My Listening* screen of
[Substreamer](https://github.com/ghenry22/substreamer) and works with every
server type.

<p align="center">
  <img src="screenshots/statistics.png" width="40%" alt="Statistics page">
</p>

## What it shows

Pick a period at the top: **7 days, 30 days, 90 days, 1 year, All time**.

| Section | Content |
|---|---|
| Summary cards | Plays (and per active day), listening time, different songs/albums, artists (and how many are new), current and best streak, active days |
| Daily activity | Bar chart per day (up to the last 90 days); tap a bar to read its date and count |
| Listening hours | Plays by hour of day, with the peak hour |
| Day of the week | Plays Monday to Sunday, with the busiest day |
| Last 12 months | Monthly plays over the whole history, whatever period is selected |
| Most played songs / Top artists / Top albums | Ranked with artwork, play count and a bar relative to the leader |
| Genres | Donut chart of the top genres with percentages |
| Listening history | GitHub-style heatmap of the last 26 weeks |
| Recent plays | The last plays with date and time |

## Where the data comes from

Statistics are computed on the device from JellyBox's own play history (the
`SongPlays` and `PlayedSongs` tables), the same history that feeds “On repeat”
and “Frequently played”. A song is recorded when you have listened to it long
enough to count as a scrobble, so skipped tracks are not counted.

- Nothing is sent anywhere; no server support is required.
- History starts when you installed this version of the app; it is kept per
  server account.
- *Listening time* adds up the full length of each counted play; it is an
  estimate, not a stopwatch.
- A *new artist* is one whose first recorded play falls inside the period.
- Radio streams and podcast episodes are excluded.
- A streak survives until the end of the day: with a play yesterday and none
  yet today, it still counts.

The page refreshes by itself when a new play is recorded.

## Technical map

- Computation (pure, unit-tested): `lib/src/domain/stats/listening_stats.dart`
- Query + provider: `PlayHistoryDatabase.allPlays`,
  `lib/src/domain/providers/listening_stats_provider.dart`
- Charts (custom painters, no extra dependency):
  `lib/src/presentation/widgets/stats/stat_charts.dart`
- Page: `lib/src/presentation/pages/stats/stats_page.dart`
- Tests: `test/domain/stats/listening_stats_test.dart`,
  `test/screenshots/feature_screenshots_test.dart`

## Regenerating the screenshots

The images in `docs/screenshots/` are rendered by a widget test with synthetic
data and the bundled fonts:

```bash
FLUTTER_ROOT=$(dirname $(dirname $(which flutter))) \
UPDATE_DOC_SCREENSHOTS=1 flutter test test/screenshots
```

Podcasts are not counted here; they have their own page, see
[Podcast statistics](./podcast-statistics.md).
