# Podcasts

JellyBox has a **Podcasts** tab (next to Home and Browse) for shows that are not
music: a list of subscriptions, the latest episodes, per-show episode lists and
automatic resume.

<p align="center">
  <img src="screenshots/podcasts-home.png" width="30%" alt="Podcasts tab: latest episodes and subscriptions">
  <img src="screenshots/podcasts-episodes.png" width="30%" alt="Episode list with resume progress">
  <img src="screenshots/podcasts-add.png" width="30%" alt="Add a podcast dialog">
</p>

> **The Podcasts tab only appears when the connected server implements
> podcasts** (a Subsonic/OpenSubsonic server that answers `getPodcasts`; on
> Navidrome that means a podcast plugin is configured). On a server without
> podcast support the tab, and its TV entry, are hidden. While JellyBox is
> still checking, or cannot reach the server, the tab stays hidden.

## Where podcasts live

A subscription is stored in one of two places. The tab shows both together.

| | On the server | On this device |
|---|---|---|
| Needs | A server implementing the OpenSubsonic podcast endpoints: Navidrome with podcast support and a podcast plugin, Airsonic-Advanced, gonic, … | Any server, even none: only the feed's own host is contacted |
| Add / remove | `createPodcastChannel`, `deletePodcastChannel` (**administrators only** on Navidrome) | Stored in JellyBox's local database |
| Episodes | Streamed by the server with `stream?id=<episode id>` | Read from the RSS feed on demand, streamed straight from the enclosure URL |
| Position saved | Locally (and as a server bookmark when the id is a library file) | Locally |

### Navidrome

JellyBox is written against the Navidrome podcast implementation
(`server/subsonic/api.go`, `core/podcast`, `plugins/capabilities/podcast.yaml`):

- The endpoints answer only when a **podcast plugin** is configured. Without
  one every call fails with the generic Subsonic error *“Podcast support
  requires a podcast plugin to be configured”*. JellyBox probes `getPodcasts`,
  recognises that message (as well as 501/404/405 from servers that lack the
  feature entirely) and then keeps your feeds on the device and says so.
- Episode ids start with `ep-`. `stream?id=ep-…` proxies the publisher's audio
  (Range requests, gzip) so an episode plays **without being downloaded**;
  JellyBox therefore plays every episode that is not `error`, `deleted` or
  `skipped`. *Download on server* / *Delete from server* are still offered.
- `scrobble` and now-playing are ignored for `ep-` ids. OpenSubsonic bookmarks
  (`createBookmark`/`getBookmarks`) are defined for *media files*, and
  Navidrome builds `getBookmarks` from its `media_file` table, so an `ep-`
  episode cannot be read back from a bookmark: its resume position stays on
  the device. An episode the server has downloaded into the library (a
  `streamId` that is a media file) does get a server bookmark.
- `createPodcastChannel`, `refreshPodcasts`, `downloadPodcastEpisode`,
  `deletePodcastChannel` and `deletePodcastEpisode` are **admin-only** on
  Navidrome (like internet-radio management). JellyBox reads the account's
  roles with `getUser` (`adminRole` or `podcastRole`): without either, the
  server options are hidden (*On the server* in the add dialog, server
  *Remove*, *Download/Delete on server*, server refresh) and the feed is added
  *On this device* instead. If the roles cannot be read the buttons stay and
  the server decides, answering *“Only server administrators can do that”*.
  A server that grants `podcastRole` to non-admins is honoured automatically.
- Covers (`pc-<id>`) go through `getCoverArt`; an absolute `coverArt` URL or
  `originalImageUrl` is used as is.

> The code was written from the Navidrome sources, not against a running
> server: it could not be tested on a live instance.

## OpenSubsonic calls used

| Purpose | Endpoint |
|---|---|
| Detect support, list shows and episodes | `getPodcasts` (`includeEpisodes`, `id`) |
| Newest episodes across shows | `getNewestPodcasts` |
| Add / remove a show | `createPodcastChannel` / `deletePodcastChannel` |
| Ask the server to re-read feeds | `refreshPodcasts` |
| Download / delete an episode on the server | `downloadPodcastEpisode` / `deletePodcastEpisode` |
| Resume position (library ids only) | `getBookmarks`, `createBookmark`, `deleteBookmark` |

Episode states follow the spec (`new`, `downloading`, `completed`, `error`,
`deleted`, `skipped`).

## Using it

- **Add**: the **+** button, paste the RSS address (`feed://` and
  scheme-less addresses are accepted). When the server supports podcasts you
  choose *On the server* or *On this device*.
- **Remove**: long-press a show, or its **⋯** menu. For a server show this also
  removes its downloaded episodes from the server (you are asked first).
- **Refresh**: the refresh button (asks the server to re-read its feeds, then
  reloads). Local feeds are re-read whenever you open them.
- **Play / resume**: tap an episode. If you stopped partway it continues from
  there. A progress bar and “N min left” show where you are, a check mark
  means played.
- **Mark as played / unplayed** from the episode's **⋮** menu.

## How the position is saved

While an episode plays, JellyBox writes its position to the local database
every 10 seconds, when you pause or stop, and when you switch episode. A server
episode is additionally mirrored to a server bookmark (every 30 s and on
pause) when its id is a library file, so another client sees it. The first second of a start is ignored so
the `0:00` reported before the seek never overwrites a saved position. An
episode with less than 30 s left is marked played and its bookmark removed.
On resume the newer of the local position and the server bookmark wins.

Podcast episodes are never scrobbled (Last.fm, ListenBrainz) and do not enter
the music statistics; they have their own, see
[Podcast statistics](./podcast-statistics.md). The podcasts are also available
on [Android TV](./tv-and-language.md).

## Technical map

- Models: `lib/src/domain/models/podcast/podcast.dart`
- RSS parsing: `lib/src/data/podcasts/podcast_rss_parser.dart`
- Server API: `SubsonicApi` (podcast + bookmark methods),
  `lib/src/data/backend/subsonic/subsonic_podcasts.dart`
- Repository merging both sources: `lib/src/data/podcasts/podcast_repository.dart`
- Storage: tables `PodcastFeeds`, `PodcastProgress` (schema v23,
  `assets/db/migrations/podcasts_v23.sql`, `podcast_progress_v23.sql`) and
  `PodcastListens` (v24, see the statistics page)
- State, playback and the progress recorder:
  `lib/src/domain/providers/podcast_provider.dart`
- UI: `lib/src/presentation/pages/podcasts/`
- Tests: `test/data/podcasts/`, `test/data/backend/subsonic/subsonic_podcast_mapper_test.dart`,
  `test/domain/providers/podcast_progress_recorder_test.dart`,
  `test/screenshots/feature_screenshots_test.dart`
