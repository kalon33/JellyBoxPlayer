import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:jplayer/src/l10n/french.dart';

/// What the user chose in Settings: follow the device, or force a language.
enum LanguagePreference {
  auto,
  en,
  fr;

  static LanguagePreference parse(String? name) =>
      LanguagePreference.values.asNameMap()[name] ?? LanguagePreference.auto;
}

/// The language of the interface. The English text is the key: a string with
/// no French entry simply stays English.
abstract final class AppLanguage {
  static const supported = [Locale('en'), Locale('fr')];

  static String _code = 'en';

  static String get code => _code;

  static bool get isFrench => _code == 'fr';

  /// The language to use for [preference]; `auto` follows the [device].
  static String resolve(LanguagePreference preference, [ui.Locale? device]) =>
      switch (preference) {
        LanguagePreference.en => 'en',
        LanguagePreference.fr => 'fr',
        LanguagePreference.auto =>
          (device ?? ui.PlatformDispatcher.instance.locale).languageCode == 'fr'
              ? 'fr'
              : 'en',
      };

  /// Call once before `runApp`, and again when the choice changes.
  static Future<void> apply(
    LanguagePreference preference, [
    ui.Locale? device,
  ]) => set(resolve(preference, device));

  static Future<void> set(String code) async {
    _code = code == 'fr' ? 'fr' : 'en';
    Intl.defaultLocale = _code;
    await initializeDateFormatting(_code);
  }

  /// Translates [english]; `{name}` placeholders are filled from [args].
  static String translate(String english, [Map<String, Object?>? args]) {
    var text = isFrench ? (frenchStrings[english] ?? english) : english;
    if (args != null) {
      args.forEach((name, value) {
        text = text.replaceAll('{$name}', '$value');
      });
    }
    return text;
  }
}

/// Singular or plural form by [count] (French treats 0 as singular);
/// `{count}` is filled in.
String trn(int count, String one, String other) {
  final singular = isSingular(count);
  return AppLanguage.translate(singular ? one : other, {'count': count});
}

/// Whether [count] takes the singular in the current language.
bool isSingular(int count) =>
    AppLanguage.isFrench ? (count == 0 || count == 1) : count == 1;

extension TranslateContext on BuildContext {
  /// See [AppLanguage.translate]. Reading the locale makes the widget rebuild
  /// when the language is changed in Settings.
  String tr(String english, [Map<String, Object?>? args]) {
    Localizations.maybeLocaleOf(this);
    return AppLanguage.translate(english, args);
  }
}

/// For code that has no [BuildContext].
String tr(String english, [Map<String, Object?>? args]) =>
    AppLanguage.translate(english, args);
