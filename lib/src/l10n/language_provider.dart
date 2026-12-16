import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jplayer/src/l10n/app_language.dart';
import 'package:shared_preferences/shared_preferences.dart';

const languagePreferenceKey = 'app_language';

/// The language choice, kept on the device (it is not tied to a server).
class LanguagePreferenceNotifier extends StateNotifier<LanguagePreference> {
  LanguagePreferenceNotifier(super.initial);

  Future<void> choose(LanguagePreference preference) async {
    await AppLanguage.apply(preference);
    state = preference;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(languagePreferenceKey, preference.name);
  }
}

final languagePreferenceProvider =
    StateNotifierProvider<LanguagePreferenceNotifier, LanguagePreference>(
      (ref) => LanguagePreferenceNotifier(LanguagePreference.auto),
    );

/// The language code in use, `en` or `fr`.
final languageCodeProvider = Provider<String>((ref) {
  final preference = ref.watch(languagePreferenceProvider);
  return AppLanguage.resolve(preference);
});

String languageLabel(LanguagePreference preference) => switch (preference) {
  LanguagePreference.auto => tr('Automatic (device language)'),
  LanguagePreference.en => 'English',
  LanguagePreference.fr => 'Français',
};
