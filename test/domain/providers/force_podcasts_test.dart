import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/core/enums/enums.dart';
import 'package:jplayer/src/domain/providers/app_settings_provider.dart';
import 'package:jplayer/src/domain/providers/podcast_provider.dart';

void main() {
  test('the Podcasts tab is hidden unless forced or supported', () {
    final container = ProviderContainer(
      overrides: [
        podcastServerSupportedProvider.overrideWith((ref) async => false),
        settingProvider(AppSetting.forcePodcasts).overrideWithValue(false),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(podcastsAvailableProvider), isFalse);

    final forced = ProviderContainer(
      overrides: [
        podcastServerSupportedProvider.overrideWith((ref) async => false),
        settingProvider(AppSetting.forcePodcasts).overrideWithValue(true),
      ],
    );
    addTearDown(forced.dispose);
    expect(forced.read(podcastsAvailableProvider), isTrue);
  });
}
