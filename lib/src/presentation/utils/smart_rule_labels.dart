import 'package:jplayer/src/core/smart_playlists/smart_rules.dart';
import 'package:jplayer/src/domain/models/models.dart';
import 'package:jplayer/src/l10n/app_language.dart';

String smartFieldLabel(SmartField field, {bool linked = false}) =>
    switch (field) {
      SmartField.title => tr('Title'),
      SmartField.artist => tr('Artist'),
      SmartField.albumArtist => tr('Album artist'),
      SmartField.album => tr('Album'),
      SmartField.genre => tr('Genre'),
      SmartField.year => tr('Year'),
      SmartField.duration => tr('Length'),
      SmartField.codec => tr('Format'),
      SmartField.favourite => tr('Liked'),
      SmartField.rating => tr('Rating'),
      SmartField.albumRating => tr('Album rating'),
      SmartField.artistRating => tr('Artist rating'),
      SmartField.playCount => tr('Play count'),
      SmartField.lastPlayed => tr('Last played'),
      SmartField.dateAdded => tr('Date added'),
      SmartField.playlist => tr('Playlist'),
      SmartField.recentPlays => _recentPlaysLabel(linked: linked),
    };

String ratingOfLabel(SmartField field) => switch (field) {
  SmartField.albumRating => tr('of album'),
  SmartField.artistRating => tr('of artist'),
  _ => tr('of song'),
};

String _recentPlaysLabel({required bool linked}) =>
    tr(linked ? 'Plays in JellyBox' : 'Plays on this device');

String smartOperatorLabel(SmartField field, RuleOperator operator) =>
    switch ((field, operator)) {
      (SmartField.favourite, RuleOperator.isTrue) => tr('is liked'),
      (SmartField.favourite, _) => tr('is not liked'),
      (SmartField.playlist, RuleOperator.isAnyOf) => tr('is in'),
      (SmartField.playlist, _) => tr('is not in'),
      (SmartField.lastPlayed, RuleOperator.inLast) => tr('in the last'),
      (SmartField.lastPlayed, RuleOperator.notInLast) => tr('not in the last'),
      (SmartField.lastPlayed, RuleOperator.isEmpty) => tr('never'),
      (SmartField.lastPlayed, RuleOperator.isNotEmpty) => tr('ever'),
      (SmartField.dateAdded, RuleOperator.inLast) => tr('in the last'),
      (SmartField.dateAdded, RuleOperator.notInLast) => tr('before the last'),
      (SmartField.duration, RuleOperator.greaterThan) => tr('longer than'),
      (SmartField.duration, RuleOperator.lessThan) => tr('shorter than'),
      (_, RuleOperator.isAnyOf) => tr('is'),
      (_, RuleOperator.isNoneOf) => tr('is not'),
      (_, RuleOperator.equals) => tr('is'),
      (_, RuleOperator.contains) => tr('contains'),
      (_, RuleOperator.notContains) => tr("doesn't contain"),
      (_, RuleOperator.greaterThan) => tr('more than'),
      (_, RuleOperator.lessThan) => tr('less than'),
      (_, RuleOperator.between) => tr('between'),
      (_, RuleOperator.inLast) => tr('in the last'),
      (_, RuleOperator.notInLast) => tr('not in the last'),
      (_, RuleOperator.isEmpty) => tr('is empty'),
      (_, RuleOperator.isNotEmpty) => tr('is set'),
      (_, RuleOperator.isTrue) => tr('yes'),
      (_, RuleOperator.isFalse) => tr('no'),
    };

String periodUnitLabel(PeriodUnit unit) => switch (unit) {
  PeriodUnit.days => tr('days'),
  PeriodUnit.weeks => tr('weeks'),
  PeriodUnit.months => tr('months'),
};

String smartSortLabel(SmartSortField field, {bool linked = false}) =>
    switch (field) {
      SmartSortField.random => tr('Random'),
      SmartSortField.title => tr('Title'),
      SmartSortField.artist => tr('Artist'),
      SmartSortField.album => tr('Album'),
      SmartSortField.year => tr('Year'),
      SmartSortField.duration => tr('Length'),
      SmartSortField.playCount => tr('Play count'),
      SmartSortField.lastPlayed => tr('Last played'),
      SmartSortField.dateAdded => tr('Date added'),
      SmartSortField.rating => tr('Rating'),
      SmartSortField.recentPlays => _recentPlaysLabel(linked: linked),
    };

String smartRefreshLabel(SmartRefresh refresh) => switch (refresh) {
  SmartRefresh.live => tr('On opening'),
  SmartRefresh.daily => tr('Daily'),
  SmartRefresh.weekly => tr('Weekly'),
  SmartRefresh.manual => tr('Manually'),
};

String smartUpdatedLabel(DateTime refreshedAt, {required DateTime now}) {
  final age = now.difference(refreshedAt);
  if (age < const Duration(minutes: 1)) return tr('just now');
  if (age < const Duration(hours: 1))
    return tr('{n} min ago', {'n': age.inMinutes});
  if (age < const Duration(days: 1)) return tr('{n} h ago', {'n': age.inHours});
  if (age < const Duration(days: 2)) return tr('yesterday');
  return tr('{n} days ago', {'n': age.inDays});
}
