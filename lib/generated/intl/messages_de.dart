// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'de';

  static String m0(names) =>
      "${names} hinzugefügt. Wähle das gewünschte Gerät in der Geräteauswahl aus.";

  static String m1(count) =>
      "${Intl.plural(count, one: '1 Song zur Playlist hinzugefügt', other: '${count} Songs zur Playlist hinzugefügt')}";

  static String m2(name) => "„${name}“ zu Lidarr hinzugefügt";

  static String m3(address, service) => "${address} ist kein ${service}-Server";

  static String m4(count) =>
      "${Intl.plural(count, one: 'nach 1 Titel', other: 'nach ${count} Titeln')}";

  static String m5(count) =>
      "${Intl.plural(count, one: '${count} Album', other: '${count} Alben')}";

  static String m6(count) =>
      "${Intl.plural(count, one: '1 Album in deiner Bibliothek', other: '${count} Alben in deiner Bibliothek')}";

  static String m7(name) => "${name}-API";

  static String m8(version) => "App-Version: ${version}";

  static String m9(title) => "Lidarr erneut nach ${title} suchen lassen?";

  static String m10(name) => "Basierend auf ${name}";

  static String m11(deviceName) =>
      "Übertragung auf ${deviceName} nicht möglich – zurück zu diesem Gerät gewechselt.";

  static String m12(deviceName) =>
      "${deviceName} spielt jetzt etwas anderes ab – zurück zu diesem Gerät gewechselt.";

  static String m13(deviceName) =>
      "${deviceName} hat nicht die ganze Warteschlange übernommen, daher sendet dieses Gerät die Songs einzeln. Die Wiedergabe kann stoppen, wenn das Handy gesperrt wird.";

  static String m14(count) =>
      "${Intl.plural(count, one: '1 Song geprüft…', other: '${count} Songs geprüft…')}";

  static String m15(status) =>
      "Der Companion hat mit einem Fehler geantwortet (${status}).";

  static String m16(service) => "${service} verbinden";

  static String m17(name) => "Verbunden als ${name}";

  static String m18(url) => "Verbunden mit ${url}";

  static String m19(url, version) => "Verbunden mit ${url} (v${version})";

  static String m20(error) => "Verbindung fehlgeschlagen: ${error}";

  static String m21(status) => "Verbindung: ${status}";

  static String m22(email) => "Weiter als ${email}";

  static String m23(name, playlist) =>
      "„${name}“ konnte nicht zu „${playlist}“ hinzugefügt werden";

  static String m24(name) =>
      "„${name}“ konnte nicht zur Playlist hinzugefügt werden";

  static String m25(name) => "${name} konnte nicht geöffnet werden";

  static String m26(name) => "„${name}“ konnte nicht geöffnet werden";

  static String m27(name) =>
      "${name} konnte nicht zur Warteschlange hinzugefügt werden";

  static String m28(service, error) => "${service} nicht erreichbar: ${error}";

  static String m29(error) =>
      "Lidarr-Einstellungen konnten nicht gelesen werden: ${error}";

  static String m30(name) =>
      "Die Titel von „${name}“ konnten nicht gelesen werden";

  static String m31(error) =>
      "Das Cover konnte nicht gespeichert werden: ${error}";

  static String m32(error) => "Speichern fehlgeschlagen: ${error}";

  static String m33(name) =>
      "Sofortmix für „${name}“ konnte nicht gestartet werden";

  static String m34(name) => "Mix für „${name}“ konnte nicht gestartet werden";

  static String m35(name) => "„${name}“ konnte nicht abgespielt werden";

  static String m36(count) => "Geräte derzeit online: ${count}";

  static String m37(count) =>
      "${Intl.plural(count, one: 'vor 1 Tag', other: 'vor ${count} Tagen')}";

  static String m38(count) =>
      "${Intl.plural(count, one: '${count} Tag', other: '${count} Tage')}";

  static String m39(name) => "Download von „${name}“ löschen?";

  static String m40(name) => "„${name}“ löschen?";

  static String m41(name) => "Gerätename: ${name}";

  static String m42(number) => "CD ${number}";

  static String m43(name) => "Musik auf ${name} entdecken";

  static String m44(count) => "${count} werden geladen";

  static String m45(percent) => "Wird geladen, ${percent}";

  static String m46(count, size) =>
      "${Intl.plural(count, one: 'Der heruntergeladene Song (${size}) wird von diesem Gerät gelöscht.', other: 'Die ${count} heruntergeladenen Songs (${size}) werden von diesem Gerät gelöscht.')}";

  static String m47(name) => "Tab „${name}“ aktivieren";

  static String m48(service) => "Gib die Adresse deines ${service}-Servers ein";

  static String m49(kind, service) =>
      "Gib ${Intl.select(kind, {'apiKey': 'deinen API-Schlüssel', 'other': 'dein Benutzertoken'})} für ${service} ein";

  static String m50(service) => "Gib eine gültige ${service}-API-URL ein";

  static String m51(error) => "Fehler: ${error}";

  static String m52(fans) => "${fans} Fans";

  static String m53(count) =>
      "${Intl.plural(count, one: '${count} Datei', other: '${count} Dateien')}";

  static String m54(count) =>
      "${Intl.plural(count, one: '1 Datei wurde nicht verwendet.', other: '${count} Dateien wurden nicht verwendet.')}";

  static String m55(source) => "Von ${source}";

  static String m56(count) => "${count} GB";

  static String m57(count) => "vor ${count} Std.";

  static String m58(hours, minutes) => "${hours} Std. ${minutes} Min.";

  static String m59(hours) => "${hours} Std.";

  static String m60(count) =>
      "${Intl.plural(count, one: 'in 1 Minute', other: 'in ${count} Minuten')}";

  static String m61(name) => "In ${name}";

  static String m62(name) => "In ${name} auf diesem Gerät";

  static String m63(count) =>
      "${Intl.plural(count, one: '${count} Element', other: '${count} Elemente')}";

  static String m64(letter) => "Zu ${letter} springen";

  static String m65(kbps) => "${kbps} kbps";

  static String m66(name) =>
      "Playlists mit „Beim Öffnen“ ändern sich bei jedem Öffnen, daher können ihre Downloads nicht aktualisiert werden. Du kannst die Songs von „${name}“ behalten, die jetzt auf diesem Gerät sind, oder sie entfernen.";

  static String m67(year) => "Letzter Tag von ${year}";

  static String m68(error) => "Last.fm hat die Verbindung abgelehnt: ${error}";

  static String m69(error) => "Last.fm hat die Anfrage abgelehnt: ${error}";

  static String m70(name) => "Bibliothek: ${name}";

  static String m71(title) => "Lidarr hat „${title}“ hinzugefügt";

  static String m72(percent) => "Wird hinzugefügt: ${percent} %";

  static String m73(title, percent) =>
      "Lidarr fügt „${title}“ hinzu: ${percent} %";

  static String m74(title) => "Lidarr konnte „${title}“ nicht finden.";

  static String m75(title) => "Lidarr hat „${title}“, überwacht es aber nicht";

  static String m76(title) => "Lidarr sucht nach „${title}“";

  static String m77(profile) => "Metadaten: ${profile}";

  static String m78(title) => "Lidarr überwacht „${title}“";

  static String m79(title) => "Lidarr überwacht jetzt „${title}“";

  static String m80(profile) => "Qualität: ${profile}";

  static String m81(error) => "Lidarr-Anfrage fehlgeschlagen: ${error}";

  static String m82(folder) => "Stammordner: ${folder}";

  static String m83(name) => "Von ${name} abmelden?";

  static String m84(name) => "Von ${name} abmelden";

  static String m85(host) => "Suche unter ${host}…";

  static String m86(title) => "Suche „${title}“ in Lidarr…";

  static String m87(count) => "${count} MB";

  static String m88(count) => "${count} Min.";

  static String m89(count) => "vor ${count} Min.";

  static String m90(count) =>
      "${Intl.plural(count, one: '1 Minute', other: '${count} Minuten')}";

  static String m91(minutes) => "${minutes} Min.";

  static String m92(artist) =>
      "Wenn du den Künstler überwachst, überwacht Lidarr jedes Album von ${artist}, nicht nur dieses. Lidarr fügt außerdem laufend neue Veröffentlichungen hinzu, sobald sie erscheinen.";

  static String m93(name) => "Mehr von ${name}";

  static String m94(name) => "„${name}“ ist bereits in Lidarr";

  static String m95(name) => "Gruppe ${name}";

  static String m96(name) => "${name}-Mix";

  static String m97(name) => "${name}-Radio";

  static String m98(name) => "„${name}“ wird von diesem Gerät entfernt.";

  static String m99(name) => "Mix zu ${name}";

  static String m100(name) => "Neue Downloads werden unter ${name} gespeichert";

  static String m101(host) =>
      "Kein DLNA-Gerät unter ${host} hat geantwortet. Prüfe die Adresse oder gib die vollständige URL der Beschreibungsdatei ein.";

  static String m102(name) => "Noch keine heruntergeladenen ${name}.";

  static String m103(name) => "Kein Mix für „${name}“ verfügbar";

  static String m104(name, query) => "Keine ${name} für „${query}“";

  static String m105(query) => "Keine Ergebnisse für „${query}“";

  static String m106(name) => "Keine Songs für „${name}“ gefunden";

  static String m107(host) => "Nicht erreichbar unter ${host}";

  static String m108(url) => "Unter ${url} ist kein Server erreichbar.";

  static String m109(name) => "Aus „${name}“ gibt es nichts hinzuzufügen";

  static String m110(name) => "Für „${name}“ ist keine Wiedergabe verfügbar";

  static String m111(name) => "In „${name}“ gibt es nichts abzuspielen";

  static String m112(name) =>
      "In „${name}“ gibt es keine Songs für die Warteschlange";

  static String m113(name) => "In „${name}“ gibt es nichts fortzusetzen";

  static String m114(date) =>
      "Heruntergeladene Songs werden bei Playlists mit „Beim Öffnen“ nicht aktualisiert. Zuletzt aktualisiert: ${date}.";

  static String m115(name) => "Gekoppelt mit ${name}";

  static String m116(name, url) => "Gekoppelt mit ${name} (${url})";

  static String m117(date) => "Angeheftet am ${date}";

  static String m118(count) =>
      "${Intl.plural(count, one: 'In den letzten 30 Tagen einmal gespielt', other: 'In den letzten 30 Tagen ${count}-mal gespielt')}";

  static String m119(count) =>
      "${Intl.plural(count, one: 'Diese Woche einmal gespielt', other: 'Diese Woche ${count}-mal gespielt')}";

  static String m120(name) => "Wiedergabe auf ${name}";

  static String m121(name) => "Wiedergabe auf ${name}. Gerät auswählen";

  static String m122(count) =>
      "${Intl.plural(count, one: '${count} Playlist', other: '${count} Playlists')}";

  static String m123(name) =>
      "Downloads können nur unter ${name} gespeichert werden, wenn auf diesem Gerät keine Downloads vorhanden sind – auch keine von deinen anderen Servern und Konten. Entferne sie und ändere dann diese Einstellung.";

  static String m124(name) => "${name} entfernen";

  static String m125(name) => "${name} entfernen?";

  static String m126(name) => "„${name}“ aus Downloads entfernt";

  static String m127(name) => "„${name}“ entfernt";

  static String m128(song) => "Fortsetzen · ${song}";

  static String m129(name) => "„${name}“ auf deinem Server gespeichert";

  static String m130(count) => "Alle ${count} anzeigen";

  static String m131(host) =>
      "${host} verwendet ein selbstsigniertes Zertifikat, daher kann seine Identität nicht automatisch überprüft werden.";

  static String m132(name) => "Server: ${name}";

  static String m133(kind, service) =>
      "${service} hat ${Intl.select(kind, {'apiKey': 'den gespeicherten API-Schlüssel', 'other': 'das gespeicherte Benutzertoken'})} abgelehnt. Verbinde dich erneut mit einem neuen.";

  static String m134(kind, service) =>
      "${service} hat ${Intl.select(kind, {'apiKey': 'diesen API-Schlüssel', 'other': 'dieses Benutzertoken'})} nicht akzeptiert";

  static String m135(count) =>
      "${Intl.plural(count, one: 'Details zum DLNA-Gerät in deinem Netzwerk senden? Die Daten bleiben vertraulich und dienen nur dazu, Geräte verschiedener Hersteller besser zu unterstützen.', other: 'Details zu den ${count} DLNA-Geräten in deinem Netzwerk senden? Die Daten bleiben vertraulich und dienen nur dazu, Geräte verschiedener Hersteller besser zu unterstützen.')}";

  static String m136(count) => "Alle ${count} Songs anzeigen";

  static String m137(count) =>
      "${Intl.plural(count, one: '1 ausgeblendetes Live-Cover anzeigen', other: '${count} ausgeblendete Live-Cover anzeigen')}";

  static String m138(count) =>
      "${Intl.plural(count, one: 'Mindestens 1 Song passt', other: 'Mindestens ${count} Songs passen')}";

  static String m139(count, kept) =>
      "${Intl.plural(count, one: 'Mindestens 1 Song entspricht den Regeln, ${kept} in der Auswahl', other: 'Mindestens ${count} Songs entsprechen den Regeln, ${kept} in der Auswahl')}";

  static String m140(count) =>
      "${Intl.plural(count, one: '1 Song passt', other: '${count} Songs passen')}";

  static String m141(count, kept) =>
      "${Intl.plural(count, one: '1 Song entspricht den Regeln, ${kept} in der Auswahl', other: '${count} Songs entsprechen den Regeln, ${kept} in der Auswahl')}";

  static String m142(mode) => "Aktualisierung: ${mode}";

  static String m143(artist) => "Song • ${artist}";

  static String m144(count) =>
      "${Intl.plural(count, one: '${count} Song', other: '${count} Songs')}";

  static String m145(field, direction) => "Nach ${field} · ${direction}";

  static String m146(count) =>
      "${Intl.plural(count, one: '1 Stern', other: '${count} Sterne')}";

  static String m147(free, total) => "${free} von ${total} frei.";

  static String m148(count) =>
      "${Intl.plural(count, one: '1 Song', other: '${count} Songs')}";

  static String m149(host) =>
      "JellyBox vertraut ${host} ab jetzt, auch wenn sich das Zertifikat ändert. Fahre nur fort, wenn das dein Server ist.";

  static String m150(defaultName) =>
      "Andere Geräte sehen diesen Namen in der Geräteauswahl für die Übergabe. Lass das Feld leer, um „${defaultName}“ zu verwenden.";

  static String m151(name) => "${name} ist jetzt mit deinem Konto verbunden.";

  static String m152(host) =>
      "${host} verwendet ein Zertifikat, das nicht automatisch überprüft werden kann.";

  static String m153(version) => "JellyBox ${version} ist verfügbar";

  static String m154(when) => "Aktualisiert ${when}";

  static String m155(sent, total) => "Upload: ${sent} von ${total}";

  static String m156(userName, serverName) => "${userName} auf ${serverName}";

  static String m157(version, build) => "Version ${version} (${build})";

  static String m158(version) => "Version ${version}";

  static String m159(source) => "Auf ${source} ansehen";

  static String m160(missing) => " · ${missing} missing on disk";
  static String m161(count) => ", ${count} kept";
  static String m178(count) => "Added ${count} songs to playlist";
  static String m183(count) => "At least ${count} songs match";
  static String m188(code) => "Bad response status: ${code}";
  static String m189(d) => "Best: ${d} d";
  static String m193(count) => "Checked ${count} songs…";
  static String m198(email) => "Connected as ${email}";
  static String m199(label) => "Connection: ${label}";
  static String m202(error) => "Could not load statistics: ${error}";
  static String m203(message) => "Could not reach Last.fm: ${message}";
  static String m204(message) => "Could not reach Lidarr: ${message}";
  static String m205(message) => "Could not reach fanart.tv: ${message}";
  static String m208(service, message) => "Could not reach ${service}: ${message}";
  static String m225(tab) => "Enable ${tab} tab";
  static String m228(service, token) => "Enter your ${service} ${token}";
  static String m234(name) => "From ${name}";
  static String m239(count, size) => "Its ${count} downloaded song (${size}) will be deleted from this device.";
  static String m240(count, size) => "Its ${count} downloaded songs (${size}) will be deleted from this device.";
  static String m245(message) => "Last.fm refused the connection: ${message}";
  static String m246(message) => "Last.fm refused the request: ${message}";
  static String m254(name) => "Metadata: ${name}";
  static String m261(day) => "Most: ${day}";
  static String m269(period) => "No plays in the last ${period}. Pick a longer period above.";
  static String m270(period) => "No podcast listening in the last ${period}. Pick a longer period above.";
  static String m274(query) => "No results for \"${query}\"";
  static String m281(name) => "Other devices see this name in the continuity device picker. Leave it empty to use \"${name}\".";
  static String m283(label) => "Paired with ${label}";
  static String m284(url) => "Paired with ${url}";
  static String m286(hour) => "Peak ${hour}";
  static String m294(name) => "Quality: ${name}";
  static String m304(name) => "Root folder: ${name}";
  static String m309(count) => "Send the details of the ${count} DLNA devices on your network? It stays private and is only used to build proper support for different manufacturers.";
  static String m311(count) => "Show ${count} hidden live covers";
  static String m319(code) => "The companion answered with an error (${code}).";
  static String m320(status) => "The feed server answered HTTP ${status}.";
  static String m321(status) => "The server answered HTTP ${status}.";
  static String m330(device) => "Unable to cast to ${device} — switched back to this device.";
  static String m332(name) => "View on ${name}";
  static String m339(age) => "used ${age}";
  static String m341(count) => "${count} album";
  static String m342(count) => "${count} albums";
  static String m343(count, queued) => "${count} cached · ${queued} in this queue";
  static String m344(count) => "${count} episode";
  static String m345(count) => "${count} episodes";
  static String m346(count) => "${count} fans";
  static String m347(count) => "${count} files were not used.";
  static String m348(count) => "${count} new";
  static String m349(count) => "${count} per active day";
  static String m350(count) => "${count} playlist";
  static String m351(count) => "${count} playlists";
  static String m352(count) => "${count} show";
  static String m353(count) => "${count} shows";
  static String m354(count) => "${count} song";
  static String m355(count) => "${count} songs";
  static String m356(count) => "${count} songs match";
  static String m357(count) => "${count} tracks";
  static String m358(count) => "${count} unplayed";
  static String m359(device) => "${device} did not take the whole queue, so this device sends it one song at a time. Playback may stop when the phone locks.";
  static String m360(device) => "${device} is now connected to your account.";
  static String m361(device) => "${device} is now playing something else — switched back to this device.";
  static String m362(d) => "${d} d";
  static String m363(d, h) => "${d} d ${h} h";
  static String m364(free, total, note) => "${free} free of ${total}. ${note}";
  static String m365(h) => "${h} h";
  static String m366(h, m) => "${h} h ${m} m";
  static String m367(h, m) => "${h} h ${m} min";
  static String m368(m) => "${m} m";
  static String m369(m) => "${m} min";
  static String m370(n) => "${n} days ago";
  static String m371(n) => "${n} h ago";
  static String m372(n) => "${n} min";
  static String m373(n) => "${n} min ago";
  static String m374(n) => "${n}d ago";
  static String m375(n) => "${n}h ago";
  static String m376(n) => "${n}m ago";
  static String m377(percent) => "${percent}% of those started";
  static String m378(service, token) => "${service} did not accept this ${token}";
  static String m379(service, token) => "${service} rejected the saved ${token}. Connect again with a new one.";
  static String m380(time) => "${time} left";
  static String m381(time) => "${time} per active day";
  static String m382(type) => "${type} API";
  static String m383(used) => "${used} (limit off)";
  static String m384(used, limit) => "${used} of ${limit}";
  static String m385(user, server) => "${user} on ${server}";
  static String m386(refresh) => "· Updates: ${refresh}";
  static String m387(title) => "“${title}” and its downloaded episodes will be deleted from the server.";
  static String m388(title) => "“${title}” and your saved positions for it will be removed from this device.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("Info"),
    "aboutSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "Datenschutz, Änderungsprotokoll, Version",
    ),
    "accentColour": MessageLookupByLibrary.simpleMessage("Akzentfarbe"),
    "accounts": MessageLookupByLibrary.simpleMessage("Konten"),
    "add": MessageLookupByLibrary.simpleMessage("Hinzufügen"),
    "addAnotherCopy": MessageLookupByLibrary.simpleMessage(
      "Weitere Kopie hinzufügen",
    ),
    "addDlnaDevice": MessageLookupByLibrary.simpleMessage(
      "DLNA-Gerät hinzufügen",
    ),
    "addDlnaDeviceByAddress": MessageLookupByLibrary.simpleMessage(
      "DLNA-Gerät per Adresse hinzufügen",
    ),
    "addDlnaDeviceNote": MessageLookupByLibrary.simpleMessage(
      "Gib die IP-Adresse des Geräts ein. Wird es nicht gefunden, gib stattdessen die vollständige URL seiner Beschreibungsdatei ein.",
    ),
    "addFiles": MessageLookupByLibrary.simpleMessage("Dateien hinzufügen"),
    "addFolder": MessageLookupByLibrary.simpleMessage("Ordner hinzufügen"),
    "addGroup": MessageLookupByLibrary.simpleMessage("Gruppe hinzufügen"),
    "addNew": MessageLookupByLibrary.simpleMessage("Neu hinzufügen"),
    "addProfile": MessageLookupByLibrary.simpleMessage("Profil hinzufügen"),
    "addProfileFrom": MessageLookupByLibrary.simpleMessage(
      "Server für neues Profil auswählen",
    ),
    "addRemoteAddress": MessageLookupByLibrary.simpleMessage(
      "Externe Adresse hinzufügen",
    ),
    "addRule": MessageLookupByLibrary.simpleMessage("Regel hinzufügen"),
    "addServer": MessageLookupByLibrary.simpleMessage("Server hinzufügen"),
    "addToFavourites": MessageLookupByLibrary.simpleMessage(
      "Zu Favoriten hinzufügen",
    ),
    "addToLidarr": MessageLookupByLibrary.simpleMessage("Zu Lidarr hinzufügen"),
    "addToPlaylist": MessageLookupByLibrary.simpleMessage(
      "Zur Playlist hinzufügen",
    ),
    "addToQueue": MessageLookupByLibrary.simpleMessage(
      "Zur Warteschlange hinzufügen",
    ),
    "added": MessageLookupByLibrary.simpleMessage("Hinzugefügt"),
    "addedRenderersSnack": m0,
    "addedSongsToPlaylist": m1,
    "addedToLidarr": m2,
    "addedToQueue": MessageLookupByLibrary.simpleMessage(
      "Zur Warteschlange hinzugefügt",
    ),
    "addedToYourLibrary": MessageLookupByLibrary.simpleMessage(
      "Zu deiner Mediathek hinzugefügt",
    ),
    "adding": MessageLookupByLibrary.simpleMessage("Wird hinzugefügt…"),
    "address": MessageLookupByLibrary.simpleMessage("Adresse"),
    "addressDidNotAnswer": MessageLookupByLibrary.simpleMessage(
      "Unter dieser Adresse antwortet kein Server.",
    ),
    "addressDifferentServer": MessageLookupByLibrary.simpleMessage(
      "Unter dieser Adresse antwortet ein anderer Server.",
    ),
    "addressIsNotServiceServer": m3,
    "addresses": MessageLookupByLibrary.simpleMessage("Adressen"),
    "afterSongsCount": m4,
    "afterThisSong": MessageLookupByLibrary.simpleMessage("nach diesem Titel"),
    "airplayAndBluetooth": MessageLookupByLibrary.simpleMessage(
      "AirPlay & Bluetooth",
    ),
    "album": MessageLookupByLibrary.simpleMessage("Album"),
    "albumAlreadyInLibrary": MessageLookupByLibrary.simpleMessage(
      "Dieses Album ist bereits in deiner Mediathek.",
    ),
    "albumArtTintSetting": MessageLookupByLibrary.simpleMessage(
      "Albumseiten in den Farben des Covers einfärben",
    ),
    "albumArtist": MessageLookupByLibrary.simpleMessage("Albumkünstler"),
    "albumArtistField": MessageLookupByLibrary.simpleMessage("Albumkünstler"),
    "albumArtists": MessageLookupByLibrary.simpleMessage("Albumkünstler"),
    "albumRating": MessageLookupByLibrary.simpleMessage("Albumbewertung"),
    "albums": MessageLookupByLibrary.simpleMessage("Alben"),
    "albumsCount": m5,
    "albumsInYourLibrary": m6,
    "allAlbumsWillBeMonitored": MessageLookupByLibrary.simpleMessage(
      "Alle Alben werden überwacht",
    ),
    "allDone": MessageLookupByLibrary.simpleMessage("Alles fertig"),
    "allFilter": MessageLookupByLibrary.simpleMessage("Alle"),
    "allLibraries": MessageLookupByLibrary.simpleMessage("Alle Mediatheken"),
    "allLibrariesChoiceSetting": MessageLookupByLibrary.simpleMessage(
      "„Alle Mediatheken“ in der Mediathek-Auswahl anzeigen",
    ),
    "allMusic": MessageLookupByLibrary.simpleMessage("Gesamte Musik"),
    "allSongs": MessageLookupByLibrary.simpleMessage("Alle Songs"),
    "alreadyInLidarr": MessageLookupByLibrary.simpleMessage(
      "Bereits in Lidarr",
    ),
    "alreadyInLidarrLower": MessageLookupByLibrary.simpleMessage(
      "bereits in Lidarr",
    ),
    "alreadyInThisPlaylist": MessageLookupByLibrary.simpleMessage(
      "Bereits in dieser Playlist",
    ),
    "always": MessageLookupByLibrary.simpleMessage("Immer"),
    "alwaysShowControls": MessageLookupByLibrary.simpleMessage(
      "Steuerelemente immer anzeigen",
    ),
    "animationSpeed": MessageLookupByLibrary.simpleMessage("Animationstempo"),
    "anotherServer": MessageLookupByLibrary.simpleMessage("Anderer Server"),
    "apiKey": MessageLookupByLibrary.simpleMessage("API-Schlüssel"),
    "apiKeyUnsupported": MessageLookupByLibrary.simpleMessage(
      "Dieser Server unterstützt keine API-Schlüssel. Melde dich mit deinem Passwort an.",
    ),
    "apiUrl": MessageLookupByLibrary.simpleMessage("API-URL"),
    "apiWithName": m7,
    "app": MessageLookupByLibrary.simpleMessage("App"),
    "appFont": MessageLookupByLibrary.simpleMessage("App-Schriftart"),
    "appLogSubtitle": MessageLookupByLibrary.simpleMessage(
      "Ein Protokoll der Wiedergabe, Verbindungen und Fehler der letzten Tage. Füge es bei einer Fehlermeldung bei. Es enthält deine Serveradressen und Songtitel.",
    ),
    "appVersionLabel": m8,
    "appearsOn": MessageLookupByLibrary.simpleMessage("Mitwirkungen"),
    "approveOnCompanion": MessageLookupByLibrary.simpleMessage(
      "Im Companion bestätigen",
    ),
    "artist": MessageLookupByLibrary.simpleMessage("Künstler"),
    "artistOnAlbums": MessageLookupByLibrary.simpleMessage(
      "Künstler bei Alben",
    ),
    "artistPage": MessageLookupByLibrary.simpleMessage("Künstlerseite"),
    "artistPopularHiddenSetting": MessageLookupByLibrary.simpleMessage(
      "Beliebte Songs und neueste Veröffentlichung ausblenden",
    ),
    "artistRating": MessageLookupByLibrary.simpleMessage("Künstlerbewertung"),
    "artists": MessageLookupByLibrary.simpleMessage("Künstler"),
    "artistsYouDontTrack": MessageLookupByLibrary.simpleMessage(
      "Künstler außerhalb deiner Mediathek",
    ),
    "artworkAccentSetting": MessageLookupByLibrary.simpleMessage(
      "Button-Farben an den aktuellen Song anpassen",
    ),
    "askLidarrSearchAgain": m9,
    "asleep": MessageLookupByLibrary.simpleMessage("Im Ruhezustand"),
    "aurora": MessageLookupByLibrary.simpleMessage("Aurora"),
    "auto": MessageLookupByLibrary.simpleMessage("Auto"),
    "autoDiscovering": MessageLookupByLibrary.simpleMessage(
      "Suche nach Servern…",
    ),
    "automatic": MessageLookupByLibrary.simpleMessage("Automatisch"),
    "availableToConnect": MessageLookupByLibrary.simpleMessage(
      "Verbindung möglich",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Zurück"),
    "background": MessageLookupByLibrary.simpleMessage("Hintergrund"),
    "basedOn": m10,
    "betaBadge": MessageLookupByLibrary.simpleMessage("BETA"),
    "broadcasts": MessageLookupByLibrary.simpleMessage("Radio-/TV-Aufnahmen"),
    "browse": MessageLookupByLibrary.simpleMessage("Durchsuchen"),
    "browseGenres": MessageLookupByLibrary.simpleMessage("Genres durchsuchen"),
    "browseTabs": MessageLookupByLibrary.simpleMessage(
      "Tabs unter „Durchsuchen“",
    ),
    "buyMeACoffee": MessageLookupByLibrary.simpleMessage(
      "Spendier mir einen Kaffee",
    ),
    "cache": MessageLookupByLibrary.simpleMessage("Cache"),
    "cacheAhead": MessageLookupByLibrary.simpleMessage(
      "Vorab zwischenspeichern",
    ),
    "cacheEmptied": MessageLookupByLibrary.simpleMessage("Cache geleert"),
    "cacheLimit": MessageLookupByLibrary.simpleMessage("Cache-Limit"),
    "cachedTrack": MessageLookupByLibrary.simpleMessage("Zwischengespeichert"),
    "cancel": MessageLookupByLibrary.simpleMessage("Abbrechen"),
    "cancelAll": MessageLookupByLibrary.simpleMessage("Alle abbrechen"),
    "cancelPairing": MessageLookupByLibrary.simpleMessage("Kopplung abbrechen"),
    "cancelled": MessageLookupByLibrary.simpleMessage("Abgebrochen"),
    "carTakesQueueSetting": MessageLookupByLibrary.simpleMessage(
      "Warteschlange des anderen Geräts hier fortsetzen, wenn das Auto verbunden wird",
    ),
    "cards": MessageLookupByLibrary.simpleMessage("Karten"),
    "castFailed": m11,
    "castFailureReported": MessageLookupByLibrary.simpleMessage(
      "Ein Fehlerbericht wurde gesendet. Alex prüft, ob dieses Gerät unterstützt werden kann.",
    ),
    "castTakenOver": m12,
    "castTrackByTrack": m13,
    "casting": MessageLookupByLibrary.simpleMessage(
      "Wiedergabe auf anderen Geräten",
    ),
    "cellular": MessageLookupByLibrary.simpleMessage("Mobilfunk"),
    "certificateNotTrusted": MessageLookupByLibrary.simpleMessage(
      "Dem Sicherheitszertifikat des Servers wird nicht vertraut.",
    ),
    "change": MessageLookupByLibrary.simpleMessage("Ändern"),
    "changeHomeAddress": MessageLookupByLibrary.simpleMessage(
      "Lokale Adresse ändern",
    ),
    "changeRemoteAddress": MessageLookupByLibrary.simpleMessage(
      "Externe Adresse ändern",
    ),
    "changeServer": MessageLookupByLibrary.simpleMessage("Server wechseln"),
    "changelog": MessageLookupByLibrary.simpleMessage("Änderungsprotokoll"),
    "checkConnectionAndTryAgain": MessageLookupByLibrary.simpleMessage(
      "Prüfe deine Verbindung und versuche es erneut.",
    ),
    "checkedSongs": m14,
    "checking": MessageLookupByLibrary.simpleMessage("Wird geprüft…"),
    "checkingDownloadedPlaylists": MessageLookupByLibrary.simpleMessage(
      "Heruntergeladene Playlists werden auf Änderungen geprüft.",
    ),
    "checkingYourLibrary": MessageLookupByLibrary.simpleMessage(
      "Deine Mediathek wird geprüft…",
    ),
    "choose": MessageLookupByLibrary.simpleMessage("Auswählen"),
    "chooseALibrary": MessageLookupByLibrary.simpleMessage(
      "Mediathek auswählen",
    ),
    "chooseAllForOtherResults": MessageLookupByLibrary.simpleMessage(
      "Wähle „alle“, um die anderen Ergebnisse zu sehen.",
    ),
    "chooseLidarrRootFolderFirst": MessageLookupByLibrary.simpleMessage(
      "Wähle zuerst in den Einstellungen einen Stammordner für Lidarr aus.",
    ),
    "chooseWhichArtistsToBrowse": MessageLookupByLibrary.simpleMessage(
      "Auswählen, welche Künstler angezeigt werden",
    ),
    "christmasEveGreeting": MessageLookupByLibrary.simpleMessage(
      "Hallo, hier ist Alex, der Entwickler von JellyBox. Ich wünsche dir einen ruhigen, warmen Heiligabend voller guter Musik. Danke, dass JellyBox dich begleitet.",
    ),
    "classicLook": MessageLookupByLibrary.simpleMessage("Klassisches Design"),
    "clear": MessageLookupByLibrary.simpleMessage("Löschen"),
    "clearImageCache": MessageLookupByLibrary.simpleMessage(
      "Bild-Cache leeren",
    ),
    "clearImageCacheQuestion": MessageLookupByLibrary.simpleMessage(
      "Bild-Cache leeren?",
    ),
    "clearImageCacheWarning": MessageLookupByLibrary.simpleMessage(
      "Beim Durchsuchen der Mediathek werden die Cover erneut von deinem Server geladen.",
    ),
    "clearQueue": MessageLookupByLibrary.simpleMessage("Warteschlange leeren"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Suche löschen"),
    "close": MessageLookupByLibrary.simpleMessage("Schließen"),
    "closeFilter": MessageLookupByLibrary.simpleMessage("Filter schließen"),
    "closeLyrics": MessageLookupByLibrary.simpleMessage("Songtexte schließen"),
    "closeMenu": MessageLookupByLibrary.simpleMessage("Menü schließen"),
    "closePlayer": MessageLookupByLibrary.simpleMessage("Player schließen"),
    "cloudConnectNote": MessageLookupByLibrary.simpleMessage(
      "Mit „Verbinden“ wird entweder ein neues Konto erstellt oder du wirst bei deinem bestehenden Konto angemeldet.",
    ),
    "cloudSignInIntro": MessageLookupByLibrary.simpleMessage(
      "Melde dich an, um auf all deinen Geräten Musik zu hören – auf einem Gerät starten, auf einem anderen weiterhören.",
    ),
    "code": MessageLookupByLibrary.simpleMessage("Code"),
    "codeCopied": MessageLookupByLibrary.simpleMessage("Code kopiert"),
    "codeExpiredStartAgain": MessageLookupByLibrary.simpleMessage(
      "Der Code ist abgelaufen. Fang noch einmal an.",
    ),
    "codeWorksFor10Minutes": MessageLookupByLibrary.simpleMessage(
      "Der Code ist 10 Minuten gültig.",
    ),
    "collapseSidebar": MessageLookupByLibrary.simpleMessage(
      "Seitenleiste einklappen",
    ),
    "colorTheme": MessageLookupByLibrary.simpleMessage("Farbschema"),
    "companionAnsweredWithError": m15,
    "companionForgotDevice": MessageLookupByLibrary.simpleMessage(
      "Der Companion kennt dieses Gerät nicht mehr. Kopple es erneut.",
    ),
    "companionIntro": MessageLookupByLibrary.simpleMessage(
      "JellyBox Companion ist ein Plugin, mit dem du Musik direkt aus der App per Drag & Drop auf deinen Server hochladen kannst. Außerdem teilt es Audio-Images anhand von CUE-Dateien in einzelne Titel auf.",
    ),
    "companionNotSetUp": MessageLookupByLibrary.simpleMessage(
      "Die JellyBox Companion-Integration ist nicht eingerichtet.",
    ),
    "companionPairingCodeNote": MessageLookupByLibrary.simpleMessage(
      "Öffne auf der Companion-Seite Einstellungen > Geräte und gib diesen Code ein:",
    ),
    "companionRejectedUpload": MessageLookupByLibrary.simpleMessage(
      "Der Companion hat den Upload nicht angenommen.",
    ),
    "companionUnreachable": MessageLookupByLibrary.simpleMessage(
      "Companion nicht erreichbar. Prüfe, ob er läuft und die Adresse stimmt.",
    ),
    "compilations": MessageLookupByLibrary.simpleMessage("Kompilationen"),
    "confirm": MessageLookupByLibrary.simpleMessage("Bestätigen"),
    "connect": MessageLookupByLibrary.simpleMessage("Verbinden"),
    "connectLidarrFirst": MessageLookupByLibrary.simpleMessage(
      "Verbinde zuerst deinen Lidarr-Server.",
    ),
    "connectService": m16,
    "connectToJellyboxLink": MessageLookupByLibrary.simpleMessage(
      "Mit JellyBox Link verbinden",
    ),
    "connectToPlayOnOtherDevices": MessageLookupByLibrary.simpleMessage(
      "Verbinden, um auf deinen anderen Geräten abzuspielen",
    ),
    "connectedAs": m17,
    "connectedTo": m18,
    "connectedToADifferentServer": MessageLookupByLibrary.simpleMessage(
      "Mit anderem Server verbunden",
    ),
    "connectedToJellyboxLink": MessageLookupByLibrary.simpleMessage(
      "Mit JellyBox Link verbunden",
    ),
    "connectedToVersion": m19,
    "connecting": MessageLookupByLibrary.simpleMessage(
      "Verbindung wird hergestellt…",
    ),
    "connectingFailed": m20,
    "connection": MessageLookupByLibrary.simpleMessage("Verbindung"),
    "connectionProblem": MessageLookupByLibrary.simpleMessage(
      "Verbindungsproblem",
    ),
    "connectionSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "JellyBox Link, Streaming-Qualität, Cache, Downloads",
    ),
    "connectionStatus": m21,
    "contentUpdateInterval": MessageLookupByLibrary.simpleMessage(
      "Aktualisierungsintervall",
    ),
    "contentUpdateIntervalNote": MessageLookupByLibrary.simpleMessage(
      "Legt fest, wie oft die Startseite aktualisiert wird und heruntergeladene Playlists mit deinem Server abgeglichen werden.",
    ),
    "continueAs": m22,
    "continueLabel": MessageLookupByLibrary.simpleMessage("Weiter"),
    "continuityExperimental": MessageLookupByLibrary.simpleMessage(
      "Diese Funktion ist derzeit experimentell, daher kann es zu Fehlern, Problemen und Verzögerungen kommen.",
    ),
    "continuityNotAvailable": MessageLookupByLibrary.simpleMessage(
      "Übergabe nicht verfügbar",
    ),
    "continuityNotYet": MessageLookupByLibrary.simpleMessage(
      "Was derzeit noch nicht funktioniert: Du kannst ein Handy im Ruhezustand nicht aufwecken. Wenn dein Handy Musik abspielt, kannst du es auch im gesperrten Zustand steuern. Wenn du die Wiedergabe aber pausiert hast oder die App gar nicht lief, gibt es derzeit keine Möglichkeit, sie zu starten. Das kommt in einer der nächsten Versionen.",
    ),
    "continuityPrivacy": MessageLookupByLibrary.simpleMessage(
      "Es werden KEINE Daten an Dritte weitergegeben. Deine Inhalte bleiben auf deinen Geräten; dieses Tool koordiniert nur, welches Gerät gerade Musik abspielt, und übermittelt die Element-IDs zwischen den Geräten.",
    ),
    "continuityRemoteControl": MessageLookupByLibrary.simpleMessage(
      "Mit dieser Funktion kannst du außerdem deine anderen verbundenen Geräte fernsteuern – Wiedergabe, Wiedergabeposition, Warteschlange und Lautstärke.",
    ),
    "continuityReport": MessageLookupByLibrary.simpleMessage(
      "Bitte melde Probleme auf Discord oder über GitHub-Issues.",
    ),
    "continuityWhatItDoes": MessageLookupByLibrary.simpleMessage(
      "Danke, dass du die Übergabe-Funktion ausprobierst. Damit kannst du die Wiedergabe zwischen deinen verbundenen Geräten übertragen – Handys, Computer usw.",
    ),
    "conversionFormat": MessageLookupByLibrary.simpleMessage(
      "Umwandlungsformat",
    ),
    "conversionFormatNote": MessageLookupByLibrary.simpleMessage(
      "Format, in das dein Server Songs zum Streamen und Herunterladen umwandelt. Opus klingt bei gleicher Bitrate besser als AAC oder MP3. Songs, die verlustfrei bleiben müssen, sind nicht betroffen.",
    ),
    "conversionFormatNoteApple": MessageLookupByLibrary.simpleMessage(
      "Format, in das dein Server heruntergeladene und zwischengespeicherte Songs umwandelt. Opus klingt bei gleicher Bitrate besser als AAC oder MP3. Gestreamt wird auf diesem Gerät weiterhin AAC, zum Ausgleich mit 1,5-facher Bitrate.",
    ),
    "converting": MessageLookupByLibrary.simpleMessage("Wird umgewandelt…"),
    "copied": MessageLookupByLibrary.simpleMessage("Kopiert"),
    "copyCode": MessageLookupByLibrary.simpleMessage("Code kopieren"),
    "copyingIntoLibrary": MessageLookupByLibrary.simpleMessage(
      "Wird in deine Mediathek kopiert…",
    ),
    "cornerRounding": MessageLookupByLibrary.simpleMessage("Eckenradius"),
    "couldNotAddNameToPlaylist": m23,
    "couldNotAddToPlaylist": m24,
    "couldNotCreatePlaylist": MessageLookupByLibrary.simpleMessage(
      "Die Playlist konnte nicht erstellt werden",
    ),
    "couldNotGetACode": MessageLookupByLibrary.simpleMessage(
      "Es konnte kein Code abgerufen werden.",
    ),
    "couldNotLoadAlbums": MessageLookupByLibrary.simpleMessage(
      "Alben konnten nicht geladen werden.",
    ),
    "couldNotLoadList": MessageLookupByLibrary.simpleMessage(
      "Die Liste konnte nicht geladen werden.",
    ),
    "couldNotLoadLyrics": MessageLookupByLibrary.simpleMessage(
      "Songtexte konnten nicht geladen werden",
    ),
    "couldNotLoadSection": MessageLookupByLibrary.simpleMessage(
      "Dieser Bereich konnte nicht geladen werden.",
    ),
    "couldNotLoadSongs": MessageLookupByLibrary.simpleMessage(
      "Titel konnten nicht geladen werden.",
    ),
    "couldNotLoadTapToRetry": MessageLookupByLibrary.simpleMessage(
      "Laden fehlgeschlagen · zum Wiederholen tippen",
    ),
    "couldNotLoadThisAlbum": MessageLookupByLibrary.simpleMessage(
      "Dieses Album konnte nicht geladen werden.",
    ),
    "couldNotLoadThisGenre": MessageLookupByLibrary.simpleMessage(
      "Dieses Genre konnte nicht geladen werden.",
    ),
    "couldNotLoadThisList": MessageLookupByLibrary.simpleMessage(
      "Diese Liste konnte nicht geladen werden",
    ),
    "couldNotLoadThisPlaylist": MessageLookupByLibrary.simpleMessage(
      "Diese Playlist konnte nicht geladen werden.",
    ),
    "couldNotLoadThisSection": MessageLookupByLibrary.simpleMessage(
      "Dieser Bereich konnte nicht geladen werden",
    ),
    "couldNotOpen": m25,
    "couldNotOpenQuoted": m26,
    "couldNotQueue": m27,
    "couldNotReachService": m28,
    "couldNotReadDownloads": MessageLookupByLibrary.simpleMessage(
      "Deine Downloads konnten nicht gelesen werden.",
    ),
    "couldNotReadLidarrRootFolders": MessageLookupByLibrary.simpleMessage(
      "Die Lidarr-Stammordner konnten nicht gelesen werden.",
    ),
    "couldNotReadLidarrSettings": m29,
    "couldNotReadSongsOf": m30,
    "couldNotRefreshShowingLastResult": MessageLookupByLibrary.simpleMessage(
      "Aktualisierung fehlgeschlagen. Das letzte Ergebnis wird angezeigt.",
    ),
    "couldNotSaveCover": m31,
    "couldNotSaveError": m32,
    "couldNotSavePlaylistToServer": MessageLookupByLibrary.simpleMessage(
      "Die Playlist konnte nicht auf deinem Server gespeichert werden.",
    ),
    "couldNotShuffleYourSongs": MessageLookupByLibrary.simpleMessage(
      "Zufallswiedergabe deiner Songs konnte nicht gestartet werden",
    ),
    "couldNotStartInstantMixFor": m33,
    "couldNotStartMixFor": m34,
    "couldNotStartPlaying": m35,
    "couldNotTakeOver": MessageLookupByLibrary.simpleMessage(
      "Übernahme fehlgeschlagen",
    ),
    "cover": MessageLookupByLibrary.simpleMessage("Cover"),
    "coverColours": MessageLookupByLibrary.simpleMessage("Farben"),
    "coverFont": MessageLookupByLibrary.simpleMessage("Schriftart"),
    "coverFontSize": MessageLookupByLibrary.simpleMessage("Schriftgröße"),
    "coverIcon": MessageLookupByLibrary.simpleMessage("Symbol"),
    "coverOverVideoSetting": MessageLookupByLibrary.simpleMessage(
      "Cover über Videohintergrund anzeigen",
    ),
    "coverShape": MessageLookupByLibrary.simpleMessage("Form"),
    "coverTitleBottom": MessageLookupByLibrary.simpleMessage("Unten"),
    "coverTitleCentre": MessageLookupByLibrary.simpleMessage("Mitte"),
    "coverTitleHidden": MessageLookupByLibrary.simpleMessage("Ausgeblendet"),
    "coverTitlePosition": MessageLookupByLibrary.simpleMessage("Position"),
    "coverTitleTop": MessageLookupByLibrary.simpleMessage("Oben"),
    "create": MessageLookupByLibrary.simpleMessage("Erstellen"),
    "createAKey": MessageLookupByLibrary.simpleMessage("Schlüssel erstellen"),
    "createGithubIssue": MessageLookupByLibrary.simpleMessage(
      "GitHub-Issue erstellen",
    ),
    "createGithubIssueSubtitle": MessageLookupByLibrary.simpleMessage(
      "Fehler melden oder Funktion vorschlagen",
    ),
    "createKeyOnRocksky": MessageLookupByLibrary.simpleMessage(
      "Schlüssel auf rocksky.app erstellen",
    ),
    "createLastFmApiAccount": MessageLookupByLibrary.simpleMessage(
      "API-Konto auf last.fm erstellen",
    ),
    "createPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist erstellen",
    ),
    "currentMarker": MessageLookupByLibrary.simpleMessage("Aktuell"),
    "currentOnlineDevices": m36,
    "dateAdded": MessageLookupByLibrary.simpleMessage("Hinzugefügt am"),
    "dateAddedField": MessageLookupByLibrary.simpleMessage("Hinzugefügt am"),
    "dateLiked": MessageLookupByLibrary.simpleMessage(
      "Als Favorit markiert am",
    ),
    "daysAgo": m37,
    "daysCount": m38,
    "defaultBrowseTab": MessageLookupByLibrary.simpleMessage(
      "Standard-Tab unter „Durchsuchen“",
    ),
    "defaultStartPage": MessageLookupByLibrary.simpleMessage(
      "Standard-Startseite",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Löschen"),
    "deleteDownloadQuestion": MessageLookupByLibrary.simpleMessage(
      "Download löschen?",
    ),
    "deleteDownloadedNameQuestion": m39,
    "deleteNameQuestion": m40,
    "deletePlaylist": MessageLookupByLibrary.simpleMessage("Playlist löschen"),
    "deleteSmartPlaylist": MessageLookupByLibrary.simpleMessage(
      "Intelligente Playlist löschen",
    ),
    "deleteSmartPlaylistDownloadedNote": MessageLookupByLibrary.simpleMessage(
      "Ihre Regeln und ihre Downloads auf diesem Gerät werden gelöscht. Die Songs bleiben in deiner Mediathek.",
    ),
    "deleteSmartPlaylistNote": MessageLookupByLibrary.simpleMessage(
      "Ihre Regeln werden gelöscht. Die Songs bleiben in deiner Mediathek.",
    ),
    "deviceListSentThankYou": MessageLookupByLibrary.simpleMessage(
      "Geräteliste gesendet. Danke!",
    ),
    "deviceName": MessageLookupByLibrary.simpleMessage("Gerätename"),
    "deviceNameFormNote": MessageLookupByLibrary.simpleMessage(
      "Andere Geräte sehen diesen Namen in der Geräteauswahl für die Übergabe. Lass das Feld leer, um den Standardnamen zu verwenden.",
    ),
    "deviceNameLabel": m41,
    "deviceNameNote": MessageLookupByLibrary.simpleMessage(
      "Name dieses Geräts in der Geräteauswahl für die Übergabe.",
    ),
    "direct": MessageLookupByLibrary.simpleMessage("Direkt"),
    "disableAutoGeneratedPlaylists": MessageLookupByLibrary.simpleMessage(
      "Automatisch erstellte Playlists deaktivieren",
    ),
    "disabled": MessageLookupByLibrary.simpleMessage("Aus"),
    "discNumber": m42,
    "discogsArtist": MessageLookupByLibrary.simpleMessage("Discogs-Künstler"),
    "discogsMaster": MessageLookupByLibrary.simpleMessage("Discogs-Master"),
    "discogsRelease": MessageLookupByLibrary.simpleMessage("Discogs-Release"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Trennen"),
    "discordAlbumArtNote": MessageLookupByLibrary.simpleMessage(
      "Cover werden auf MusicBrainz anhand von Album und Künstler gesucht und können daher von den Covern auf deinem Server abweichen.",
    ),
    "discordAlbumArtSetting": MessageLookupByLibrary.simpleMessage(
      "Albumcover auf Discord anzeigen",
    ),
    "discordPresenceSetting": MessageLookupByLibrary.simpleMessage(
      "Auf Discord teilen, was ich höre",
    ),
    "discover": MessageLookupByLibrary.simpleMessage("Entdecken"),
    "discoverMusicOn": m43,
    "dismiss": MessageLookupByLibrary.simpleMessage("Ausblenden"),
    "donate": MessageLookupByLibrary.simpleMessage("Spenden"),
    "donateIntro": MessageLookupByLibrary.simpleMessage(
      "Hallo, ich bin Alex, der Entwickler von JellyBox. Ich arbeite jeden Tag daran, neue Funktionen und Verbesserungen zu liefern. Wenn du dich je gefragt hast, wie du Danke sagen kannst: Ein Kaffee sagt mehr als alles andere.",
    ),
    "donateSubtitle": MessageLookupByLibrary.simpleMessage(
      "Damit kann ich neue Geräte kaufen, für die ich JellyBox entwickeln und auf denen ich testen kann.",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Fertig"),
    "download": MessageLookupByLibrary.simpleMessage("Herunterladen"),
    "downloadLocationNote": MessageLookupByLibrary.simpleMessage(
      "Du kannst das nur ändern, wenn du keine Downloads hast.",
    ),
    "downloadQuality": MessageLookupByLibrary.simpleMessage("Downloadqualität"),
    "downloadQualityNote": MessageLookupByLibrary.simpleMessage(
      "Songs über dem Limit werden vor dem Speichern von deinem Server umgewandelt. Gilt nur für neue Downloads.",
    ),
    "downloadSettings": MessageLookupByLibrary.simpleMessage(
      "Download-Einstellungen",
    ),
    "downloadSyncNote": MessageLookupByLibrary.simpleMessage(
      "Heruntergeladene Playlists werden mit deinem Server abgeglichen: Neue Songs werden heruntergeladen, entfernte Songs gelöscht. Ohne diese Einstellung erfolgt der Abgleich nur im WLAN.",
    ),
    "downloadSyncOnCellularSetting": MessageLookupByLibrary.simpleMessage(
      "Heruntergeladene Playlists auch über Mobilfunk aktualisieren",
    ),
    "downloadTo": MessageLookupByLibrary.simpleMessage("Speichern auf"),
    "downloaded": MessageLookupByLibrary.simpleMessage("Heruntergeladen"),
    "downloadedToThisDevice": MessageLookupByLibrary.simpleMessage(
      "Auf dieses Gerät heruntergeladen",
    ),
    "downloadingCount": m44,
    "downloadingPercent": m45,
    "downloads": MessageLookupByLibrary.simpleMessage("Downloads"),
    "downloadsDeletedNote": m46,
    "downloadsStillAvailable": MessageLookupByLibrary.simpleMessage(
      "Downloads sind weiterhin verfügbar",
    ),
    "dragAndDropFilesAndFolders": MessageLookupByLibrary.simpleMessage(
      "Dateien und Ordner hierher ziehen",
    ),
    "dropToAddToLibrary": MessageLookupByLibrary.simpleMessage(
      "Loslassen, um zur Mediathek hinzuzufügen",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("Ändern"),
    "editCover": MessageLookupByLibrary.simpleMessage("Cover bearbeiten"),
    "editRules": MessageLookupByLibrary.simpleMessage("Regeln bearbeiten"),
    "editSmartPlaylist": MessageLookupByLibrary.simpleMessage(
      "Intelligente Playlist bearbeiten",
    ),
    "email": MessageLookupByLibrary.simpleMessage("E-Mail"),
    "emailMe": MessageLookupByLibrary.simpleMessage("Schreib mir"),
    "emptyCache": MessageLookupByLibrary.simpleMessage("Cache leeren"),
    "emptyCacheQuestion": MessageLookupByLibrary.simpleMessage("Cache leeren?"),
    "emptyCacheWarning": MessageLookupByLibrary.simpleMessage(
      "Songs, die für die Offline-Wiedergabe vorab zwischengespeichert wurden, werden gelöscht.",
    ),
    "enableBrowseTab": m47,
    "enablePins": MessageLookupByLibrary.simpleMessage("Anheften aktivieren"),
    "enabled": MessageLookupByLibrary.simpleMessage("Aktiviert"),
    "enterANameFirst": MessageLookupByLibrary.simpleMessage(
      "Gib zuerst einen Namen ein.",
    ),
    "enterAServerAddress": MessageLookupByLibrary.simpleMessage(
      "Serveradresse eingeben",
    ),
    "enterCompanionAddress": MessageLookupByLibrary.simpleMessage(
      "Gib die Adresse des Companion ein",
    ),
    "enterIpOrUrl": MessageLookupByLibrary.simpleMessage(
      "Gib eine IP-Adresse oder eine URL ein.",
    ),
    "enterLastFmKeyAndSecret": MessageLookupByLibrary.simpleMessage(
      "Gib deinen Last.fm-API-Schlüssel und dein Shared Secret ein",
    ),
    "enterLidarrAddress": MessageLookupByLibrary.simpleMessage(
      "Gib die Adresse deines Lidarr-Servers ein",
    ),
    "enterLidarrApiKey": MessageLookupByLibrary.simpleMessage(
      "Gib den Lidarr-API-Schlüssel ein",
    ),
    "enterServiceServerAddress": m48,
    "enterServiceToken": m49,
    "enterTheServerAddress": MessageLookupByLibrary.simpleMessage(
      "Gib die Serveradresse ein.",
    ),
    "enterValidServiceApiUrl": m50,
    "enterYourServerAddress": MessageLookupByLibrary.simpleMessage(
      "Gib deine Serveradresse ein",
    ),
    "eps": MessageLookupByLibrary.simpleMessage("EPs"),
    "errorWithDetails": m51,
    "exitStudioMode": MessageLookupByLibrary.simpleMessage(
      "Studio-Modus beenden",
    ),
    "expandSidebar": MessageLookupByLibrary.simpleMessage(
      "Seitenleiste ausklappen",
    ),
    "experimental": MessageLookupByLibrary.simpleMessage("experimentell"),
    "expired": MessageLookupByLibrary.simpleMessage("Abgelaufen"),
    "expires": MessageLookupByLibrary.simpleMessage("Läuft ab"),
    "fanartArtistBackgroundsSetting": MessageLookupByLibrary.simpleMessage(
      "fanart.tv-Hintergründe auf Künstlerseiten anzeigen",
    ),
    "fanartKeysNote": MessageLookupByLibrary.simpleMessage(
      "Beide sind optional. Mit einem Projektschlüssel verbindet sich JellyBox direkt mit fanart.tv statt über JellyBox Link. Mit einem persönlichen Schlüssel aus deinem fanart.tv-Profil werden neue Bilder früher angezeigt. Lass beide Felder leer, um wieder JellyBox Link zu nutzen.",
    ),
    "fanartRejectedKeys": MessageLookupByLibrary.simpleMessage(
      "fanart.tv hat diese Schlüssel abgelehnt",
    ),
    "fansCount": m52,
    "fast": MessageLookupByLibrary.simpleMessage("Schnell"),
    "favourites": MessageLookupByLibrary.simpleMessage("Favoriten"),
    "filesCount": m53,
    "filesNotUsed": m54,
    "findInThisList": MessageLookupByLibrary.simpleMessage(
      "In dieser Liste suchen",
    ),
    "finishConnecting": MessageLookupByLibrary.simpleMessage(
      "Verbindung abschließen",
    ),
    "finishedListening": MessageLookupByLibrary.simpleMessage(
      "Als fertig gehört markieren",
    ),
    "flippingCoversBehindPlayerSetting": MessageLookupByLibrary.simpleMessage(
      "Umklappende Cover hinter dem Player anzeigen",
    ),
    "floating": MessageLookupByLibrary.simpleMessage("Schwebend"),
    "flowTuning": MessageLookupByLibrary.simpleMessage("Flow anpassen"),
    "fluid": MessageLookupByLibrary.simpleMessage("Fluid"),
    "forget": MessageLookupByLibrary.simpleMessage("Vergessen"),
    "forgetDevice": MessageLookupByLibrary.simpleMessage("Gerät vergessen"),
    "forgetMixesDebug": MessageLookupByLibrary.simpleMessage(
      "Gespeicherte Mixe löschen (zum erneuten Synchronisieren neu starten) (Debug)",
    ),
    "forgotPassword": MessageLookupByLibrary.simpleMessage(
      "Passwort vergessen?",
    ),
    "format": MessageLookupByLibrary.simpleMessage("Format"),
    "foundOnMusicBrainz": MessageLookupByLibrary.simpleMessage(
      "Auf MusicBrainz gefunden",
    ),
    "frequentlyPlayed": MessageLookupByLibrary.simpleMessage("Oft gespielt"),
    "fromSource": m55,
    "general": MessageLookupByLibrary.simpleMessage("Allgemein"),
    "generalSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "Sprache, DLNA-Geräte",
    ),
    "generalSettingsSummaryWithWindow": MessageLookupByLibrary.simpleMessage(
      "Sprache, Verhalten beim Schließen des Fensters, DLNA-Geräte",
    ),
    "generateMoodCovers": MessageLookupByLibrary.simpleMessage(
      "Cover für Stimmungen erzeugen",
    ),
    "genre": MessageLookupByLibrary.simpleMessage("Genre"),
    "genreMix": MessageLookupByLibrary.simpleMessage("Genre-Mix"),
    "genres": MessageLookupByLibrary.simpleMessage("Genres"),
    "getACode": MessageLookupByLibrary.simpleMessage("Code anfordern"),
    "getKeysOnFanart": MessageLookupByLibrary.simpleMessage(
      "Schlüssel bei fanart.tv holen",
    ),
    "getTokenFromListenBrainz": MessageLookupByLibrary.simpleMessage(
      "Hol dir dein Token auf listenbrainz.org",
    ),
    "getYourToken": MessageLookupByLibrary.simpleMessage("Token holen"),
    "gigabytesLabel": m56,
    "githubSponsors": MessageLookupByLibrary.simpleMessage("GitHub Sponsors"),
    "goOffline": MessageLookupByLibrary.simpleMessage("Offline gehen"),
    "goOnline": MessageLookupByLibrary.simpleMessage("Online gehen"),
    "goToAlbum": MessageLookupByLibrary.simpleMessage("Zum Album"),
    "goToArtist": MessageLookupByLibrary.simpleMessage("Zum Künstler"),
    "gotIt": MessageLookupByLibrary.simpleMessage("Verstanden"),
    "groupVolume": MessageLookupByLibrary.simpleMessage("Gruppenlautstärke"),
    "hard": MessageLookupByLibrary.simpleMessage("Stark"),
    "hardEdges": MessageLookupByLibrary.simpleMessage("Harte Kanten"),
    "hideContinuityInCastPickerSetting": MessageLookupByLibrary.simpleMessage(
      "Übergabe in der Geräteauswahl ausblenden",
    ),
    "hideFavourites": MessageLookupByLibrary.simpleMessage(
      "Favoriten ausblenden",
    ),
    "hideLiveCover": MessageLookupByLibrary.simpleMessage(
      "Live-Cover ausblenden",
    ),
    "hideLyrics": MessageLookupByLibrary.simpleMessage("Songtext ausblenden"),
    "hideLyricsAndQueue": MessageLookupByLibrary.simpleMessage(
      "Liedtext und Warteschlange ausblenden",
    ),
    "hideQueue": MessageLookupByLibrary.simpleMessage(
      "Warteschlange ausblenden",
    ),
    "hideRecentReleases": MessageLookupByLibrary.simpleMessage(
      "Neue Veröffentlichungen ausblenden",
    ),
    "hideRecentlyPlayed": MessageLookupByLibrary.simpleMessage(
      "Kürzlich gespielt ausblenden",
    ),
    "hideSongRatings": MessageLookupByLibrary.simpleMessage(
      "Songbewertungen ausblenden",
    ),
    "hideTitlesOnCustomCovers": MessageLookupByLibrary.simpleMessage(
      "Titel auf Kacheln mit eigenem Cover ausblenden",
    ),
    "hideToTray": MessageLookupByLibrary.simpleMessage(
      "In den Infobereich minimieren",
    ),
    "highestFirst": MessageLookupByLibrary.simpleMessage("Absteigend"),
    "history": MessageLookupByLibrary.simpleMessage("Verlauf"),
    "home": MessageLookupByLibrary.simpleMessage("Start"),
    "homeAddress": MessageLookupByLibrary.simpleMessage("Lokale Adresse"),
    "homeAddressDescription": MessageLookupByLibrary.simpleMessage(
      "Die Hauptadresse dieses Servers. Ändere sie, wenn der Server eine neue IP-Adresse oder Domain hat. Du bleibst angemeldet.",
    ),
    "homePage": MessageLookupByLibrary.simpleMessage("Startseite"),
    "homePageRefreshed": MessageLookupByLibrary.simpleMessage(
      "Startseite aktualisiert",
    ),
    "homeSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "Zeilen und angeheftete Inhalte auf der Startseite",
    ),
    "hour": MessageLookupByLibrary.simpleMessage("Stunde"),
    "hoursAgo": m57,
    "hoursMinutesShort": m58,
    "hoursShort": m59,
    "imageCacheCleared": MessageLookupByLibrary.simpleMessage(
      "Bild-Cache geleert",
    ),
    "import": MessageLookupByLibrary.simpleMessage("Importieren"),
    "importStartsAfterPairing": MessageLookupByLibrary.simpleMessage(
      "Der Import startet, sobald du die App mit dem Companion-Plugin gekoppelt hast",
    ),
    "imports": MessageLookupByLibrary.simpleMessage("Importe"),
    "inLidarrNotMonitored": MessageLookupByLibrary.simpleMessage(
      "In Lidarr, nicht überwacht",
    ),
    "inMinutesCount": m60,
    "inNamed": m61,
    "inNamedOnThisDevice": m62,
    "inUse": MessageLookupByLibrary.simpleMessage("In Verwendung"),
    "inYourLibrary": MessageLookupByLibrary.simpleMessage(
      "In deiner Mediathek",
    ),
    "infinite": MessageLookupByLibrary.simpleMessage("Unbegrenzt"),
    "infiniteFloating": MessageLookupByLibrary.simpleMessage(
      "Unendlich schwebend",
    ),
    "infinitePlayback": MessageLookupByLibrary.simpleMessage(
      "Endlose Wiedergabe",
    ),
    "infinitePlaybackNote": MessageLookupByLibrary.simpleMessage(
      "Bevor die Warteschlange endet, werden ähnliche Songs wie die zuletzt abgespielten hinzugefügt. Bei aktiver Wiederholfunktion ist diese Funktion pausiert.",
    ),
    "instantMix": MessageLookupByLibrary.simpleMessage("Sofortmix"),
    "integrations": MessageLookupByLibrary.simpleMessage("Integrationen"),
    "integrationsSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "Scrobbling, Cover und Bilder, Lidarr, Companion",
    ),
    "interfaceSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "Startseite, Listen, Farben",
    ),
    "interfaceTitle": MessageLookupByLibrary.simpleMessage("Oberfläche"),
    "internalStorage": MessageLookupByLibrary.simpleMessage(
      "Interner Speicher",
    ),
    "invalidApiKey": MessageLookupByLibrary.simpleMessage(
      "Der Server hat diesen API-Schlüssel nicht akzeptiert.",
    ),
    "invalidCredentials": MessageLookupByLibrary.simpleMessage(
      "Benutzername oder Passwort falsch",
    ),
    "isPublic": MessageLookupByLibrary.simpleMessage("Öffentlich"),
    "issuedBy": MessageLookupByLibrary.simpleMessage("Ausgestellt von"),
    "issuedTo": MessageLookupByLibrary.simpleMessage("Ausgestellt für"),
    "itemsCount": m63,
    "jellyboxCantConnect": MessageLookupByLibrary.simpleMessage(
      "JellyBox kann keine Verbindung zu deinem Server herstellen",
    ),
    "jellyboxLinkNotConnected": MessageLookupByLibrary.simpleMessage(
      "JellyBox Link nicht verbunden",
    ),
    "jellyboxLogSubject": MessageLookupByLibrary.simpleMessage(
      "JellyBox-Protokoll",
    ),
    "jellyboxWillReconnect": MessageLookupByLibrary.simpleMessage(
      "JellyBox verbindet sich wieder, sobald dein Server erreichbar ist.",
    ),
    "join": MessageLookupByLibrary.simpleMessage("Beitreten"),
    "joinDiscord": MessageLookupByLibrary.simpleMessage("Discord beitreten"),
    "joinDiscordSubtitle": MessageLookupByLibrary.simpleMessage(
      "Chatte mit mir (Alex, dem Entwickler) und anderen Nutzern",
    ),
    "joinGroup": MessageLookupByLibrary.simpleMessage("Zur Gruppe hinzufügen"),
    "jumpBackIn": MessageLookupByLibrary.simpleMessage("Weiterhören"),
    "jumpToALetter": MessageLookupByLibrary.simpleMessage(
      "Zu einem Buchstaben springen",
    ),
    "jumpToLetter": m64,
    "kbpsLabel": m65,
    "keepDownload": MessageLookupByLibrary.simpleMessage("Behalten"),
    "keepOnOpeningDownloadNote": m66,
    "keepTheDownloadQuestion": MessageLookupByLibrary.simpleMessage(
      "Download behalten?",
    ),
    "keepTheScreenOn": MessageLookupByLibrary.simpleMessage(
      "Bildschirm eingeschaltet lassen",
    ),
    "koitoApiKeyIntro": MessageLookupByLibrary.simpleMessage(
      "Erstelle in Koito unter Settings → API Keys einen API-Schlüssel und füge ihn hier ein.",
    ),
    "landscapePlayer": MessageLookupByLibrary.simpleMessage(
      "Player im Querformat",
    ),
    "language": MessageLookupByLibrary.simpleMessage("Sprache"),
    "largerLyrics": MessageLookupByLibrary.simpleMessage("Größerer Liedtext"),
    "lastDayOfYear": m67,
    "lastFmAuthorizationExpired": MessageLookupByLibrary.simpleMessage(
      "Die Last.fm-Autorisierung ist abgelaufen. Fang noch einmal an.",
    ),
    "lastFmAuthorizingNote": MessageLookupByLibrary.simpleMessage(
      "Erlaube JellyBox auf der geöffneten Last.fm-Seite den Zugriff, komm dann zurück und tippe auf „Fertig“.",
    ),
    "lastFmConnectNote": MessageLookupByLibrary.simpleMessage(
      "Gib den API-Schlüssel und das Shared Secret deines Last.fm-API-Kontos ein. Lass beim Erstellen „Callback URL“ und „Application homepage“ leer. JellyBox öffnet dann last.fm, damit du das Scrobbeln erlauben kannst.",
    ),
    "lastFmNotAllowedYet": MessageLookupByLibrary.simpleMessage(
      "Last.fm hat den Zugriff noch nicht erlaubt. Schließ den Vorgang im Browser ab und tippe dann erneut auf „Fertig“.",
    ),
    "lastFmRefusedConnection": m68,
    "lastFmRefusedRequest": m69,
    "lastFmRejectedKeyAndSecret": MessageLookupByLibrary.simpleMessage(
      "Last.fm hat den API-Schlüssel und das Shared Secret nicht akzeptiert",
    ),
    "lastFmRejectedSession": MessageLookupByLibrary.simpleMessage(
      "Last.fm hat die gespeicherte Sitzung abgelehnt. Verbinde dich erneut.",
    ),
    "lastFmWaitingForAllow": MessageLookupByLibrary.simpleMessage(
      "Warte darauf, dass du JellyBox bei Last.fm erlaubst.",
    ),
    "lastPlayed": MessageLookupByLibrary.simpleMessage("Zuletzt gespielt"),
    "layout": MessageLookupByLibrary.simpleMessage("Layout"),
    "leave": MessageLookupByLibrary.simpleMessage("Verlassen"),
    "leaveGroup": MessageLookupByLibrary.simpleMessage("Gruppe verlassen"),
    "leaveOfflineMode": MessageLookupByLibrary.simpleMessage(
      "Offlinemodus beenden",
    ),
    "left": MessageLookupByLibrary.simpleMessage("Links"),
    "leftSide": MessageLookupByLibrary.simpleMessage("Linke Seite"),
    "length": MessageLookupByLibrary.simpleMessage("Länge"),
    "letterRulerSetting": MessageLookupByLibrary.simpleMessage(
      "A–Z-Index in alphabetisch sortierten Listen anzeigen",
    ),
    "libraries": MessageLookupByLibrary.simpleMessage("Mediatheken"),
    "librariesLoadFailed": MessageLookupByLibrary.simpleMessage(
      "Deine Mediatheken konnten nicht geladen werden.",
    ),
    "librariesOfflineMessage": MessageLookupByLibrary.simpleMessage(
      "Du bist offline, daher können deine Mediatheken nicht geladen werden.",
    ),
    "library": MessageLookupByLibrary.simpleMessage("Mediathek"),
    "libraryNamed": m70,
    "lidarrAddedTitle": m71,
    "lidarrAddingPercent": m72,
    "lidarrAddsTitleAt": m73,
    "lidarrApiKeyNote": MessageLookupByLibrary.simpleMessage(
      "Den API-Schlüssel findest du in Lidarr unter Settings > General.",
    ),
    "lidarrCouldNotFind": m74,
    "lidarrFoundPickOne": MessageLookupByLibrary.simpleMessage(
      "Lidarr hat Folgendes gefunden, wähle das Richtige aus:",
    ),
    "lidarrHasTitleNotMonitored": m75,
    "lidarrHideAddButtonSetting": MessageLookupByLibrary.simpleMessage(
      "„Zu Lidarr hinzufügen“ ausblenden",
    ),
    "lidarrIsSearchingFor": m76,
    "lidarrMetadataValue": m77,
    "lidarrMonitored": MessageLookupByLibrary.simpleMessage("Überwacht"),
    "lidarrMonitorsTitle": m78,
    "lidarrNotConnected": MessageLookupByLibrary.simpleMessage(
      "Lidarr ist nicht verbunden",
    ),
    "lidarrNowMonitors": m79,
    "lidarrQualityValue": m80,
    "lidarrRequestFailed": m81,
    "lidarrRootFolderValue": m82,
    "lidarrSearchOnAddSetting": MessageLookupByLibrary.simpleMessage(
      "Lidarr direkt nach dem Hinzufügen nach Downloads suchen lassen",
    ),
    "lidarrWillAdd": MessageLookupByLibrary.simpleMessage("Lidarr fügt hinzu:"),
    "like": MessageLookupByLibrary.simpleMessage("Favorisieren"),
    "liked": MessageLookupByLibrary.simpleMessage("Favorisiert"),
    "likedSongs": MessageLookupByLibrary.simpleMessage("Lieblingssongs"),
    "likedSongsNotDownloaded": MessageLookupByLibrary.simpleMessage(
      "Lieblingssongs sind nicht heruntergeladen.",
    ),
    "limitSongsPerArtist": MessageLookupByLibrary.simpleMessage(
      "Titel pro Künstler begrenzen",
    ),
    "link": MessageLookupByLibrary.simpleMessage("Verbinden"),
    "linkATv": MessageLookupByLibrary.simpleMessage("Fernseher verknüpfen"),
    "linkPrivacyArtworkFanart": MessageLookupByLibrary.simpleMessage(
      "Künstlerhintergründe von fanart.tv werden über Link nur mit der MusicBrainz-ID des Künstlers abgerufen.",
    ),
    "linkPrivacyArtworkTitle": MessageLookupByLibrary.simpleMessage(
      "Bildersuche",
    ),
    "linkPrivacyContinuityIds": MessageLookupByLibrary.simpleMessage(
      "Element-IDs sind nur auf deinem Server aussagekräftig. Songtitel, Künstler, Cover und Audiodaten werden nie über Link übertragen. Jedes Gerät ruft die zugehörigen Daten über die IDs auf deinem eigenen Server ab.",
    ),
    "linkPrivacyContinuityLatest": MessageLookupByLibrary.simpleMessage(
      "Link speichert die letzte Sitzung, damit ein Gerät, das sich wieder verbindet, sie übernehmen kann.",
    ),
    "linkPrivacyContinuitySession": MessageLookupByLibrary.simpleMessage(
      "Die aktuelle Wiedergabesitzung wird zwischen deinen Geräten geteilt: Element-IDs von deinem Server, Position in der Warteschlange, Wiedergabeposition, Wiedergabestatus (läuft oder pausiert), Zufallswiedergabe, Wiederholung und Lautstärke.",
    ),
    "linkPrivacyContinuityTitle": MessageLookupByLibrary.simpleMessage(
      "Übergabe und Fernsteuerung",
    ),
    "linkPrivacyRelayDiagnostics": MessageLookupByLibrary.simpleMessage(
      "Der Serverbesitzer kann im Plugin die Diagnose einschalten, um Hilfe bei einem Problem zu bekommen. Dabei werden Anzahl der Anfragen, Statuscodes, Zeiten und Bytes pro Stream geteilt. Inhalte, Element-IDs, Benutzernamen, Tokens oder IP-Adressen der Hörer werden nie geteilt, und die Diagnose ist standardmäßig aus.",
    ),
    "linkPrivacyRelayEncrypted": MessageLookupByLibrary.simpleMessage(
      "Die Verbindung zwischen dieser App und dem JellyBox Relay-Plugin auf deinem Server ist Ende-zu-Ende-verschlüsselt. Das Relay leitet verschlüsselte Bytes weiter und kann weder Anfragen, Anmeldungen, Songnamen noch Audio lesen.",
    ),
    "linkPrivacyRelaySameNetwork": MessageLookupByLibrary.simpleMessage(
      "Deshalb musst du für die erste Verbindung im selben Netzwerk wie dein Server sein: Die App und dein Server tauschen dort Verschlüsselungsschlüssel aus, die dem Relay nie bekannt werden. Entschuldige die Umstände, aber Sicherheit und Datenschutz sind mir sehr wichtig.",
    ),
    "linkPrivacyRelayTitle": MessageLookupByLibrary.simpleMessage(
      "Fernzugriff über das Relay",
    ),
    "linkSyncSetting": MessageLookupByLibrary.simpleMessage(
      "Wiedergabeverlauf, gespeicherte Wiedergabepositionen, angeheftete Inhalte und Ansichtseinstellungen mit meinen anderen Geräten synchronisieren",
    ),
    "linkTvNote": MessageLookupByLibrary.simpleMessage(
      "Öffne auf dem Fernseher die Einstellungen und wähle „Verbinden“ unter JellyBox Link. Gib den dort angezeigten Code hier ein.",
    ),
    "linking": MessageLookupByLibrary.simpleMessage("Verknüpfen…"),
    "list": MessageLookupByLibrary.simpleMessage("Liste"),
    "liveCoverArt": MessageLookupByLibrary.simpleMessage("Live-Cover"),
    "loadMore": MessageLookupByLibrary.simpleMessage("Mehr laden…"),
    "loading": MessageLookupByLibrary.simpleMessage("Wird geladen…"),
    "loadingPreview": MessageLookupByLibrary.simpleMessage(
      "Vorschau wird geladen",
    ),
    "lockTheProgressBar": MessageLookupByLibrary.simpleMessage(
      "Fortschrittsleiste sperren",
    ),
    "lockTheProgressBarNote": MessageLookupByLibrary.simpleMessage(
      "Ein Tippen auf die Fortschrittsleiste im eingeklappten Player öffnet „Läuft gerade“, statt die Position zu ändern. In „Läuft gerade“ kannst du weiterhin spulen.",
    ),
    "logOut": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "logOutOfAllServers": MessageLookupByLibrary.simpleMessage(
      "Von allen Servern abmelden",
    ),
    "logOutOfName": m83,
    "logOutOfServer": m84,
    "logOutOfThisServer": MessageLookupByLibrary.simpleMessage(
      "Von diesem Server abmelden",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Benutzername"),
    "loginToLastProfile": MessageLookupByLibrary.simpleMessage(
      "Mit letztem Profil anmelden",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "look": MessageLookupByLibrary.simpleMessage("Aussehen"),
    "lookingForItAt": m85,
    "lookingForLyrics": MessageLookupByLibrary.simpleMessage(
      "Songtext wird gesucht",
    ),
    "lookingItUpOnMusicBrainz": MessageLookupByLibrary.simpleMessage(
      "Suche auf MusicBrainz…",
    ),
    "lookingOnYourNetwork": MessageLookupByLibrary.simpleMessage(
      "Suche in deinem Netzwerk…",
    ),
    "lookingUpInLidarr": m86,
    "lookingUpOnMusicBrainz": MessageLookupByLibrary.simpleMessage(
      "Suche auf MusicBrainz",
    ),
    "lowestFirst": MessageLookupByLibrary.simpleMessage("Aufsteigend"),
    "lrclibLyricsNote": MessageLookupByLibrary.simpleMessage(
      "Falls dein Server keinen Songtext für einen Song hat, wird er auf lrclib.net gesucht, einer kostenlosen öffentlichen Songtext-Datenbank.",
    ),
    "lrclibLyricsSetting": MessageLookupByLibrary.simpleMessage(
      "Fehlende Songtexte auf LRCLIB suchen",
    ),
    "lyrics": MessageLookupByLibrary.simpleMessage("Songtexte"),
    "lyricsAndQueue": MessageLookupByLibrary.simpleMessage(
      "Liedtext und Warteschlange",
    ),
    "lyricsAndQueueBesidePlayerSetting": MessageLookupByLibrary.simpleMessage(
      "Liedtext und Warteschlange neben dem Player anzeigen",
    ),
    "lyricsBlur": MessageLookupByLibrary.simpleMessage(
      "Unschärfe anderer Zeilen",
    ),
    "lyricsTextAlignment": MessageLookupByLibrary.simpleMessage(
      "Ausrichtung der Songtexte",
    ),
    "lyricsTextSize": MessageLookupByLibrary.simpleMessage(
      "Schriftgröße der Songtexte",
    ),
    "madeForYou": MessageLookupByLibrary.simpleMessage("Für dich"),
    "manualDlnaDevicesNote": MessageLookupByLibrary.simpleMessage(
      "Fügt der Geräteauswahl eine Option hinzu, um ein DLNA-Gerät über seine Adresse hinzuzufügen – für Netzwerke, in denen Geräte nicht automatisch gefunden werden, etwa Tailscale oder ein anderes VPN.",
    ),
    "manualDlnaDevicesSetting": MessageLookupByLibrary.simpleMessage(
      "Hinzufügen von DLNA-Geräten per direkter URL erlauben",
    ),
    "manualOfflineBanner": MessageLookupByLibrary.simpleMessage(
      "Du bist im manuellen Offlinemodus",
    ),
    "medium": MessageLookupByLibrary.simpleMessage("Mittel"),
    "megabytesLabel": m87,
    "menu": MessageLookupByLibrary.simpleMessage("Menü"),
    "merryChristmasEve": MessageLookupByLibrary.simpleMessage(
      "Frohen Heiligabend",
    ),
    "metadataProfile": MessageLookupByLibrary.simpleMessage("Metadatenprofil"),
    "middle": MessageLookupByLibrary.simpleMessage("Mitte"),
    "minimal": MessageLookupByLibrary.simpleMessage("Minimal"),
    "minimize": MessageLookupByLibrary.simpleMessage("Minimieren"),
    "minute": MessageLookupByLibrary.simpleMessage("Minute"),
    "minutes": MessageLookupByLibrary.simpleMessage("Minuten"),
    "minutesAbbreviated": m88,
    "minutesAgo": m89,
    "minutesCount": m90,
    "minutesShort": m91,
    "mix": MessageLookupByLibrary.simpleMessage("Mix"),
    "mixNoLongerAvailable": MessageLookupByLibrary.simpleMessage(
      "Dieser Mix ist nicht mehr verfügbar",
    ),
    "mixOrder": MessageLookupByLibrary.simpleMessage("Mix-Reihenfolge"),
    "monitor": MessageLookupByLibrary.simpleMessage("Überwachen"),
    "monitorArtist": MessageLookupByLibrary.simpleMessage(
      "Künstler überwachen",
    ),
    "monitorArtistNote": m92,
    "monitorArtistSubtitle": MessageLookupByLibrary.simpleMessage(
      "Lidarr überwacht den Künstler auch auf neue Veröffentlichungen",
    ),
    "monitorArtistUncheckNote": MessageLookupByLibrary.simpleMessage(
      "Deaktiviere „Künstler überwachen“, um nur dieses Album hinzuzufügen. Dieser Hinweis wird nur einmal angezeigt.",
    ),
    "monitorThisArtistNote": MessageLookupByLibrary.simpleMessage(
      "Wenn du den Künstler überwachst, überwacht Lidarr jedes Album dieses Künstlers, nicht nur dieses. Lidarr fügt außerdem laufend neue Veröffentlichungen hinzu, sobald sie erscheinen.",
    ),
    "moods": MessageLookupByLibrary.simpleMessage("Stimmungen"),
    "moodsNote": MessageLookupByLibrary.simpleMessage(
      "Stimmungen sind AudioMuse-AI-Playlists, deren Name auf _automatic endet. Sie erscheinen, sobald dein Server mindestens eine davon hat.",
    ),
    "more": MessageLookupByLibrary.simpleMessage("Mehr"),
    "moreFrom": m93,
    "moreOptions": MessageLookupByLibrary.simpleMessage("Weitere Optionen"),
    "mosaic": MessageLookupByLibrary.simpleMessage("Mosaik"),
    "mostPlayedLast30Days": MessageLookupByLibrary.simpleMessage(
      "Am häufigsten gespielt in den letzten 30 Tagen",
    ),
    "multiLibrarySelectionSetting": MessageLookupByLibrary.simpleMessage(
      "Auswahl mehrerer Mediatheken erlauben",
    ),
    "multiUserSetting": MessageLookupByLibrary.simpleMessage(
      "Mehrere Benutzer erlauben",
    ),
    "music": MessageLookupByLibrary.simpleMessage("Musik"),
    "musicBrainzArtist": MessageLookupByLibrary.simpleMessage(
      "MusicBrainz-Künstler",
    ),
    "musicBrainzRecording": MessageLookupByLibrary.simpleMessage(
      "MusicBrainz-Aufnahme",
    ),
    "musicBrainzRelease": MessageLookupByLibrary.simpleMessage(
      "MusicBrainz-Veröffentlichung",
    ),
    "musicBrainzReleaseGroup": MessageLookupByLibrary.simpleMessage(
      "MusicBrainz-Release-Gruppe",
    ),
    "musicBrainzTrack": MessageLookupByLibrary.simpleMessage(
      "MusicBrainz-Titel",
    ),
    "mute": MessageLookupByLibrary.simpleMessage("Stummschalten"),
    "muted": MessageLookupByLibrary.simpleMessage("Stumm"),
    "myNewPlaylist": MessageLookupByLibrary.simpleMessage(
      "Meine neue Playlist",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "nameAlreadyInLidarr": m94,
    "nameGroup": m95,
    "nameMix": m96,
    "nameRadio": m97,
    "nameWillBeRemovedFromDevice": m98,
    "namesMix": m99,
    "navigation": MessageLookupByLibrary.simpleMessage("Navigation"),
    "network": MessageLookupByLibrary.simpleMessage("Netzwerk"),
    "never": MessageLookupByLibrary.simpleMessage("Nie"),
    "newDownloadsSavedTo": m100,
    "newPlaylist": MessageLookupByLibrary.simpleMessage("Neue Playlist"),
    "newSmartPlaylist": MessageLookupByLibrary.simpleMessage(
      "Neue intelligente Playlist",
    ),
    "newYearsEveGreeting": MessageLookupByLibrary.simpleMessage(
      "Hi, hier ist Alex, der Entwickler von JellyBox. Such dir einen guten Song für Mitternacht aus – und danke, dass du dieses Jahr mit mir verbracht hast.",
    ),
    "newestFirst": MessageLookupByLibrary.simpleMessage("Neueste zuerst"),
    "newestRelease": MessageLookupByLibrary.simpleMessage(
      "Neueste Veröffentlichung",
    ),
    "next": MessageLookupByLibrary.simpleMessage("Weiter"),
    "no": MessageLookupByLibrary.simpleMessage("Nein"),
    "noAlbums": MessageLookupByLibrary.simpleMessage("Keine Alben"),
    "noAlbumsFound": MessageLookupByLibrary.simpleMessage(
      "Keine Alben gefunden.",
    ),
    "noAlbumsFoundInFiles": MessageLookupByLibrary.simpleMessage(
      "In diesen Dateien wurden keine Alben gefunden.",
    ),
    "noAlbumsInThisGenre": MessageLookupByLibrary.simpleMessage(
      "Keine Alben in diesem Genre.",
    ),
    "noAlbumsInYourLibrary": MessageLookupByLibrary.simpleMessage(
      "Keine Alben in deiner Bibliothek.",
    ),
    "noCastOrDlnaDevicesFound": MessageLookupByLibrary.simpleMessage(
      "Keine Cast- oder DLNA-Geräte in diesem Netzwerk gefunden.",
    ),
    "noCompanionFound": MessageLookupByLibrary.simpleMessage(
      "Kein Companion in deinem Netzwerk gefunden.",
    ),
    "noDlnaDeviceAnswered": m101,
    "noDlnaDevicesFound": MessageLookupByLibrary.simpleMessage(
      "Keine DLNA-Geräte in diesem Netzwerk gefunden.",
    ),
    "noDownloadedNamedYet": m102,
    "noDownloads": MessageLookupByLibrary.simpleMessage("Keine Downloads"),
    "noDownloadsYet": MessageLookupByLibrary.simpleMessage(
      "Noch keine Downloads",
    ),
    "noFavouritesYet": MessageLookupByLibrary.simpleMessage(
      "Du hast noch keine Favoriten.",
    ),
    "noIcon": MessageLookupByLibrary.simpleMessage("Kein Symbol"),
    "noLibrariesFound": MessageLookupByLibrary.simpleMessage(
      "Keine Mediatheken gefunden :(",
    ),
    "noLimit": MessageLookupByLibrary.simpleMessage("Kein Limit"),
    "noLogYet": MessageLookupByLibrary.simpleMessage(
      "Es gibt noch kein Protokoll",
    ),
    "noLyricsForThisTrack": MessageLookupByLibrary.simpleMessage(
      "Keine Songtexte für diesen Song",
    ),
    "noMixAvailableFor": m103,
    "noMusicLibrariesFound": MessageLookupByLibrary.simpleMessage(
      "Keine Musikmediatheken auf diesem Server gefunden",
    ),
    "noNamedForQuery": m104,
    "noOtherDevicesOnJellyboxLink": MessageLookupByLibrary.simpleMessage(
      "Keine anderen Geräte sind bei JellyBox Link angemeldet.",
    ),
    "noPlaylistsYet": MessageLookupByLibrary.simpleMessage(
      "Noch keine Playlists.",
    ),
    "noPreview": MessageLookupByLibrary.simpleMessage("Keine Vorschau"),
    "noResults": MessageLookupByLibrary.simpleMessage("Keine Ergebnisse"),
    "noResultsFor": m105,
    "noServerAnsweredAtAddress": MessageLookupByLibrary.simpleMessage(
      "Unter dieser Adresse hat kein Jellyfin-, Emby- oder Subsonic-Server geantwortet.",
    ),
    "noSongs": MessageLookupByLibrary.simpleMessage("Keine Titel."),
    "noSongsDownloadedOnTheirOwn": MessageLookupByLibrary.simpleMessage(
      "Noch keine einzeln heruntergeladenen Titel.",
    ),
    "noSongsFoundFor": m106,
    "noSongsInThisAlbum": MessageLookupByLibrary.simpleMessage(
      "Keine Songs in diesem Album",
    ),
    "noSongsMatch": MessageLookupByLibrary.simpleMessage(
      "Keine passenden Songs.",
    ),
    "noSongsToShuffle": MessageLookupByLibrary.simpleMessage(
      "Keine Songs für die Zufallswiedergabe",
    ),
    "noSongsYet": MessageLookupByLibrary.simpleMessage("Noch keine Songs."),
    "none": MessageLookupByLibrary.simpleMessage("Keine"),
    "normal": MessageLookupByLibrary.simpleMessage("Normal"),
    "notACompanionAddress": MessageLookupByLibrary.simpleMessage(
      "Unter dieser Adresse antwortet kein JellyBox Companion.",
    ),
    "notAValidAddress": MessageLookupByLibrary.simpleMessage(
      "Das ist keine gültige Adresse.",
    ),
    "notAvailableOffline": MessageLookupByLibrary.simpleMessage(
      "Offline nicht verfügbar",
    ),
    "notFoundOnMusicBrainz": MessageLookupByLibrary.simpleMessage(
      "Nicht auf MusicBrainz gefunden, Tags aus den Dateien",
    ),
    "notInThisPlaylist": MessageLookupByLibrary.simpleMessage(
      "Nicht in dieser Playlist",
    ),
    "notInYourLibrary": MessageLookupByLibrary.simpleMessage(
      "Nicht in deiner Mediathek",
    ),
    "notLikedAnythingYet": MessageLookupByLibrary.simpleMessage(
      "Du hast noch nichts mit „Gefällt mir“ markiert.",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Jetzt nicht"),
    "notReachableAt": m107,
    "nothingAnswersAt": m108,
    "nothingDownloadedYet": MessageLookupByLibrary.simpleMessage(
      "Noch nichts heruntergeladen.",
    ),
    "nothingFound": MessageLookupByLibrary.simpleMessage("Nichts gefunden"),
    "nothingFoundDot": MessageLookupByLibrary.simpleMessage("Nichts gefunden."),
    "nothingHereYet": MessageLookupByLibrary.simpleMessage(
      "Hier ist noch nichts.",
    ),
    "nothingHereYetShort": MessageLookupByLibrary.simpleMessage(
      "Hier ist noch nichts",
    ),
    "nothingInQueue": MessageLookupByLibrary.simpleMessage(
      "Warteschlange ist leer",
    ),
    "nothingIsPlaying": MessageLookupByLibrary.simpleMessage("Es läuft nichts"),
    "nothingPinnedHome": MessageLookupByLibrary.simpleMessage(
      "Noch nichts angeheftet. Wähle „An Startseite anheften“ im Menü eines Albums, Künstlers, einer Playlist oder eines Songs.",
    ),
    "nothingPinnedSidebar": MessageLookupByLibrary.simpleMessage(
      "Noch nichts angeheftet. Wähle „An Seitenleiste anheften“ im Menü eines Albums, Künstlers, einer Playlist oder eines Songs.",
    ),
    "nothingPlayedLast30Days": MessageLookupByLibrary.simpleMessage(
      "In den letzten 30 Tagen wurde nichts gespielt.",
    ),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage("Es läuft nichts"),
    "nothingSentYet": MessageLookupByLibrary.simpleMessage(
      "Noch nichts gesendet.",
    ),
    "nothingToAddFrom": m109,
    "nothingToDownload": MessageLookupByLibrary.simpleMessage(
      "Nichts zum Herunterladen",
    ),
    "nothingToPlayFor": m110,
    "nothingToPlayIn": m111,
    "nothingToQueueIn": m112,
    "nothingToResumeIn": m113,
    "notifications": MessageLookupByLibrary.simpleMessage("Benachrichtigungen"),
    "nowPlaying": MessageLookupByLibrary.simpleMessage("Läuft gerade"),
    "nowPlayingHaloSetting": MessageLookupByLibrary.simpleMessage(
      "Leuchteffekt für gerade laufende Medien aktivieren",
    ),
    "off": MessageLookupByLibrary.simpleMessage("Aus"),
    "offline": MessageLookupByLibrary.simpleMessage("Offline"),
    "offlineAlbumNotDownloaded": MessageLookupByLibrary.simpleMessage(
      "Du bist offline und hast dieses Album nicht heruntergeladen.",
    ),
    "offlineFavouritesNotice": MessageLookupByLibrary.simpleMessage(
      "Du bist offline. Deine Favoriten sind wieder da, sobald der Server erreichbar ist.",
    ),
    "offlineGenreNotice": MessageLookupByLibrary.simpleMessage(
      "Du bist offline. Für dieses Genre ist eine Verbindung erforderlich.",
    ),
    "offlineLibraryNotice": MessageLookupByLibrary.simpleMessage(
      "Du bist offline. Deine Mediathek ist wieder da, sobald der Server erreichbar ist.",
    ),
    "offlineMode": MessageLookupByLibrary.simpleMessage("Offline-Modus"),
    "offlineModeToggleNote": MessageLookupByLibrary.simpleMessage(
      "Fügt auf der Startseite einen Button hinzu, der jegliches Streaming, alle Downloads und das Zwischenspeichern stoppt. Solange er aktiv ist, werden nur heruntergeladene Songs abgespielt.",
    ),
    "offlineModeToggleSetting": MessageLookupByLibrary.simpleMessage(
      "Schalter für Offlinemodus anzeigen",
    ),
    "offlineOnlyDownloads": MessageLookupByLibrary.simpleMessage(
      "Offline – nur Downloads sind verfügbar",
    ),
    "offlinePlaylistNotLoaded": MessageLookupByLibrary.simpleMessage(
      "Du bist offline, daher kann diese Playlist nicht geladen werden.",
    ),
    "offlinePlaylistsNotice": MessageLookupByLibrary.simpleMessage(
      "Du bist offline. Playlists brauchen eine Verbindung.",
    ),
    "offlineSearchNotice": MessageLookupByLibrary.simpleMessage(
      "Du bist offline. Für die Suche ist eine Verbindung erforderlich.",
    ),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "oldestFirst": MessageLookupByLibrary.simpleMessage("Älteste zuerst"),
    "onClose": MessageLookupByLibrary.simpleMessage("Beim Schließen"),
    "onOpeningDownloadFrozenNote": m114,
    "onRepeat": MessageLookupByLibrary.simpleMessage("In Dauerschleife"),
    "onRepeatThisWeek": MessageLookupByLibrary.simpleMessage(
      "Diese Woche in Dauerschleife",
    ),
    "onYourNetwork": MessageLookupByLibrary.simpleMessage("In deinem Netzwerk"),
    "oneLibraryMustStaySelected": MessageLookupByLibrary.simpleMessage(
      "Eine Mediathek muss ausgewählt bleiben.",
    ),
    "oneTabMustStayOn": MessageLookupByLibrary.simpleMessage(
      "Ein Tab muss aktiviert bleiben.",
    ),
    "online": MessageLookupByLibrary.simpleMessage("Online"),
    "onlyThisAlbumWillBeMonitored": MessageLookupByLibrary.simpleMessage(
      "Nur dieses Album wird überwacht",
    ),
    "open": MessageLookupByLibrary.simpleMessage("Öffnen"),
    "openCompanionPage": MessageLookupByLibrary.simpleMessage(
      "Companion-Seite öffnen",
    ),
    "openDownloads": MessageLookupByLibrary.simpleMessage("Downloads öffnen"),
    "openJellyboxToConnect": MessageLookupByLibrary.simpleMessage(
      "Öffne JellyBox, um dich mit deinem Server zu verbinden",
    ),
    "openLastFm": MessageLookupByLibrary.simpleMessage("last.fm öffnen"),
    "openLastFmAgain": MessageLookupByLibrary.simpleMessage(
      "last.fm erneut öffnen",
    ),
    "openLastFmFirst": MessageLookupByLibrary.simpleMessage(
      "Öffne zuerst Last.fm, um den Zugriff zu erlauben",
    ),
    "openOnIphoneToStart": MessageLookupByLibrary.simpleMessage(
      "Öffne JellyBox auf deinem iPhone, um loszulegen",
    ),
    "openSettings": MessageLookupByLibrary.simpleMessage(
      "Einstellungen öffnen",
    ),
    "orUseAccountOnThisTv": MessageLookupByLibrary.simpleMessage(
      "Oder nutze ein Konto, das schon auf diesem TV ist:",
    ),
    "original": MessageLookupByLibrary.simpleMessage("Original"),
    "originalOrder": MessageLookupByLibrary.simpleMessage(
      "Ursprüngliche Reihenfolge",
    ),
    "other": MessageLookupByLibrary.simpleMessage("Sonstige"),
    "pair": MessageLookupByLibrary.simpleMessage("Koppeln"),
    "pairCompanionFirst": MessageLookupByLibrary.simpleMessage(
      "Kopple zuerst den Companion unter Einstellungen > Integrationen.",
    ),
    "pairWithCompanion": MessageLookupByLibrary.simpleMessage(
      "Mit dem Companion koppeln",
    ),
    "pairedWith": m115,
    "pairedWithNamed": m116,
    "panelTranslucentSetting": MessageLookupByLibrary.simpleMessage(
      "Bereiche halbtransparent darstellen",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Passwort"),
    "pasteListenBrainzToken": MessageLookupByLibrary.simpleMessage(
      "Füge das Benutzertoken aus deinen ListenBrainz-Einstellungen ein.",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Pause"),
    "perAlbum": MessageLookupByLibrary.simpleMessage("Pro Album"),
    "perSong": MessageLookupByLibrary.simpleMessage("Pro Song"),
    "periodDays": MessageLookupByLibrary.simpleMessage("Tagen"),
    "periodMonths": MessageLookupByLibrary.simpleMessage("Monaten"),
    "periodWeeks": MessageLookupByLibrary.simpleMessage("Wochen"),
    "personalKey": MessageLookupByLibrary.simpleMessage(
      "Persönlicher Schlüssel",
    ),
    "pickYourColors": MessageLookupByLibrary.simpleMessage(
      "Wähle deine Farben",
    ),
    "pin": MessageLookupByLibrary.simpleMessage("Anheften"),
    "pinToHome": MessageLookupByLibrary.simpleMessage("An Startseite anheften"),
    "pinToSidebar": MessageLookupByLibrary.simpleMessage(
      "An Seitenleiste anheften",
    ),
    "pinToStart": MessageLookupByLibrary.simpleMessage("An Start anheften"),
    "pinned": MessageLookupByLibrary.simpleMessage("Angeheftet"),
    "pinnedOn": m117,
    "pins": MessageLookupByLibrary.simpleMessage("Angeheftete Inhalte"),
    "pinsLongevity": MessageLookupByLibrary.simpleMessage("Anheftdauer"),
    "pinsLongevityNote": MessageLookupByLibrary.simpleMessage(
      "Angeheftete Inhalte werden nach einer gewissen Zeit automatisch gelöst, damit die Startseite aktuell bleibt.",
    ),
    "play": MessageLookupByLibrary.simpleMessage("Abspielen"),
    "playAlbum": MessageLookupByLibrary.simpleMessage("Album abspielen"),
    "playAll": MessageLookupByLibrary.simpleMessage("Alle abspielen"),
    "playArtist": MessageLookupByLibrary.simpleMessage(
      "Songs des Künstlers abspielen",
    ),
    "playCount": MessageLookupByLibrary.simpleMessage("Wiedergaben"),
    "playDisc": MessageLookupByLibrary.simpleMessage("CD abspielen"),
    "playGenre": MessageLookupByLibrary.simpleMessage("Genre abspielen"),
    "playMix": MessageLookupByLibrary.simpleMessage("Mix abspielen"),
    "playNext": MessageLookupByLibrary.simpleMessage("Als Nächstes abspielen"),
    "playOn": MessageLookupByLibrary.simpleMessage("Wiedergabe auf"),
    "playOnADevice": MessageLookupByLibrary.simpleMessage(
      "Auf einem Gerät abspielen",
    ),
    "playPlaylist": MessageLookupByLibrary.simpleMessage("Playlist abspielen"),
    "playShuffle": MessageLookupByLibrary.simpleMessage("Zufällig abspielen"),
    "playback": MessageLookupByLibrary.simpleMessage("Wiedergabe"),
    "playedTimesLast30Days": m118,
    "playedTimesThisWeek": m119,
    "player": MessageLookupByLibrary.simpleMessage("Player"),
    "playerBar": MessageLookupByLibrary.simpleMessage("Player-Leiste"),
    "playerSettingsSummaryDesktop": MessageLookupByLibrary.simpleMessage(
      "Studio-Modus und Songtexte",
    ),
    "playerSettingsSummaryMobile": MessageLookupByLibrary.simpleMessage(
      "Querformat-Player und Songtexte",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Wiedergabe läuft"),
    "playingNext": MessageLookupByLibrary.simpleMessage("Als Nächstes"),
    "playingOn": m120,
    "playingOnADifferentServer": MessageLookupByLibrary.simpleMessage(
      "Wiedergabe von einem anderen Server",
    ),
    "playingOnChooseDevice": m121,
    "playlist": MessageLookupByLibrary.simpleMessage("Playlist"),
    "playlistCover": MessageLookupByLibrary.simpleMessage("Playlist-Cover"),
    "playlistName": MessageLookupByLibrary.simpleMessage("Name der Playlist"),
    "playlistNoSongsYet": MessageLookupByLibrary.simpleMessage(
      "Diese Playlist enthält noch keine Songs.",
    ),
    "playlistOrder": MessageLookupByLibrary.simpleMessage(
      "Playlist-Reihenfolge",
    ),
    "playlists": MessageLookupByLibrary.simpleMessage("Playlists"),
    "playlistsCount": m122,
    "playsInJellybox": MessageLookupByLibrary.simpleMessage(
      "Wiedergaben in JellyBox",
    ),
    "playsOnThisDevice": MessageLookupByLibrary.simpleMessage(
      "Wiedergaben auf diesem Gerät",
    ),
    "pluginOutOfDateNotice": MessageLookupByLibrary.simpleMessage(
      "Das JellyBox Relay-Plugin auf diesem Server ist veraltet. Ein Server-Admin kann es unter Dashboard → Plugins aktualisieren.",
    ),
    "popular": MessageLookupByLibrary.simpleMessage("Beliebt"),
    "possibleMusicBrainzMatch": MessageLookupByLibrary.simpleMessage(
      "Mögliche MusicBrainz-Übereinstimmung, prüfe sie auf der Companion-Seite",
    ),
    "preview": MessageLookupByLibrary.simpleMessage("Vorschau"),
    "previous": MessageLookupByLibrary.simpleMessage("Zurück"),
    "privacy": MessageLookupByLibrary.simpleMessage("Datenschutz"),
    "profiles": MessageLookupByLibrary.simpleMessage("Profile"),
    "progressBarInfrequent": MessageLookupByLibrary.simpleMessage(
      "Selten (2/s)",
    ),
    "progressBarLive": MessageLookupByLibrary.simpleMessage("Live"),
    "progressBarMedium": MessageLookupByLibrary.simpleMessage("Mittel (4/s)"),
    "progressBarUpdateFrequency": MessageLookupByLibrary.simpleMessage(
      "Aktualisierung des Fortschrittsbalkens",
    ),
    "progressBarUpdateFrequencyNote": MessageLookupByLibrary.simpleMessage(
      "Auf Computern mit schwächerer Hardware kann eine seltenere Aktualisierung den Ressourcenverbrauch während der Wiedergabe senken.",
    ),
    "projectApiKey": MessageLookupByLibrary.simpleMessage(
      "Projekt-API-Schlüssel",
    ),
    "qualityProfile": MessageLookupByLibrary.simpleMessage("Qualitätsprofil"),
    "queue": MessageLookupByLibrary.simpleMessage("Warteschlange"),
    "queueCache": MessageLookupByLibrary.simpleMessage("Warteschlangen-Cache"),
    "queueIsEmpty": MessageLookupByLibrary.simpleMessage(
      "Warteschlange ist leer",
    ),
    "quickConnectCodeHint": MessageLookupByLibrary.simpleMessage(
      "Du erhältst einen Code, den du in einer App bestätigst, in der du bereits bei diesem Server angemeldet bist.",
    ),
    "quickConnectExpired": MessageLookupByLibrary.simpleMessage(
      "Der Quick Connect-Code ist abgelaufen. Versuch es erneut.",
    ),
    "quickConnectInstructions": MessageLookupByLibrary.simpleMessage(
      "Öffne auf einem Gerät, auf dem du bereits angemeldet bist, Quick Connect in deinen Benutzereinstellungen und gib diesen Code ein.",
    ),
    "quickConnectUnavailable": MessageLookupByLibrary.simpleMessage(
      "Quick Connect ist auf diesem Server nicht verfügbar.",
    ),
    "quitJellybox": MessageLookupByLibrary.simpleMessage("JellyBox beenden"),
    "random": MessageLookupByLibrary.simpleMessage("Zufällig"),
    "randomOrder": MessageLookupByLibrary.simpleMessage(
      "Zufällige Reihenfolge",
    ),
    "rate": MessageLookupByLibrary.simpleMessage("Bewerten"),
    "rating": MessageLookupByLibrary.simpleMessage("Bewertung"),
    "ratingOfAlbum": MessageLookupByLibrary.simpleMessage("des Albums"),
    "ratingOfArtist": MessageLookupByLibrary.simpleMessage("des Künstlers"),
    "ratingOfSong": MessageLookupByLibrary.simpleMessage("des Songs"),
    "readLess": MessageLookupByLibrary.simpleMessage("Weniger anzeigen"),
    "readMore": MessageLookupByLibrary.simpleMessage("Mehr anzeigen"),
    "readMoreOnGitHub": MessageLookupByLibrary.simpleMessage("Mehr auf GitHub"),
    "readingLidarrSettings": MessageLookupByLibrary.simpleMessage(
      "Lidarr-Einstellungen werden gelesen…",
    ),
    "readingTheFiles": MessageLookupByLibrary.simpleMessage(
      "Dateien werden gelesen…",
    ),
    "rebuildMixesDebug": MessageLookupByLibrary.simpleMessage(
      "Mixe neu erstellen (Debug)",
    ),
    "recent": MessageLookupByLibrary.simpleMessage("Zuletzt"),
    "recentReleases": MessageLookupByLibrary.simpleMessage(
      "Neue Veröffentlichungen",
    ),
    "recentReleasesNote": MessageLookupByLibrary.simpleMessage(
      "Alben nach Erscheinungsjahr sortiert, damit neue Musik sichtbar bleibt, wenn ältere Alben zur Mediathek hinzukommen.",
    ),
    "recentReleasesTintedSetting": MessageLookupByLibrary.simpleMessage(
      "Karten nach Cover einfärben",
    ),
    "recentlyAdded": MessageLookupByLibrary.simpleMessage(
      "Kürzlich hinzugefügt",
    ),
    "recentlyPlayed": MessageLookupByLibrary.simpleMessage("Kürzlich gespielt"),
    "recentlyUpdated": MessageLookupByLibrary.simpleMessage(
      "Kürzlich aktualisiert",
    ),
    "refreshDaily": MessageLookupByLibrary.simpleMessage("Täglich"),
    "refreshManually": MessageLookupByLibrary.simpleMessage("Manuell"),
    "refreshNow": MessageLookupByLibrary.simpleMessage("Jetzt aktualisieren"),
    "refreshOnOpening": MessageLookupByLibrary.simpleMessage("Beim Öffnen"),
    "refreshWeekly": MessageLookupByLibrary.simpleMessage("Wöchentlich"),
    "refreshing": MessageLookupByLibrary.simpleMessage("Wird aktualisiert…"),
    "relayNoPassword": MessageLookupByLibrary.simpleMessage(
      "Für den Fernzugriff muss dein Jellyfin-Benutzerkonto ein Passwort haben.",
    ),
    "relayNotAssigned": MessageLookupByLibrary.simpleMessage(
      "Deinem Jellyfin-Benutzerkonto ist kein Fernzugriffsplatz zugewiesen. Bitte den Serverbesitzer, dir einen zuzuweisen.",
    ),
    "relayNotSetUp": MessageLookupByLibrary.simpleMessage(
      "Für diesen Server gibt es noch keine Fernzugriffsadresse.",
    ),
    "relayPlanFull": MessageLookupByLibrary.simpleMessage(
      "Im JellyBox Cloud-Tarif dieses Servers ist kein Nutzerplatz für dein Konto frei. Bitte den Serverbesitzer, einen Platz freizugeben.",
    ),
    "releaseDate": MessageLookupByLibrary.simpleMessage("Erscheinungsdatum"),
    "releaseNotes": MessageLookupByLibrary.simpleMessage("Versionshinweise"),
    "releaseTypeCompilation": MessageLookupByLibrary.simpleMessage(
      "Kompilation",
    ),
    "releaseTypeSingle": MessageLookupByLibrary.simpleMessage("Single"),
    "released": MessageLookupByLibrary.simpleMessage("Veröffentlicht"),
    "rememberLyricsMode": MessageLookupByLibrary.simpleMessage(
      "Songtext-Modus merken",
    ),
    "remote": MessageLookupByLibrary.simpleMessage("Extern"),
    "remoteAccessNotWorking": MessageLookupByLibrary.simpleMessage(
      "Der Fernzugriff funktioniert gerade nicht. Der Server ist vielleicht aus, oder der Fernzugriff wurde für dich deaktiviert. Der Besitzer des Servers sieht den Grund in Jellyfin unter Dashboard → Plugins → JellyBox Remote Access.",
    ),
    "remoteAddress": MessageLookupByLibrary.simpleMessage("Externe Adresse"),
    "remoteAddressDescription": MessageLookupByLibrary.simpleMessage(
      "Eine zweite Adresse für denselben Server, z. B. eine Tailscale-, WireGuard- oder Reverse-Proxy-URL. JellyBox nutzt die lokale Adresse, solange der Server darüber erreichbar ist, und wechselt andernfalls zur externen Adresse.",
    ),
    "remove": MessageLookupByLibrary.simpleMessage("Entfernen"),
    "removeDevice": MessageLookupByLibrary.simpleMessage("Gerät entfernen"),
    "removeDownload": MessageLookupByLibrary.simpleMessage(
      "Download entfernen",
    ),
    "removeDownloadNotUpdated": MessageLookupByLibrary.simpleMessage(
      "Download entfernen (wird nicht aktualisiert)",
    ),
    "removeDownloadsFirst": MessageLookupByLibrary.simpleMessage(
      "Entferne zuerst deine Downloads",
    ),
    "removeDownloadsFirstBody": m123,
    "removeFromFavourites": MessageLookupByLibrary.simpleMessage(
      "Aus Favoriten entfernen",
    ),
    "removeFromPlaylist": MessageLookupByLibrary.simpleMessage(
      "Aus Playlist entfernen",
    ),
    "removeFromQueue": MessageLookupByLibrary.simpleMessage(
      "Aus Warteschlange entfernen",
    ),
    "removeGroup": MessageLookupByLibrary.simpleMessage("Gruppe entfernen"),
    "removeKeys": MessageLookupByLibrary.simpleMessage("Schlüssel entfernen"),
    "removeMix": MessageLookupByLibrary.simpleMessage("Mix entfernen"),
    "removeNamed": m124,
    "removeProfileMessage": MessageLookupByLibrary.simpleMessage(
      "Du wirst auf diesem Gerät von den Servern dieses Profils abgemeldet, und die zugehörigen Downloads werden gelöscht.",
    ),
    "removeProfileQuestion": m125,
    "removeRemoteAddress": MessageLookupByLibrary.simpleMessage(
      "Externe Adresse entfernen",
    ),
    "removeRule": MessageLookupByLibrary.simpleMessage("Regel entfernen"),
    "removedFromDownloads": m126,
    "removedFromPlaylist": MessageLookupByLibrary.simpleMessage(
      "Aus der Playlist entfernt",
    ),
    "removedName": m127,
    "renameThisDevice": MessageLookupByLibrary.simpleMessage(
      "Gerät umbenennen",
    ),
    "repeat": MessageLookupByLibrary.simpleMessage("Wiederholen"),
    "repeatAll": MessageLookupByLibrary.simpleMessage("Alle wiederholen"),
    "repeatOne": MessageLookupByLibrary.simpleMessage("Song wiederholen"),
    "replace": MessageLookupByLibrary.simpleMessage("Ersetzen"),
    "reset": MessageLookupByLibrary.simpleMessage("Zurücksetzen"),
    "restartJellyboxToApply": MessageLookupByLibrary.simpleMessage(
      "Starte JellyBox neu, um die Änderung zu übernehmen",
    ),
    "resume": MessageLookupByLibrary.simpleMessage("Fortsetzen"),
    "resumeAtSong": m128,
    "resync": MessageLookupByLibrary.simpleMessage("Neu synchronisieren"),
    "retry": MessageLookupByLibrary.simpleMessage("Erneut versuchen"),
    "reverseOrder": MessageLookupByLibrary.simpleMessage(
      "Reihenfolge umkehren",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Rechts"),
    "rightSide": MessageLookupByLibrary.simpleMessage("Rechte Seite"),
    "rockskyApiKeyIntro": MessageLookupByLibrary.simpleMessage(
      "Erstelle auf rocksky.app unter API Applications einen API-Schlüssel und füge ihn hier ein.",
    ),
    "rootFolder": MessageLookupByLibrary.simpleMessage("Stammordner"),
    "rows": MessageLookupByLibrary.simpleMessage("Zeilen"),
    "ruleBeforeTheLast": MessageLookupByLibrary.simpleMessage(
      "vor den letzten",
    ),
    "ruleBetween": MessageLookupByLibrary.simpleMessage("zwischen"),
    "ruleContains": MessageLookupByLibrary.simpleMessage("enthält"),
    "ruleDoesNotContain": MessageLookupByLibrary.simpleMessage("enthält nicht"),
    "ruleEver": MessageLookupByLibrary.simpleMessage("jemals"),
    "ruleInTheLast": MessageLookupByLibrary.simpleMessage("in den letzten"),
    "ruleIs": MessageLookupByLibrary.simpleMessage("ist"),
    "ruleIsEmpty": MessageLookupByLibrary.simpleMessage("ist leer"),
    "ruleIsIn": MessageLookupByLibrary.simpleMessage("ist in"),
    "ruleIsLiked": MessageLookupByLibrary.simpleMessage("ist markiert"),
    "ruleIsNot": MessageLookupByLibrary.simpleMessage("ist nicht"),
    "ruleIsNotIn": MessageLookupByLibrary.simpleMessage("ist nicht in"),
    "ruleIsNotLiked": MessageLookupByLibrary.simpleMessage(
      "ist nicht markiert",
    ),
    "ruleIsSet": MessageLookupByLibrary.simpleMessage("hat einen Wert"),
    "ruleLessThan": MessageLookupByLibrary.simpleMessage("weniger als"),
    "ruleLongerThan": MessageLookupByLibrary.simpleMessage("länger als"),
    "ruleMoreThan": MessageLookupByLibrary.simpleMessage("mehr als"),
    "ruleNever": MessageLookupByLibrary.simpleMessage("nie"),
    "ruleNo": MessageLookupByLibrary.simpleMessage("nein"),
    "ruleNotInTheLast": MessageLookupByLibrary.simpleMessage(
      "nicht in den letzten",
    ),
    "ruleShorterThan": MessageLookupByLibrary.simpleMessage("kürzer als"),
    "ruleYes": MessageLookupByLibrary.simpleMessage("ja"),
    "rules": MessageLookupByLibrary.simpleMessage("Regeln"),
    "save": MessageLookupByLibrary.simpleMessage("Speichern"),
    "saveAsPlaylist": MessageLookupByLibrary.simpleMessage(
      "Als Playlist speichern",
    ),
    "saveAsPlaylistNote": MessageLookupByLibrary.simpleMessage(
      "Speichert die aktuellen Songs als normale Playlist auf deinem Server. Sie ändert sich nicht, wenn diese intelligente Playlist aktualisiert wird.",
    ),
    "saveLyricsState": MessageLookupByLibrary.simpleMessage(
      "Songtext-Anzeige merken",
    ),
    "savedNameToServer": m129,
    "saving": MessageLookupByLibrary.simpleMessage("Speichern…"),
    "scanAgain": MessageLookupByLibrary.simpleMessage("Erneut suchen"),
    "sdCard": MessageLookupByLibrary.simpleMessage("SD-Karte"),
    "sdCardMissing": MessageLookupByLibrary.simpleMessage("SD-Karte (fehlt)"),
    "search": MessageLookupByLibrary.simpleMessage("Suchen"),
    "searchAgain": MessageLookupByLibrary.simpleMessage("Erneut suchen"),
    "searchFailed": MessageLookupByLibrary.simpleMessage(
      "Suche fehlgeschlagen",
    ),
    "searchFailedTryAgain": MessageLookupByLibrary.simpleMessage(
      "Suche fehlgeschlagen. Versuch es erneut.",
    ),
    "searchHintArtistsAlbumsSongs": MessageLookupByLibrary.simpleMessage(
      "Künstler, Alben, Titel",
    ),
    "searching": MessageLookupByLibrary.simpleMessage("Suche läuft…"),
    "seasonalEffectsSetting": MessageLookupByLibrary.simpleMessage(
      "Festliche Details (Schnee, Weihnachtsmütze, Schneemann, Grüße)",
    ),
    "seeAll": MessageLookupByLibrary.simpleMessage("Alle anzeigen"),
    "seeAllCount": m130,
    "seeLess": MessageLookupByLibrary.simpleMessage("Weniger anzeigen"),
    "seeMore": MessageLookupByLibrary.simpleMessage("Mehr anzeigen"),
    "selectAPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist auswählen",
    ),
    "selectLibrary": MessageLookupByLibrary.simpleMessage(
      "Mediathek auswählen",
    ),
    "selfSignedCertificate": m131,
    "sendAppLog": MessageLookupByLibrary.simpleMessage("App-Protokoll senden"),
    "sendFiles": MessageLookupByLibrary.simpleMessage("Dateien senden…"),
    "sendMusic": MessageLookupByLibrary.simpleMessage("Musik senden…"),
    "separatePage": MessageLookupByLibrary.simpleMessage("Eigene Seite"),
    "server": MessageLookupByLibrary.simpleMessage("Server"),
    "serverAddress": MessageLookupByLibrary.simpleMessage("Serveradresse"),
    "serverAlreadyAdded": MessageLookupByLibrary.simpleMessage(
      "Dieser Server wurde bereits hinzugefügt.",
    ),
    "serverNamed": m132,
    "serverNotAccessible": MessageLookupByLibrary.simpleMessage(
      "Server nicht erreichbar. Prüfe die Server-URL und deine Verbindung.",
    ),
    "serverSpeaksMultipleApis": MessageLookupByLibrary.simpleMessage(
      "Dieser Server unterstützt mehr als eine API",
    ),
    "serverUrl": MessageLookupByLibrary.simpleMessage("Server-URL"),
    "serverUrlAndApiKeyRequired": MessageLookupByLibrary.simpleMessage(
      "Server-URL und API-Schlüssel sind erforderlich",
    ),
    "serverUrlAndLoginRequired": MessageLookupByLibrary.simpleMessage(
      "Server-URL und Benutzername sind erforderlich",
    ),
    "serverUrlInvalid": MessageLookupByLibrary.simpleMessage(
      "Server-URL ist ungültig. Versuch etwas wie 192.168.1.10:8096 oder jellyfin.example.com",
    ),
    "serverUrlRequired": MessageLookupByLibrary.simpleMessage(
      "Server-URL ist erforderlich",
    ),
    "servers": MessageLookupByLibrary.simpleMessage("Server"),
    "serversSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "Konten und Adressen",
    ),
    "serviceRejectedSavedToken": m133,
    "serviceRejectedToken": m134,
    "setUp": MessageLookupByLibrary.simpleMessage("Einrichten"),
    "setUpRelayPlugin": MessageLookupByLibrary.simpleMessage(
      "JellyBox Relay-Plugin einrichten",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Einstellungen"),
    "shaderAdvection": MessageLookupByLibrary.simpleMessage("Advektion"),
    "shaderClockFps": MessageLookupByLibrary.simpleMessage("Animations-FPS"),
    "shaderCoverColors": MessageLookupByLibrary.simpleMessage(
      "Coverfarben im Wasser",
    ),
    "shaderDissipation": MessageLookupByLibrary.simpleMessage("Dissipation"),
    "shaderFlowMapSize": MessageLookupByLibrary.simpleMessage("Flow-Map-Größe"),
    "shaderReactToMouse": MessageLookupByLibrary.simpleMessage(
      "Auf Mausbewegung reagieren",
    ),
    "shaderStrength": MessageLookupByLibrary.simpleMessage("Stärke"),
    "shaderStrokeWidth": MessageLookupByLibrary.simpleMessage("Spurbreite"),
    "shaderVelocityGain": MessageLookupByLibrary.simpleMessage(
      "Geschwindigkeitsfaktor",
    ),
    "shaderVelocitySmoothing": MessageLookupByLibrary.simpleMessage(
      "Geschwindigkeitsglättung",
    ),
    "shaderWaterColors": MessageLookupByLibrary.simpleMessage("Wasserfarben"),
    "shadow": MessageLookupByLibrary.simpleMessage("Schatten"),
    "share": MessageLookupByLibrary.simpleMessage("Teilen"),
    "shareDeviceListWithDeveloper": MessageLookupByLibrary.simpleMessage(
      "Diese Geräteliste mit dem Entwickler teilen",
    ),
    "shareDevicesDialogBody": m135,
    "shareList": MessageLookupByLibrary.simpleMessage("Liste teilen"),
    "shareWhatJellyboxFound": MessageLookupByLibrary.simpleMessage(
      "Teilen, was JellyBox gefunden hat?",
    ),
    "sharedSecret": MessageLookupByLibrary.simpleMessage("Shared Secret"),
    "show": MessageLookupByLibrary.simpleMessage("Anzeigen"),
    "showAlbumsAs": MessageLookupByLibrary.simpleMessage(
      "Alben darstellen als",
    ),
    "showAllSongs": m136,
    "showAppLog": MessageLookupByLibrary.simpleMessage(
      "App-Protokoll anzeigen",
    ),
    "showHiddenLiveCovers": m137,
    "showInLandscapeMode": MessageLookupByLibrary.simpleMessage(
      "Im Querformat anzeigen",
    ),
    "showJellybox": MessageLookupByLibrary.simpleMessage("JellyBox anzeigen"),
    "showJellyboxTitle": MessageLookupByLibrary.simpleMessage(
      "JellyBox-Titel anzeigen",
    ),
    "showLess": MessageLookupByLibrary.simpleMessage("Weniger anzeigen"),
    "showLiveCover": MessageLookupByLibrary.simpleMessage(
      "Live-Cover anzeigen",
    ),
    "showLyrics": MessageLookupByLibrary.simpleMessage("Songtexte anzeigen"),
    "showMiniPlayer": MessageLookupByLibrary.simpleMessage(
      "Mini-Player anzeigen",
    ),
    "showMoodsUnderPlaylists": MessageLookupByLibrary.simpleMessage(
      "Stimmungen im Bereich Playlists zeigen",
    ),
    "showOnAlbumPage": MessageLookupByLibrary.simpleMessage(
      "Auf Albumseite anzeigen",
    ),
    "showOnPlayingNow": MessageLookupByLibrary.simpleMessage(
      "Bei „Läuft gerade“ anzeigen",
    ),
    "showQualityBadges": MessageLookupByLibrary.simpleMessage(
      "Qualitätsabzeichen anzeigen",
    ),
    "showQualityBadgesNote": MessageLookupByLibrary.simpleMessage(
      "Zeigt Qualitätsabzeichen in Songzeilen an. Ist eine lokale Datei vorhanden, wird deren Qualität angezeigt, sonst die der Datei auf dem Server.",
    ),
    "showRecentlyPlayedRow": MessageLookupByLibrary.simpleMessage(
      "Zeile „Kürzlich gespielt“ anzeigen",
    ),
    "showTheCode": MessageLookupByLibrary.simpleMessage("Code anzeigen"),
    "shown": MessageLookupByLibrary.simpleMessage("Sichtbar"),
    "shuffle": MessageLookupByLibrary.simpleMessage("Zufallswiedergabe"),
    "shuffleOn": MessageLookupByLibrary.simpleMessage(
      "Zufallswiedergabe aktiv",
    ),
    "shufflePlay": MessageLookupByLibrary.simpleMessage("Zufällig abspielen"),
    "sidebarAndPlayer": MessageLookupByLibrary.simpleMessage(
      "Seitenleiste und Player",
    ),
    "signIn": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "signInAgain": MessageLookupByLibrary.simpleMessage("Erneut anmelden"),
    "signInOnYourPhone": MessageLookupByLibrary.simpleMessage(
      "Melde dich auf deinem Handy an",
    ),
    "signInToStartListening": MessageLookupByLibrary.simpleMessage(
      "Melde dich an, um Musik zu hören",
    ),
    "signInToYourMusicServer": MessageLookupByLibrary.simpleMessage(
      "Bei deinem Musikserver anmelden",
    ),
    "signOut": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "signedOutOfThisServer": MessageLookupByLibrary.simpleMessage(
      "Du wirst von diesem Server abgemeldet.",
    ),
    "similarArtists": MessageLookupByLibrary.simpleMessage("Ähnliche Künstler"),
    "singles": MessageLookupByLibrary.simpleMessage("Singles"),
    "skin": MessageLookupByLibrary.simpleMessage("Skin"),
    "skip": MessageLookupByLibrary.simpleMessage("Überspringen"),
    "skipped": MessageLookupByLibrary.simpleMessage("Übersprungen"),
    "sleepTimer": MessageLookupByLibrary.simpleMessage("Sleep-Timer"),
    "sleepTimerAt": MessageLookupByLibrary.simpleMessage("um"),
    "sleepTimerOn": MessageLookupByLibrary.simpleMessage("Sleep-Timer an"),
    "sleepTimerStopIn": MessageLookupByLibrary.simpleMessage(
      "Wiedergabe beenden nach",
    ),
    "sleepTimerTracks": MessageLookupByLibrary.simpleMessage("Songs"),
    "slow": MessageLookupByLibrary.simpleMessage("Langsam"),
    "smallerLyrics": MessageLookupByLibrary.simpleMessage("Kleinerer Liedtext"),
    "smartAddGroup": MessageLookupByLibrary.simpleMessage("Gruppe"),
    "smartAddRule": MessageLookupByLibrary.simpleMessage("Regel"),
    "smartAddRuleToPreview": MessageLookupByLibrary.simpleMessage(
      "Füge eine Regel hinzu, um passende Songs zu sehen.",
    ),
    "smartAtLeastMatch": m138,
    "smartAtLeastMatchKept": m139,
    "smartAtMost": MessageLookupByLibrary.simpleMessage("Höchstens"),
    "smartBetweenAnd": MessageLookupByLibrary.simpleMessage("und"),
    "smartFinishRulesToPreview": MessageLookupByLibrary.simpleMessage(
      "Vervollständige die markierten Regeln, um eine Vorschau zu sehen.",
    ),
    "smartLimit": MessageLookupByLibrary.simpleMessage("Begrenzung"),
    "smartMatch": m140,
    "smartMatchAll": MessageLookupByLibrary.simpleMessage("alle"),
    "smartMatchAny": MessageLookupByLibrary.simpleMessage("mindestens eine"),
    "smartMatchKept": m141,
    "smartMatchPrefix": MessageLookupByLibrary.simpleMessage("Erfüllt"),
    "smartMinutesUnit": MessageLookupByLibrary.simpleMessage("Min."),
    "smartOfGroup": MessageLookupByLibrary.simpleMessage("von"),
    "smartOfTheseRules": MessageLookupByLibrary.simpleMessage("dieser Regeln"),
    "smartOrder": MessageLookupByLibrary.simpleMessage("Reihenfolge"),
    "smartPlaylist": MessageLookupByLibrary.simpleMessage(
      "Intelligente Playlist",
    ),
    "smartPlaylistCycle": MessageLookupByLibrary.simpleMessage(
      "Eine Playlist in diesen Regeln verweist bereits auf diese intelligente Playlist.",
    ),
    "smartPlaylistUpdates": m142,
    "smartPlaylists": MessageLookupByLibrary.simpleMessage(
      "Intelligente Playlists",
    ),
    "smartPresetForgottenFavourites": MessageLookupByLibrary.simpleMessage(
      "Vergessene Favoriten",
    ),
    "smartPresetMostPlayedThisMonth": MessageLookupByLibrary.simpleMessage(
      "Diesen Monat am häufigsten gespielt",
    ),
    "smartPresetNeverPlayed": MessageLookupByLibrary.simpleMessage(
      "Nie gespielt",
    ),
    "smartPresetTopRated": MessageLookupByLibrary.simpleMessage(
      "Am besten bewertet",
    ),
    "smartPreviewFailed": MessageLookupByLibrary.simpleMessage(
      "Mediathek konnte nicht geprüft werden. Versuch es später erneut.",
    ),
    "smartPreviewTruncatedNote": MessageLookupByLibrary.simpleMessage(
      "Diese Regeln umfassen einen großen Teil der Mediathek, daher wurde nur ein Teil geprüft. Füge eine Genre-, Künstler- oder Datumsregel hinzu, um sie einzugrenzen.",
    ),
    "smartRefreshSection": MessageLookupByLibrary.simpleMessage(
      "Aktualisierung",
    ),
    "smartRulesIncomplete": MessageLookupByLibrary.simpleMessage(
      "Einige Regeln sind unvollständig.",
    ),
    "smartRulesTruncatedNote": MessageLookupByLibrary.simpleMessage(
      "Diese Regeln umfassen einen großen Teil der Mediathek, daher wurde nur ein Teil geprüft. Grenze sie unter „Regeln bearbeiten“ ein.",
    ),
    "smartSongsPerArtist": MessageLookupByLibrary.simpleMessage(
      "Songs pro Künstler",
    ),
    "smartStartFrom": MessageLookupByLibrary.simpleMessage("Vorlage auswählen"),
    "smartTimesInTheLast": MessageLookupByLibrary.simpleMessage(
      "Mal in den letzten",
    ),
    "someoneElse": MessageLookupByLibrary.simpleMessage("Jemand anderes"),
    "somethingAnswersNotCompanion": MessageLookupByLibrary.simpleMessage(
      "Unter dieser Adresse antwortet ein Dienst, aber kein JellyBox Companion.",
    ),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Hoppla! Da ist etwas schiefgelaufen...",
    ),
    "song": MessageLookupByLibrary.simpleMessage("Song"),
    "songWithArtist": m143,
    "songs": MessageLookupByLibrary.simpleMessage("Songs"),
    "songsCount": m144,
    "sort": MessageLookupByLibrary.simpleMessage("Sortieren"),
    "sortAToZ": MessageLookupByLibrary.simpleMessage("A bis Z"),
    "sortBy": MessageLookupByLibrary.simpleMessage("Sortieren nach"),
    "sortFirstToLast": MessageLookupByLibrary.simpleMessage("Erste zuerst"),
    "sortLastToFirst": MessageLookupByLibrary.simpleMessage("Letzte zuerst"),
    "sortZToA": MessageLookupByLibrary.simpleMessage("Z bis A"),
    "sortedByField": m145,
    "soundsLike": MessageLookupByLibrary.simpleMessage("Klingt wie"),
    "starsCount": m146,
    "startAlbumMix": MessageLookupByLibrary.simpleMessage("Album-Mix starten"),
    "startArtistMix": MessageLookupByLibrary.simpleMessage(
      "Künstler-Mix starten",
    ),
    "startGenreMix": MessageLookupByLibrary.simpleMessage("Genre-Mix starten"),
    "startGenreRadio": MessageLookupByLibrary.simpleMessage(
      "Genre-Radio starten",
    ),
    "startSongMix": MessageLookupByLibrary.simpleMessage("Song-Mix starten"),
    "starting": MessageLookupByLibrary.simpleMessage("Wird gestartet…"),
    "stopDownload": MessageLookupByLibrary.simpleMessage("Download stoppen"),
    "stopPlaying": MessageLookupByLibrary.simpleMessage("Wiedergabe stoppen"),
    "stopPreview": MessageLookupByLibrary.simpleMessage("Vorschau stoppen"),
    "stopTimer": MessageLookupByLibrary.simpleMessage("Timer beenden"),
    "storage": MessageLookupByLibrary.simpleMessage("Speicher"),
    "storageFreeOfTotal": m147,
    "streamingQuality": MessageLookupByLibrary.simpleMessage(
      "Streaming-Qualität",
    ),
    "streamingQualityLimitNote": MessageLookupByLibrary.simpleMessage(
      "Songs über dem Limit werden von deinem Server umgewandelt. Änderungen gelten ab dem nächsten Song.",
    ),
    "streamingQualityOnCellular": MessageLookupByLibrary.simpleMessage(
      "Streaming-Qualität (Mobilfunk)",
    ),
    "streamingQualityOnWifi": MessageLookupByLibrary.simpleMessage(
      "Streaming-Qualität (WLAN)",
    ),
    "studioMode": MessageLookupByLibrary.simpleMessage("Studio-Modus"),
    "studioModeFullscreenSetting": MessageLookupByLibrary.simpleMessage(
      "Player im Studio-Modus im Vollbild anzeigen",
    ),
    "studioModeKeepScreenOnNote": MessageLookupByLibrary.simpleMessage(
      "Gilt, solange der Studio-Modus geöffnet ist.",
    ),
    "studioModeTooltip": MessageLookupByLibrary.simpleMessage("Studio-Modus"),
    "successfullyAddedToPlaylist": MessageLookupByLibrary.simpleMessage(
      "Zur Playlist hinzugefügt",
    ),
    "successfullyDeletedAlbum": MessageLookupByLibrary.simpleMessage(
      "Album gelöscht",
    ),
    "successfullyDeletedPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist gelöscht",
    ),
    "support": MessageLookupByLibrary.simpleMessage("Support"),
    "supportEmailSubject": MessageLookupByLibrary.simpleMessage(
      "JellyBox-Support",
    ),
    "supportIntro": MessageLookupByLibrary.simpleMessage(
      "Fragen, Probleme oder Ideen? Melde dich gern. Beschreibe dein Anliegen bitte möglichst genau – das hilft mir, das Problem zu finden und dir bei der Lösung zu helfen.",
    ),
    "supportSettingsSummary": MessageLookupByLibrary.simpleMessage(
      "E-Mail, App-Protokoll, Discord, GitHub",
    ),
    "swipeOrTapAllForOtherResults": MessageLookupByLibrary.simpleMessage(
      "Wische oder tippe auf „alle“, um die anderen Ergebnisse zu sehen.",
    ),
    "switchOn": MessageLookupByLibrary.simpleMessage("An"),
    "switchProfile": MessageLookupByLibrary.simpleMessage("Profil wechseln"),
    "switchServer": MessageLookupByLibrary.simpleMessage("Server wechseln"),
    "switchUser": MessageLookupByLibrary.simpleMessage("Benutzer wechseln"),
    "sync": MessageLookupByLibrary.simpleMessage("Synchronisierung"),
    "syncEverythingAgain": MessageLookupByLibrary.simpleMessage(
      "Alles neu synchronisieren",
    ),
    "syncNow": MessageLookupByLibrary.simpleMessage("Jetzt synchronisieren"),
    "synced": MessageLookupByLibrary.simpleMessage("Synchronisiert"),
    "syncingEverythingAgain": MessageLookupByLibrary.simpleMessage(
      "Alles wird neu synchronisiert. Das kann einen Moment dauern.",
    ),
    "system": MessageLookupByLibrary.simpleMessage("System"),
    "tapCodeToCopy": MessageLookupByLibrary.simpleMessage(
      "Tippe auf den Code, um ihn zu kopieren",
    ),
    "tapToConnect": MessageLookupByLibrary.simpleMessage(
      "Zum Verbinden tippen",
    ),
    "telemetryNote": MessageLookupByLibrary.simpleMessage(
      "JellyBox zählt App-Starts und sendet Absturzberichte, um Fehler zu beheben. Über deine Mediathek oder dein Hörverhalten wird nichts erfasst.",
    ),
    "telemetryOptOutSetting": MessageLookupByLibrary.simpleMessage(
      "Analysen und Absturzberichte deaktivieren",
    ),
    "theAudioDbAlbum": MessageLookupByLibrary.simpleMessage(
      "Album auf TheAudioDB",
    ),
    "theAudioDbArtist": MessageLookupByLibrary.simpleMessage(
      "Künstler auf TheAudioDB",
    ),
    "thirtySecondPreview": MessageLookupByLibrary.simpleMessage(
      "30-Sekunden-Vorschau",
    ),
    "thisActionNeedsAConnection": MessageLookupByLibrary.simpleMessage(
      "Dafür ist eine Verbindung nötig",
    ),
    "thisArtist": MessageLookupByLibrary.simpleMessage("diesem Künstler"),
    "thisDevice": MessageLookupByLibrary.simpleMessage("Dieses Gerät"),
    "thisTv": MessageLookupByLibrary.simpleMessage("Dieser Fernseher"),
    "time": MessageLookupByLibrary.simpleMessage("Uhrzeit"),
    "title": MessageLookupByLibrary.simpleMessage("Titel"),
    "topResult": MessageLookupByLibrary.simpleMessage("Top-Ergebnis"),
    "topTracks": MessageLookupByLibrary.simpleMessage("Top-Titel"),
    "trackArtists": MessageLookupByLibrary.simpleMessage("Song-Künstler"),
    "trackInfo": MessageLookupByLibrary.simpleMessage("Titelinfo"),
    "tracksCount": m148,
    "trust": MessageLookupByLibrary.simpleMessage("Vertrauen"),
    "trustFromNowOn": m149,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Erneut versuchen"),
    "tryFewerLetters": MessageLookupByLibrary.simpleMessage(
      "Versuche weniger Buchstaben oder prüfe die Schreibweise.",
    ),
    "tunnel": MessageLookupByLibrary.simpleMessage("Tunnel"),
    "tunnelReady": MessageLookupByLibrary.simpleMessage(
      "Fernzugriff ist eingerichtet und der Tunnel ist bereit.",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Ausschalten"),
    "tv": MessageLookupByLibrary.simpleMessage("TV"),
    "tvDeviceNameNote": m150,
    "tvFavouritesEmpty": MessageLookupByLibrary.simpleMessage(
      "Markiere Alben und Playlists als Favoriten, damit sie hier erscheinen",
    ),
    "tvHoldToRemoveProfile": MessageLookupByLibrary.simpleMessage(
      "Halte bei einem Profil die OK-Taste gedrückt, um es von diesem Fernseher zu entfernen.",
    ),
    "tvLinkInstructions": MessageLookupByLibrary.simpleMessage(
      "Öffne auf deinem Handy oder Computer Einstellungen → Verbindung, klicke auf „Fernseher verknüpfen“ und gib diesen Code ein.",
    ),
    "tvLoginAccountHint": MessageLookupByLibrary.simpleMessage(
      "Gib deine Kontodaten mit der Fernbedienung ein.",
    ),
    "tvLoginServerHint": MessageLookupByLibrary.simpleMessage(
      "Gib deine Serveradresse mit der Fernbedienung ein oder wähle einen Server aus deinem Netzwerk.",
    ),
    "tvMode": MessageLookupByLibrary.simpleMessage("TV-Modus"),
    "tvModeNote": MessageLookupByLibrary.simpleMessage(
      "„Auto“ aktiviert ihn in Plasma Bigscreen. Starte JellyBox neu, um die Änderung zu übernehmen.",
    ),
    "tvNowConnected": m151,
    "tvQuickConnectHint": MessageLookupByLibrary.simpleMessage(
      "Mit Quick Connect kannst du diesen Fernseher von einem Handy oder Computer aus freigeben, auf dem du bereits angemeldet bist – so musst du kein Passwort mit der Fernbedienung eintippen.",
    ),
    "typeCodeOnYourPhone": MessageLookupByLibrary.simpleMessage(
      "Code auf deinem Handy eingeben",
    ),
    "typeToSearchLibrary": MessageLookupByLibrary.simpleMessage(
      "Tippe, um deine Bibliothek zu durchsuchen.",
    ),
    "unavailableTrack": MessageLookupByLibrary.simpleMessage(
      "Nicht verfügbarer Titel",
    ),
    "unknownAlbum": MessageLookupByLibrary.simpleMessage("Unbekanntes Album"),
    "unlike": MessageLookupByLibrary.simpleMessage("Gefällt mir nicht mehr"),
    "unmute": MessageLookupByLibrary.simpleMessage("Ton an"),
    "unpair": MessageLookupByLibrary.simpleMessage("Kopplung aufheben"),
    "unpin": MessageLookupByLibrary.simpleMessage("Lösen"),
    "unpinFromHome": MessageLookupByLibrary.simpleMessage(
      "Von Startseite lösen",
    ),
    "unpinFromSidebar": MessageLookupByLibrary.simpleMessage(
      "Von Seitenleiste lösen",
    ),
    "untrustedCertificate": MessageLookupByLibrary.simpleMessage(
      "Nicht vertrauenswürdiges Zertifikat",
    ),
    "unverifiableCertificate": m152,
    "upNext": MessageLookupByLibrary.simpleMessage("Als Nächstes"),
    "upTo": MessageLookupByLibrary.simpleMessage("Bis zu"),
    "updateAvailable": m153,
    "updatedJustNow": MessageLookupByLibrary.simpleMessage("gerade eben"),
    "updatedWhen": m154,
    "updatedYesterday": MessageLookupByLibrary.simpleMessage("gestern"),
    "uploadFailed": MessageLookupByLibrary.simpleMessage(
      "Hochladen fehlgeschlagen.",
    ),
    "uploadingProgress": m155,
    "useOriginalCover": MessageLookupByLibrary.simpleMessage(
      "Original verwenden",
    ),
    "useOwnFanartKeys": MessageLookupByLibrary.simpleMessage(
      "Eigene fanart.tv-Schlüssel verwenden",
    ),
    "useVideoCoversSetting": MessageLookupByLibrary.simpleMessage(
      "Video-Cover verwenden, wenn verfügbar",
    ),
    "userOnServer": m156,
    "userToken": MessageLookupByLibrary.simpleMessage("Benutzertoken"),
    "usingLinkWithPersonalKey": MessageLookupByLibrary.simpleMessage(
      "JellyBox Link mit deinem persönlichen Schlüssel",
    ),
    "usingOwnProjectKey": MessageLookupByLibrary.simpleMessage(
      "Eigener Projektschlüssel",
    ),
    "versionBuildLabel": m157,
    "versionLabel": m158,
    "viewOn": MessageLookupByLibrary.simpleMessage("Ansehen auf"),
    "viewOnMusicBrainz": MessageLookupByLibrary.simpleMessage(
      "Auf MusicBrainz ansehen",
    ),
    "viewOnSource": m159,
    "volume": MessageLookupByLibrary.simpleMessage("Lautstärke"),
    "volumeNormalization": MessageLookupByLibrary.simpleMessage(
      "Lautstärkeausgleich",
    ),
    "volumeNormalizationNote": MessageLookupByLibrary.simpleMessage(
      "Senkt die Lautstärke lauter Songs, damit alle Songs ungefähr gleich laut wiedergegeben werden. Verwendet die von deinem Server ermittelte Lautheit (Jellyfin ab 10.9 oder ReplayGain-Tags bei Navidrome). „Pro Album“ erhält die Lautstärkeunterschiede innerhalb eines Albums. Gilt nur für dieses Gerät, nicht bei der Übertragung auf andere Geräte.",
    ),
    "waitForDownloadsToFinish": MessageLookupByLibrary.simpleMessage(
      "Warte zuerst, bis die aktuellen Downloads abgeschlossen sind",
    ),
    "waiting": MessageLookupByLibrary.simpleMessage("Warten…"),
    "waitingForApproval": MessageLookupByLibrary.simpleMessage(
      "Warten auf Freigabe",
    ),
    "wakingUp": MessageLookupByLibrary.simpleMessage("Wird aufgeweckt…"),
    "whatLinkSees": MessageLookupByLibrary.simpleMessage("Was Link sieht"),
    "whatsNew": MessageLookupByLibrary.simpleMessage("Neuigkeiten"),
    "whileCharging": MessageLookupByLibrary.simpleMessage("Beim Laden"),
    "whoIsIt": MessageLookupByLibrary.simpleMessage("Wer bist du?"),
    "whosListening": MessageLookupByLibrary.simpleMessage("Wer hört gerade?"),
    "wifi": MessageLookupByLibrary.simpleMessage("WLAN"),
    "window": MessageLookupByLibrary.simpleMessage("Fenster"),
    "working": MessageLookupByLibrary.simpleMessage("Wird ausgeführt…"),
    "year": MessageLookupByLibrary.simpleMessage("Jahr"),
    "yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "youAreOffline": MessageLookupByLibrary.simpleMessage("Du bist offline."),
    "youMayAlsoLike": MessageLookupByLibrary.simpleMessage(
      "Das könnte dir auch gefallen",
    ),
    "yourDevice": MessageLookupByLibrary.simpleMessage("Dein Gerät"),
    "yourFanartKeys": MessageLookupByLibrary.simpleMessage(
      "Deine fanart.tv-Schlüssel",
    ),
    "yourLikedSongs": MessageLookupByLibrary.simpleMessage(
      "Deine Lieblingssongs",
    ),
    "yourMostPlayedLast30Days": MessageLookupByLibrary.simpleMessage(
      "Deine meistgespielten Songs der letzten 30 Tage",
    ),
    "youreOffline": MessageLookupByLibrary.simpleMessage("Du bist offline"),
    "zzRuntimeMessage0000": MessageLookupByLibrary.simpleMessage(" again?"),
    "zzRuntimeMessage0001": m160,
    "zzRuntimeMessage0002": m161,
    "zzRuntimeMessage0003": MessageLookupByLibrary.simpleMessage("1 file was not used."),
    "zzRuntimeMessage0004": MessageLookupByLibrary.simpleMessage("1 minute"),
    "zzRuntimeMessage0005": MessageLookupByLibrary.simpleMessage("1 track"),
    "zzRuntimeMessage0006": MessageLookupByLibrary.simpleMessage("1 year"),
    "zzRuntimeMessage0007": MessageLookupByLibrary.simpleMessage("14 days"),
    "zzRuntimeMessage0008": MessageLookupByLibrary.simpleMessage("15 minutes"),
    "zzRuntimeMessage0009": MessageLookupByLibrary.simpleMessage("30 days"),
    "zzRuntimeMessage0010": MessageLookupByLibrary.simpleMessage("30 minutes"),
    "zzRuntimeMessage0011": MessageLookupByLibrary.simpleMessage("5 minutes"),
    "zzRuntimeMessage0012": MessageLookupByLibrary.simpleMessage("7 days"),
    "zzRuntimeMessage0013": MessageLookupByLibrary.simpleMessage("90 days"),
    "zzRuntimeMessage0014": MessageLookupByLibrary.simpleMessage("?"),
    "zzRuntimeMessage0015": MessageLookupByLibrary.simpleMessage("Active days"),
    "zzRuntimeMessage0016": MessageLookupByLibrary.simpleMessage("Add a podcast"),
    "zzRuntimeMessage0017": MessageLookupByLibrary.simpleMessage("Add an RSS feed to follow a show. Your place in each episode is saved automatically."),
    "zzRuntimeMessage0018": MessageLookupByLibrary.simpleMessage("Add podcast"),
    "zzRuntimeMessage0019": m178,
    "zzRuntimeMessage0020": MessageLookupByLibrary.simpleMessage("All time"),
    "zzRuntimeMessage0021": MessageLookupByLibrary.simpleMessage("Always show Podcasts"),
    "zzRuntimeMessage0022": MessageLookupByLibrary.simpleMessage("Appears on"),
    "zzRuntimeMessage0023": MessageLookupByLibrary.simpleMessage("Ask Lidarr to search for "),
    "zzRuntimeMessage0024": m183,
    "zzRuntimeMessage0025": MessageLookupByLibrary.simpleMessage("Audio drama"),
    "zzRuntimeMessage0026": MessageLookupByLibrary.simpleMessage("Audio playback"),
    "zzRuntimeMessage0027": MessageLookupByLibrary.simpleMessage("Audiobook"),
    "zzRuntimeMessage0028": MessageLookupByLibrary.simpleMessage("Automatic (device language)"),
    "zzRuntimeMessage0029": m188,
    "zzRuntimeMessage0030": m189,
    "zzRuntimeMessage0031": MessageLookupByLibrary.simpleMessage("Broadcast"),
    "zzRuntimeMessage0032": MessageLookupByLibrary.simpleMessage("Caching is off"),
    "zzRuntimeMessage0033": MessageLookupByLibrary.simpleMessage("Champagne"),
    "zzRuntimeMessage0034": m193,
    "zzRuntimeMessage0035": MessageLookupByLibrary.simpleMessage("Classic Blue"),
    "zzRuntimeMessage0036": MessageLookupByLibrary.simpleMessage("Closing the window, DLNA devices"),
    "zzRuntimeMessage0037": MessageLookupByLibrary.simpleMessage("Connect Last.fm"),
    "zzRuntimeMessage0038": MessageLookupByLibrary.simpleMessage("Connect Lidarr"),
    "zzRuntimeMessage0039": m198,
    "zzRuntimeMessage0040": m199,
    "zzRuntimeMessage0041": MessageLookupByLibrary.simpleMessage("Copper Noir"),
    "zzRuntimeMessage0042": MessageLookupByLibrary.simpleMessage("Could not load albums"),
    "zzRuntimeMessage0043": m202,
    "zzRuntimeMessage0044": m203,
    "zzRuntimeMessage0045": m204,
    "zzRuntimeMessage0046": m205,
    "zzRuntimeMessage0047": MessageLookupByLibrary.simpleMessage("Could not reach the feed. Check the address and your connection."),
    "zzRuntimeMessage0048": MessageLookupByLibrary.simpleMessage("Could not reach the server."),
    "zzRuntimeMessage0049": m208,
    "zzRuntimeMessage0050": MessageLookupByLibrary.simpleMessage("Current streak"),
    "zzRuntimeMessage0051": MessageLookupByLibrary.simpleMessage("DLNA devices"),
    "zzRuntimeMessage0052": MessageLookupByLibrary.simpleMessage("Daily activity"),
    "zzRuntimeMessage0053": MessageLookupByLibrary.simpleMessage("Daily listening"),
    "zzRuntimeMessage0054": MessageLookupByLibrary.simpleMessage("Day of the week"),
    "zzRuntimeMessage0055": MessageLookupByLibrary.simpleMessage("Delete "),
    "zzRuntimeMessage0056": MessageLookupByLibrary.simpleMessage("Delete downloaded "),
    "zzRuntimeMessage0057": MessageLookupByLibrary.simpleMessage("Delete from server"),
    "zzRuntimeMessage0058": MessageLookupByLibrary.simpleMessage("Demo"),
    "zzRuntimeMessage0059": MessageLookupByLibrary.simpleMessage("Description"),
    "zzRuntimeMessage0060": MessageLookupByLibrary.simpleMessage("Dev"),
    "zzRuntimeMessage0061": MessageLookupByLibrary.simpleMessage("Different songs"),
    "zzRuntimeMessage0062": MessageLookupByLibrary.simpleMessage("Dj-mix"),
    "zzRuntimeMessage0063": MessageLookupByLibrary.simpleMessage("Download failed on server"),
    "zzRuntimeMessage0064": MessageLookupByLibrary.simpleMessage("Download on server"),
    "zzRuntimeMessage0065": MessageLookupByLibrary.simpleMessage("EP"),
    "zzRuntimeMessage0066": m225,
    "zzRuntimeMessage0067": MessageLookupByLibrary.simpleMessage("Enter a valid feed address."),
    "zzRuntimeMessage0068": MessageLookupByLibrary.simpleMessage("Enter your server address and account details with the remote."),
    "zzRuntimeMessage0069": m228,
    "zzRuntimeMessage0070": MessageLookupByLibrary.simpleMessage("Episode options"),
    "zzRuntimeMessage0071": MessageLookupByLibrary.simpleMessage("Episodes finished"),
    "zzRuntimeMessage0072": MessageLookupByLibrary.simpleMessage("Episodes listened"),
    "zzRuntimeMessage0073": MessageLookupByLibrary.simpleMessage("FILE MISSING"),
    "zzRuntimeMessage0074": MessageLookupByLibrary.simpleMessage("Feeds are then kept on this device."),
    "zzRuntimeMessage0075": m234,
    "zzRuntimeMessage0076": MessageLookupByLibrary.simpleMessage("In progress"),
    "zzRuntimeMessage0077": MessageLookupByLibrary.simpleMessage("Ink & Ice"),
    "zzRuntimeMessage0078": MessageLookupByLibrary.simpleMessage("Interface language"),
    "zzRuntimeMessage0079": MessageLookupByLibrary.simpleMessage("Interview"),
    "zzRuntimeMessage0080": m239,
    "zzRuntimeMessage0081": m240,
    "zzRuntimeMessage0082": MessageLookupByLibrary.simpleMessage("JellyBox companion is a plugin that allows you to upload music to your server directly through the app by drag & dropping it. Also splits cue images into separate files. "),
    "zzRuntimeMessage0083": MessageLookupByLibrary.simpleMessage("Jellybox Link"),
    "zzRuntimeMessage0084": MessageLookupByLibrary.simpleMessage("Last 12 months"),
    "zzRuntimeMessage0085": MessageLookupByLibrary.simpleMessage("Last 26 weeks"),
    "zzRuntimeMessage0086": m245,
    "zzRuntimeMessage0087": m246,
    "zzRuntimeMessage0088": MessageLookupByLibrary.simpleMessage("Latest episodes"),
    "zzRuntimeMessage0089": MessageLookupByLibrary.simpleMessage("Listen to an episode: the time you spend on each show is recorded on this device and shows up here."),
    "zzRuntimeMessage0090": MessageLookupByLibrary.simpleMessage("Listening history"),
    "zzRuntimeMessage0091": MessageLookupByLibrary.simpleMessage("Listening hours"),
    "zzRuntimeMessage0092": MessageLookupByLibrary.simpleMessage("Listening time"),
    "zzRuntimeMessage0093": MessageLookupByLibrary.simpleMessage("Mark as played"),
    "zzRuntimeMessage0094": MessageLookupByLibrary.simpleMessage("Mark as unplayed"),
    "zzRuntimeMessage0095": m254,
    "zzRuntimeMessage0096": MessageLookupByLibrary.simpleMessage("Midnight Brass"),
    "zzRuntimeMessage0097": MessageLookupByLibrary.simpleMessage("Minutes per day"),
    "zzRuntimeMessage0098": MessageLookupByLibrary.simpleMessage("Mixtape/street"),
    "zzRuntimeMessage0099": MessageLookupByLibrary.simpleMessage("Most listened episodes"),
    "zzRuntimeMessage0100": MessageLookupByLibrary.simpleMessage("Most listened shows"),
    "zzRuntimeMessage0101": MessageLookupByLibrary.simpleMessage("Most played songs"),
    "zzRuntimeMessage0102": m261,
    "zzRuntimeMessage0103": MessageLookupByLibrary.simpleMessage("Network connection error"),
    "zzRuntimeMessage0104": MessageLookupByLibrary.simpleMessage("Network connection timeout"),
    "zzRuntimeMessage0105": MessageLookupByLibrary.simpleMessage("Network request canceled"),
    "zzRuntimeMessage0106": MessageLookupByLibrary.simpleMessage("No connection to the server"),
    "zzRuntimeMessage0107": MessageLookupByLibrary.simpleMessage("No data yet."),
    "zzRuntimeMessage0108": MessageLookupByLibrary.simpleMessage("No episodes in this feed yet."),
    "zzRuntimeMessage0109": MessageLookupByLibrary.simpleMessage("No listening history yet"),
    "zzRuntimeMessage0110": m269,
    "zzRuntimeMessage0111": m270,
    "zzRuntimeMessage0112": MessageLookupByLibrary.simpleMessage("No podcast listening yet"),
    "zzRuntimeMessage0113": MessageLookupByLibrary.simpleMessage("No podcasts yet"),
    "zzRuntimeMessage0114": MessageLookupByLibrary.simpleMessage("No podcasts yet. Choose “Add podcast” and enter the address of an RSS feed."),
    "zzRuntimeMessage0115": m274,
    "zzRuntimeMessage0116": MessageLookupByLibrary.simpleMessage("Not available on the server"),
    "zzRuntimeMessage0117": MessageLookupByLibrary.simpleMessage("Nothing cached yet"),
    "zzRuntimeMessage0118": MessageLookupByLibrary.simpleMessage("Nothing in this period"),
    "zzRuntimeMessage0119": MessageLookupByLibrary.simpleMessage("On the server"),
    "zzRuntimeMessage0120": MessageLookupByLibrary.simpleMessage("On this device"),
    "zzRuntimeMessage0121": MessageLookupByLibrary.simpleMessage("Only server administrators can do that."),
    "zzRuntimeMessage0122": m281,
    "zzRuntimeMessage0123": MessageLookupByLibrary.simpleMessage("Oxblood"),
    "zzRuntimeMessage0124": m283,
    "zzRuntimeMessage0125": m284,
    "zzRuntimeMessage0126": MessageLookupByLibrary.simpleMessage("Palette settings"),
    "zzRuntimeMessage0127": m286,
    "zzRuntimeMessage0128": MessageLookupByLibrary.simpleMessage("Play some music: every song you listen to is recorded on this device and shows up here."),
    "zzRuntimeMessage0129": MessageLookupByLibrary.simpleMessage("Plays"),
    "zzRuntimeMessage0130": MessageLookupByLibrary.simpleMessage("Plum Velvet"),
    "zzRuntimeMessage0131": MessageLookupByLibrary.simpleMessage("Podcast options"),
    "zzRuntimeMessage0132": MessageLookupByLibrary.simpleMessage("Podcast statistics"),
    "zzRuntimeMessage0133": MessageLookupByLibrary.simpleMessage("Podcasts"),
    "zzRuntimeMessage0134": MessageLookupByLibrary.simpleMessage("Purge cache"),
    "zzRuntimeMessage0135": m294,
    "zzRuntimeMessage0136": MessageLookupByLibrary.simpleMessage("Quick Connect"),
    "zzRuntimeMessage0137": MessageLookupByLibrary.simpleMessage("RSS feed address"),
    "zzRuntimeMessage0138": MessageLookupByLibrary.simpleMessage("Racing Green"),
    "zzRuntimeMessage0139": MessageLookupByLibrary.simpleMessage("Recent plays"),
    "zzRuntimeMessage0140": MessageLookupByLibrary.simpleMessage("Recently listened"),
    "zzRuntimeMessage0141": MessageLookupByLibrary.simpleMessage("Reload"),
    "zzRuntimeMessage0142": MessageLookupByLibrary.simpleMessage("Reload episodes"),
    "zzRuntimeMessage0143": MessageLookupByLibrary.simpleMessage("Remix"),
    "zzRuntimeMessage0144": MessageLookupByLibrary.simpleMessage("Remove podcast?"),
    "zzRuntimeMessage0145": m304,
    "zzRuntimeMessage0146": MessageLookupByLibrary.simpleMessage("Save on the server"),
    "zzRuntimeMessage0147": MessageLookupByLibrary.simpleMessage("Save on this device"),
    "zzRuntimeMessage0148": MessageLookupByLibrary.simpleMessage("Saved queues (debug)"),
    "zzRuntimeMessage0149": MessageLookupByLibrary.simpleMessage("Send the details of the DLNA device on your network? It stays private and is only used to build proper support for different manufacturers."),
    "zzRuntimeMessage0150": m309,
    "zzRuntimeMessage0151": MessageLookupByLibrary.simpleMessage("Show 1 hidden live cover"),
    "zzRuntimeMessage0152": m311,
    "zzRuntimeMessage0153": MessageLookupByLibrary.simpleMessage("Something went wrong."),
    "zzRuntimeMessage0154": MessageLookupByLibrary.simpleMessage("Soundtrack"),
    "zzRuntimeMessage0155": MessageLookupByLibrary.simpleMessage("Spokenword"),
    "zzRuntimeMessage0156": MessageLookupByLibrary.simpleMessage("Statistics"),
    "zzRuntimeMessage0157": MessageLookupByLibrary.simpleMessage("Subscriptions"),
    "zzRuntimeMessage0158": MessageLookupByLibrary.simpleMessage("The address does not return valid XML."),
    "zzRuntimeMessage0159": MessageLookupByLibrary.simpleMessage("The address is checked before it is saved."),
    "zzRuntimeMessage0160": m319,
    "zzRuntimeMessage0161": m320,
    "zzRuntimeMessage0162": m321,
    "zzRuntimeMessage0163": MessageLookupByLibrary.simpleMessage("The server is downloading this episode…"),
    "zzRuntimeMessage0164": MessageLookupByLibrary.simpleMessage("The server will download this episode."),
    "zzRuntimeMessage0165": MessageLookupByLibrary.simpleMessage("This is not an RSS podcast feed."),
    "zzRuntimeMessage0166": MessageLookupByLibrary.simpleMessage("This server does not manage podcasts."),
    "zzRuntimeMessage0167": MessageLookupByLibrary.simpleMessage("Time per show"),
    "zzRuntimeMessage0168": MessageLookupByLibrary.simpleMessage("Top albums"),
    "zzRuntimeMessage0169": MessageLookupByLibrary.simpleMessage("Top artists"),
    "zzRuntimeMessage0170": MessageLookupByLibrary.simpleMessage("Top songs, artists, hours, streaks and more"),
    "zzRuntimeMessage0171": m330,
    "zzRuntimeMessage0172": MessageLookupByLibrary.simpleMessage("Unknown network error"),
    "zzRuntimeMessage0173": m332,
    "zzRuntimeMessage0174": MessageLookupByLibrary.simpleMessage("Waiting to be resumed"),
    "zzRuntimeMessage0175": MessageLookupByLibrary.simpleMessage("Your listening statistics"),
    "zzRuntimeMessage0176": MessageLookupByLibrary.simpleMessage("Your podcasts"),
    "zzRuntimeMessage0177": MessageLookupByLibrary.simpleMessage("Your server does not manage podcasts, so this feed is kept on this device and read directly from its source."),
    "zzRuntimeMessage0178": MessageLookupByLibrary.simpleMessage("Your server has no podcast provider (Navidrome needs a podcast plugin). Feeds you add here are stored on this device and played straight from their source."),
    "zzRuntimeMessage0179": MessageLookupByLibrary.simpleMessage("queue"),
    "zzRuntimeMessage0180": m339,
    "zzRuntimeMessage0181": MessageLookupByLibrary.simpleMessage("user token"),
    "zzRuntimeMessage0182": m341,
    "zzRuntimeMessage0183": m342,
    "zzRuntimeMessage0184": m343,
    "zzRuntimeMessage0185": m344,
    "zzRuntimeMessage0186": m345,
    "zzRuntimeMessage0187": m346,
    "zzRuntimeMessage0188": m347,
    "zzRuntimeMessage0189": m348,
    "zzRuntimeMessage0190": m349,
    "zzRuntimeMessage0191": m350,
    "zzRuntimeMessage0192": m351,
    "zzRuntimeMessage0193": m352,
    "zzRuntimeMessage0194": m353,
    "zzRuntimeMessage0195": m354,
    "zzRuntimeMessage0196": m355,
    "zzRuntimeMessage0197": m356,
    "zzRuntimeMessage0198": m357,
    "zzRuntimeMessage0199": m358,
    "zzRuntimeMessage0200": m359,
    "zzRuntimeMessage0201": m360,
    "zzRuntimeMessage0202": m361,
    "zzRuntimeMessage0203": m362,
    "zzRuntimeMessage0204": m363,
    "zzRuntimeMessage0205": m364,
    "zzRuntimeMessage0206": m365,
    "zzRuntimeMessage0207": m366,
    "zzRuntimeMessage0208": m367,
    "zzRuntimeMessage0209": m368,
    "zzRuntimeMessage0210": m369,
    "zzRuntimeMessage0211": m370,
    "zzRuntimeMessage0212": m371,
    "zzRuntimeMessage0213": m372,
    "zzRuntimeMessage0214": m373,
    "zzRuntimeMessage0215": m374,
    "zzRuntimeMessage0216": m375,
    "zzRuntimeMessage0217": m376,
    "zzRuntimeMessage0218": m377,
    "zzRuntimeMessage0219": m378,
    "zzRuntimeMessage0220": m379,
    "zzRuntimeMessage0221": m380,
    "zzRuntimeMessage0222": m381,
    "zzRuntimeMessage0223": m382,
    "zzRuntimeMessage0224": m383,
    "zzRuntimeMessage0225": m384,
    "zzRuntimeMessage0226": m385,
    "zzRuntimeMessage0227": m386,
    "zzRuntimeMessage0228": m387,
    "zzRuntimeMessage0229": m388,
    "zzRuntimeMessage0230": MessageLookupByLibrary.simpleMessage("Check for new episodes"),
    "zzRuntimeMessage0231": MessageLookupByLibrary.simpleMessage("Every 6 hours"),
    "zzRuntimeMessage0232": MessageLookupByLibrary.simpleMessage("Every day"),
    "zzRuntimeMessage0233": MessageLookupByLibrary.simpleMessage("Every hour"),
    "zzRuntimeMessage0234": MessageLookupByLibrary.simpleMessage("Download new episodes automatically"),
    "zzRuntimeMessage0235": MessageLookupByLibrary.simpleMessage("Download to this device"),
    "zzRuntimeMessage0236": MessageLookupByLibrary.simpleMessage("Remove from this device"),
    "zzRuntimeMessage0237": MessageLookupByLibrary.simpleMessage("Show the Podcasts tab"),
    "zzRuntimeMessage0238": MessageLookupByLibrary.simpleMessage("Shows the Podcasts tab even when the server does not manage podcasts. Feeds you add are then kept on this device."),
    "zzRuntimeMessage0239": MessageLookupByLibrary.simpleMessage("Every 12 hours"),
  };
}
