import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:jplayer/src/l10n/french.dart';
import 'package:jplayer/src/l10n/language_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  tearDown(() => AppLanguage.set('en'));

  test('auto follows the device language', () {
    expect(
      AppLanguage.resolve(LanguagePreference.auto, const Locale('fr', 'CA')),
      'fr',
    );
    expect(
      AppLanguage.resolve(LanguagePreference.auto, const Locale('de')),
      'en',
    );
  });

  test('a manual choice wins over the device language', () {
    expect(
      AppLanguage.resolve(LanguagePreference.en, const Locale('fr')),
      'en',
    );
    expect(
      AppLanguage.resolve(LanguagePreference.fr, const Locale('de')),
      'fr',
    );
  });

  test('unknown stored values fall back to auto', () {
    expect(LanguagePreference.parse(null), LanguagePreference.auto);
    expect(LanguagePreference.parse('klingon'), LanguagePreference.auto);
    expect(LanguagePreference.parse('fr'), LanguagePreference.fr);
  });

  test('translates, fills placeholders and falls back to English', () async {
    expect(tr('Cancel'), 'Cancel');
    await AppLanguage.set('fr');
    expect(tr('Cancel'), 'Annuler');
    expect(tr('Best: {d} d', {'d': 3}), 'Record : 3 j');
    expect(tr('A sentence nobody translated'), 'A sentence nobody translated');
    expect(trn(0, '{count} album', '{count} albums'), '0 album');
    expect(trn(2, '{count} album', '{count} albums'), '2 albums');
    await AppLanguage.set('en');
    expect(trn(0, '{count} album', '{count} albums'), '0 albums');
  });

  test('French only uses placeholders its English key has', () {
    final placeholder = RegExp(r'\{(\w+)\}');
    frenchStrings.forEach((english, french) {
      final extra = placeholder
          .allMatches(french)
          .map((m) => m[1])
          .toSet()
          .difference(
            placeholder.allMatches(english).map((m) => m[1]).toSet(),
          );
      expect(extra, isEmpty, reason: english);
    });
  });

  test('choosing a language applies it and remembers it', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(languagePreferenceProvider), LanguagePreference.auto);
    await container
        .read(languagePreferenceProvider.notifier)
        .choose(LanguagePreference.fr);
    expect(AppLanguage.isFrench, isTrue);
    expect(container.read(languageCodeProvider), 'fr');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(languagePreferenceKey), 'fr');
  });
}
