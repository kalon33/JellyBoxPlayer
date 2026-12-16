# Android TV and French interface

## Podcasts on the TV

The TV interface has a **Podcasts** entry in its navigation rail, between
*Browse* and *Now playing*. Everything is driven by the remote (D-pad, OK, Back).

<p align="center">
  <img src="screenshots/tv-podcasts.png" width="32%" alt="TV: podcasts">
  <img src="screenshots/tv-podcast-episodes.png" width="32%" alt="TV: episodes of a show">
  <img src="screenshots/tv-podcast-statistics.png" width="32%" alt="TV: podcast statistics">
</p>

| Screen | Remote |
|---|---|
| **Podcasts**: cards for your shows, the latest episodes, buttons *Statistics*, *Refresh*, *Add podcast* | OK opens a show or plays an episode; **long press OK** on a show removes it (after confirmation) |
| **Add podcast**: type the feed address with the remote's keyboard; *Save on the server / on this device* when the server supports podcasts | OK on *Add* |
| **A show**: cover and details on the left, episodes on the right, *Play next* and *Reload* | OK plays (resumes where you stopped); **long press OK** toggles played / unplayed |
| **Podcast statistics**: period buttons, then the same cards and charts as on the phone | Left/Right pick the period, **Up/Down scroll** the charts |

The player is the usual TV player: a running episode shows in the mini player
and the Now playing page, and its position is saved exactly as on the phone.

## French interface

The whole app is available in **French**: settings, Home, Browse, album/artist/
playlist pages, downloads, login, smart playlists, the TV interface, Android
Auto, notifications, plus the podcast and statistics screens. Dates, months and
weekdays follow the language.

**Choosing the language**: *Settings → Interface → Language → Interface
language* (on TV: *Settings → Language*) offers **Automatic (device
language)**, **English** and **Français**. Automatic follows the device
(French device → French, anything else → English). The choice is stored on the
device, applies immediately without restarting, and is not tied to a server
account.

<p align="center">
  <img src="screenshots/podcasts-home-fr.png" width="32%" alt="Onglet Podcasts en français">
</p>

How it works (`lib/src/l10n/`): the English text is the key.
`context.tr('Add podcast')` looks it up in the French maps (`french.dart`
merges `fr_settings.dart`, `fr_tv.dart`, `fr_pages.dart`, `fr_widgets_a.dart`,
`fr_widgets_b.dart`, `fr_core.dart`) and falls back to English when there is
no entry, so a missed string is never blank. `{name}` placeholders are filled
from a map and `trn(count, one, other)` picks the singular or plural. There is
no code generation. To add a string: wrap the literal with `tr`/`context.tr` and
add the French line to one of the maps. To add a language: add a map, a value
in `LanguagePreference` and a branch in `AppLanguage`.

Left in English on purpose: brand names, values sent to servers or stored
(scrobble payloads, device names), text coming from the server or from you
(titles, artist names, error text returned by a server), and developer-only
pages. A few labels fixed at start-up (the Android Auto queue title) update at
the next launch.
