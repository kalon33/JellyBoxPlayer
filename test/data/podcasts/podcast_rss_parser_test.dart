import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/data/podcasts/podcast_repository.dart';
import 'package:jplayer/src/data/podcasts/podcast_rss_parser.dart';
import 'package:jplayer/src/domain/models/models.dart';

const _feed = '''<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:itunes="http://www.itunes.com/dtds/podcast-1.0.dtd"
     xmlns:content="http://purl.org/rss/1.0/modules/content/">
  <channel>
    <title>Le Show</title>
    <description><![CDATA[<p>Weekly <b>talk</b> &amp; music</p>]]></description>
    <itunes:image href="https://img.example/show.jpg"/>
    <item>
      <title>Older one</title>
      <guid>guid-1</guid>
      <pubDate>Mon, 02 Jun 2025 08:00:00 +0200</pubDate>
      <itunes:duration>1:02:03</itunes:duration>
      <enclosure url="https://cdn.example/1.mp3" type="audio/mpeg" length="1"/>
    </item>
    <item>
      <title>Newest</title>
      <guid>guid-2</guid>
      <pubDate>Mon, 09 Jun 2025 08:00:00 GMT</pubDate>
      <itunes:duration>754</itunes:duration>
      <description>Plain &lt;i&gt;text&lt;/i&gt;</description>
      <enclosure url="https://cdn.example/2.m4a?x=1" type="audio/x-m4a"/>
    </item>
    <item>
      <title>A video, skipped</title>
      <enclosure url="https://cdn.example/3.mp4" type="video/mp4"/>
    </item>
    <item><title>No enclosure</title></item>
  </channel>
</rss>''';

void main() {
  group('parsePodcastFeed', () {
    final feed = parsePodcastFeed(_feed, feedUrl: 'https://f.example/rss');

    test('reads channel metadata', () {
      expect(feed.title, 'Le Show');
      expect(feed.description, 'Weekly talk & music');
      expect(feed.imageUrl, Uri.parse('https://img.example/show.jpg'));
    });

    test('keeps audio items only, newest first', () {
      expect(feed.episodes.map((e) => e.title), ['Newest', 'Older one']);
    });

    test('maps episode fields', () {
      final newest = feed.episodes.first;
      expect(newest.id, 'guid-2');
      expect(newest.channelId, 'https://f.example/rss');
      expect(newest.duration, const Duration(seconds: 754));
      expect(newest.container, 'm4a');
      expect(newest.publishedAt, DateTime.utc(2025, 6, 9, 8));
      expect(newest.description, 'Plain text');
      expect(newest.origin, PodcastOrigin.local);
      final older = feed.episodes.last;
      expect(older.duration, const Duration(hours: 1, minutes: 2, seconds: 3));
      expect(older.publishedAt, DateTime.utc(2025, 6, 2, 6));
    });

    test('rejects non-RSS documents', () {
      expect(
        () => parsePodcastFeed('<html/>', feedUrl: 'x'),
        throwsA(isA<PodcastFeedException>()),
      );
      expect(
        () => parsePodcastFeed('not xml', feedUrl: 'x'),
        throwsA(isA<PodcastFeedException>()),
      );
    });
  });

  test('local episodes become radio-style streams carrying their identity', () {
    final feed = parsePodcastFeed(_feed, feedUrl: 'https://f.example/rss');
    final item = feed.episodes.first.toLibraryItem();
    expect(item.isRadioStream, isTrue);
    expect(item.radioStreamUrl, 'https://cdn.example/2.m4a?x=1');
    expect(item.isPodcastEpisode, isTrue);
    expect(item.podcastEpisodeId, 'guid-2');
    expect(item.podcastChannelId, 'https://f.example/rss');
  });

  group('parseItunesDuration', () {
    test('formats', () {
      expect(parseItunesDuration('90'), const Duration(seconds: 90));
      expect(
        parseItunesDuration('3:05'),
        const Duration(minutes: 3, seconds: 5),
      );
      expect(parseItunesDuration('x'), Duration.zero);
      expect(parseItunesDuration(null), Duration.zero);
    });
  });

  group('normalizeFeedUrl', () {
    test('accepts and repairs addresses', () {
      expect(
        normalizeFeedUrl(' https://a.example/x.xml '),
        Uri.parse('https://a.example/x.xml'),
      );
      expect(
        normalizeFeedUrl('feed://a.example/x'),
        Uri.parse('https://a.example/x'),
      );
      expect(normalizeFeedUrl('a.example/x'), Uri.parse('https://a.example/x'));
    });

    test('rejects junk', () {
      expect(normalizeFeedUrl(''), isNull);
      expect(normalizeFeedUrl('ftp://a.example/x'), isNull);
      expect(normalizeFeedUrl('hello'), isNull);
    });
  });
}
