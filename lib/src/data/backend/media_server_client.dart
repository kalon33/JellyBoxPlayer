import 'package:jplayer/src/core/audio/stream_target_profile.dart';
import 'package:jplayer/src/data/backend/letter_index.dart';
import 'package:jplayer/src/data/backend/library_query.dart';
import 'package:jplayer/src/data/backend/media_server_capabilities.dart';
import 'package:jplayer/src/data/backend/playback_report.dart';
import 'package:jplayer/src/data/backend/playlist_songs_batch.dart';
import 'package:jplayer/src/data/backend/remote_access.dart';
import 'package:jplayer/src/data/backend/stream_source.dart';
import 'package:jplayer/src/data/params/params.dart';
import 'package:jplayer/src/domain/models/models.dart';

enum SessionStatus { valid, invalid, unreachable }

/// The account's play queue as kept on the server (Subsonic `getPlayQueue`),
/// so playback can follow the user across devices and clients.
class ServerPlayQueue {
  const ServerPlayQueue({
    required this.songs,
    required this.currentId,
    required this.positionMs,
  });

  final List<LibraryItem> songs;

  /// The queue song playing when the queue was saved, if it is part of
  /// [songs].
  final String? currentId;

  /// Where the user was inside the current song, in milliseconds.
  final int positionMs;
}

abstract class MediaServerClient {
  MediaServerCapabilities get capabilities;

  Future<MediaServerCapabilities> resolveCapabilities();

  Future<LibraryPage> getAlbums(LibraryQuery query);

  Future<LibraryPage> getArtists(LibraryQuery query);

  Future<LibraryPage> getGenres(LibraryQuery query);

  Future<LibraryPage> getPlaylists(LibraryQuery query);

  Future<LibraryPage> getAllSongs(LibraryQuery query);

  Future<LetterOffset?> letterOffset(
    ItemKind kind,
    LibraryQuery query,
    String letter,
  );

  Future<LibraryPage> getSongsOfSet(LibraryQuery query);

  Future<LibraryPage> getSongs(String albumId);

  Future<LibraryPage> getPlaylistSongs(String playlistId);

  Stream<PlaylistSongsBatch> streamPlaylistSongs(String playlistId);

  Future<LibraryPage> getSimilarAlbums(String albumId, {int limit = 12});

  Future<List<LibraryItem>> getInstantMix(String itemId, {int limit = 100});

  Future<List<LibraryItem>> getTopSongs(LibraryItem artist, {int limit = 10});

  Future<List<LibraryItem>> getLatestAlbums({String? libraryId, int limit});

  Future<List<LibraryItem>> getRecentReleases({String? libraryId, int limit});

  Future<List<LibraryItem>> getRecentlyPlayedAlbums({
    String? libraryId,
    int limit,
  });

  Future<List<LibraryItem>> getMostPlayedAlbums({String? libraryId, int limit});

  Future<List<GeneratedPlaylist>> generateTodaysPlaylists({
    String? libraryId,
    bool includeDiscovery = false,
  });

  Future<List<LibraryItem>> getGeneratedPlaylistSongs({
    required String playlistId,
    String? libraryId,
  });

  Future<LibraryPage> getLibraries();

  Future<LibraryItem> getItem(String itemId, {required ItemKind kind});

  Future<List<LibraryItem>> getItemsByIds(List<String> ids);

  Future<LibraryPage> searchAlbums(SearchQuery query);

  Future<LibraryPage> searchArtists(SearchQuery query);

  Future<LibraryPage> searchSongs(SearchQuery query);

  Future<LibraryPage> searchPlaylists(SearchQuery query);

  Future<List<LibraryItem>> searchBySound(String query, {int limit = 50});

  Future<void> setFavorite(String itemId, {required bool favorite});

  Future<void> setRating(String itemId, int rating);

  Future<String?> createPlaylist(PlaylistData values);

  Future<void> deletePlaylist(String playlistId);

  Future<void> addPlaylistItems({
    required String playlistId,
    required List<String> itemIds,
  });

  Future<void> removePlaylistItem({
    required String playlistId,
    required String entryId,
  });

  Future<void> replacePlaylistItems({
    required String playlistId,
    required List<String> itemIds,
  });

  Future<Lyrics?> getLyrics(String itemId);

  Future<StreamSource> resolveStreamSource(
    LibraryItem song, {
    required String playSessionId,
    required StreamTargetProfile target,
    bool forceTranscode = false,
    Duration? startPosition,
  });

  Uri? imageUri(
    LibraryItem item, {
    ImageKind kind = ImageKind.primary,
    int? size,
  });

  Uri resizedImageUri(Uri uri, int size);

  Future<void> reportPlaybackStarted(PlaybackReport report);

  Future<void> reportPlaybackProgress(PlaybackReport report);

  Future<void> reportPlaybackSuspended(PlaybackReport report);

  Future<void> reportPlaybackStopped(PlaybackReport report);

  /// Reads the account's play queue saved on the server, or null when the
  /// account never saved one.
  Future<ServerPlayQueue?> getServerPlayQueue();

  /// Saves the play queue server-side so other devices can resume it. Only
  /// server-library song ids are worth sending; callers filter the rest.
  Future<void> saveServerPlayQueue({
    required List<String> songIds,
    required String? currentId,
    required int positionMs,
  });

  Future<void> submitPlays(List<SubmittedPlay> plays);

  Future<SessionStatus> validateSession();

  Future<RemoteAccessResult?> remoteAccess();

  Future<void> signOut();
}
