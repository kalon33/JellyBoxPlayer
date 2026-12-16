import 'package:jplayer/src/l10n/fr_core.dart';
import 'package:jplayer/src/l10n/fr_pages.dart';
import 'package:jplayer/src/l10n/fr_settings.dart';
import 'package:jplayer/src/l10n/fr_tv.dart';
import 'package:jplayer/src/l10n/fr_widgets_a.dart';
import 'package:jplayer/src/l10n/fr_widgets_b.dart';

/// French text for the screens that are translated. The key is the English
/// text; `{name}` placeholders are kept as they are.
const _frenchBase = <String, String>{
  'Language': 'Langue',
  'Interface language': 'Langue de l’interface',
  'Automatic (device language)': 'Automatique (langue de l’appareil)',
  // Navigation
  'Home': 'Accueil',
  'Browse': 'Parcourir',
  'Podcasts': 'Podcasts',
  'Settings': 'Réglages',
  'Now playing': 'Lecture en cours',
  'Sign out': 'Se déconnecter',
  'Log out': 'Se déconnecter',
  'Switch profile': 'Changer de profil',
  'Switch user': 'Changer d’utilisateur',
  'Support': 'Aide',
  "You're offline": 'Vous êtes hors ligne',
  'JellyBox will reconnect when your server is reachable.':
      'JellyBox se reconnectera dès que votre serveur sera joignable.',

  // Common
  'Add': 'Ajouter',
  'Cancel': 'Annuler',
  'Remove': 'Supprimer',
  'Refresh': 'Actualiser',
  'Reload': 'Recharger',
  'Try again': 'Réessayer',
  'Play': 'Lire',
  'Resume': 'Reprendre',
  'Server': 'Serveur',
  'Statistics': 'Statistiques',
  'Something went wrong.': 'Une erreur est survenue.',
  'Could not reach the server.': 'Impossible de joindre le serveur.',
  'The server answered HTTP {status}.': 'Le serveur a répondu HTTP {status}.',
  'Only server administrators can do that.':
      'Seuls les administrateurs du serveur peuvent faire cela.',

  // Podcasts
  'Add a podcast': 'Ajouter un podcast',
  'Add podcast': 'Ajouter un podcast',
  'RSS feed address': 'Adresse du flux RSS',
  'Enter a valid feed address.': 'Saisissez une adresse de flux valide.',
  'The address is checked before it is saved.':
      'L’adresse est vérifiée avant d’être enregistrée.',
  'On the server': 'Sur le serveur',
  'On this device': 'Sur cet appareil',
  'This device': 'Cet appareil',
  'Save on the server': 'Enregistrer sur le serveur',
  'Save on this device': 'Enregistrer sur cet appareil',
  'Your server does not manage podcasts, so this feed is kept on this device and read directly from its source.':
      'Votre serveur ne gère pas les podcasts : ce flux est conservé sur cet appareil et lu directement depuis sa source.',
  'Your server has no podcast provider (Navidrome needs a podcast plugin). Feeds you add here are stored on this device and played straight from their source.':
      'Votre serveur n’a pas de fournisseur de podcasts (Navidrome a besoin d’un plugin podcast). Les flux ajoutés ici sont conservés sur cet appareil et lus directement depuis leur source.',
  'This server does not manage podcasts.':
      'Ce serveur ne gère pas les podcasts.',
  'No podcasts yet': 'Aucun podcast pour l’instant',
  'No podcasts yet. Choose “Add podcast” and enter the address of an RSS feed.':
      'Aucun podcast pour l’instant. Choisissez « Ajouter un podcast » et saisissez l’adresse d’un flux RSS.',
  'Add an RSS feed to follow a show. Your place in each episode is saved automatically.':
      'Ajoutez un flux RSS pour suivre une émission. Votre position dans chaque épisode est enregistrée automatiquement.',
  'Latest episodes': 'Derniers épisodes',
  'Subscriptions': 'Abonnements',
  'Your podcasts': 'Vos podcasts',
  'Podcast options': 'Options du podcast',
  'Remove podcast?': 'Supprimer ce podcast ?',
  '“{title}” and its downloaded episodes will be deleted from the server.':
      '« {title} » et ses épisodes téléchargés seront supprimés du serveur.',
  '“{title}” and your saved positions for it will be removed from this device.':
      '« {title} » et vos positions enregistrées seront supprimées de cet appareil.',
  'Reload episodes': 'Recharger les épisodes',
  'Play next': 'Lire le suivant',
  'No episodes in this feed yet.': 'Aucun épisode dans ce flux pour l’instant.',
  '{count} episode': '{count} épisode',
  '{count} episodes': '{count} épisodes',
  '{count} unplayed': '{count} non écouté(s)',
  '{time} left': '{time} restant',
  'Episode options': 'Options de l’épisode',
  'Mark as played': 'Marquer comme écouté',
  'Mark as unplayed': 'Marquer comme non écouté',
  'Download on server': 'Télécharger sur le serveur',
  'Delete from server': 'Supprimer du serveur',
  'The server will download this episode.':
      'Le serveur va télécharger cet épisode.',
  'The server is downloading this episode…':
      'Le serveur télécharge cet épisode…',
  'Download failed on server': 'Échec du téléchargement sur le serveur',
  'Not available on the server': 'Indisponible sur le serveur',
  '{h} h': '{h} h',
  '{h} h {m} min': '{h} h {m} min',
  '{m} min': '{m} min',
  'min': 'min',
  'Could not reach the feed. Check the address and your connection.':
      'Impossible de joindre le flux. Vérifiez l’adresse et votre connexion.',
  'The feed server answered HTTP {status}.':
      'Le serveur du flux a répondu HTTP {status}.',
  'The address does not return valid XML.':
      'Cette adresse ne renvoie pas de XML valide.',
  'This is not an RSS podcast feed.': 'Ce n’est pas un flux de podcast RSS.',

  // Statistics
  'Your listening statistics': 'Vos statistiques d’écoute',
  'Top songs, artists, hours, streaks and more':
      'Titres, artistes, heures, séries et plus encore',
  'Podcast statistics': 'Statistiques des podcasts',
  '7 days': '7 jours',
  '30 days': '30 jours',
  '90 days': '90 jours',
  '1 year': '1 an',
  'All time': 'Depuis toujours',
  'Could not load statistics: {error}':
      'Impossible de charger les statistiques : {error}',
  'No listening history yet': 'Aucun historique d’écoute',
  'Play some music: every song you listen to is recorded on this device and shows up here.':
      'Écoutez de la musique : chaque titre lu est enregistré sur cet appareil et apparaît ici.',
  'No podcast listening yet': 'Aucune écoute de podcast',
  'Listen to an episode: the time you spend on each show is recorded on this device and shows up here.':
      'Écoutez un épisode : le temps passé sur chaque émission est enregistré sur cet appareil et apparaît ici.',
  'Plays': 'Lectures',
  '{count} per active day': '{count} par jour actif',
  '{time} per active day': '{time} par jour actif',
  'Listening time': 'Temps d’écoute',
  'Different songs': 'Titres différents',
  '{count} album': '{count} album',
  '{count} albums': '{count} albums',
  'Artists': 'Artistes',
  '{count} new': '{count} nouveau(x)',
  'Current streak': 'Série en cours',
  'Best: {d} d': 'Record : {d} j',
  '{d} d': '{d} j',
  '{d} d {h} h': '{d} j {h} h',
  '{h} h {m} m': '{h} h {m} min',
  '{m} m': '{m} min',
  'Active days': 'Jours actifs',
  'Episodes listened': 'Épisodes écoutés',
  'Episodes finished': 'Épisodes terminés',
  '{percent}% of those started': '{percent} % de ceux commencés',
  'In progress': 'En cours',
  'Waiting to be resumed': 'À reprendre',
  '{count} show': '{count} émission',
  '{count} shows': '{count} émissions',
  'Nothing in this period': 'Rien sur cette période',
  'No plays in the last {period}. Pick a longer period above.':
      'Aucune lecture sur les {period}. Choisissez une période plus longue ci-dessus.',
  'No podcast listening in the last {period}. Pick a longer period above.':
      'Aucune écoute de podcast sur les {period}. Choisissez une période plus longue ci-dessus.',
  'Daily activity': 'Activité quotidienne',
  'Daily listening': 'Écoute quotidienne',
  'Minutes per day': 'Minutes par jour',
  'Time per show': 'Temps par émission',
  'Most listened shows': 'Émissions les plus écoutées',
  'Most listened episodes': 'Épisodes les plus écoutés',
  'Listening hours': 'Heures d’écoute',
  'Peak {hour}': 'Pic à {hour}',
  'Day of the week': 'Jour de la semaine',
  'Most: {day}': 'Le plus : {day}',
  'Last 12 months': '12 derniers mois',
  'Last 26 weeks': '26 dernières semaines',
  'Listening history': 'Historique d’écoute',
  'Most played songs': 'Titres les plus lus',
  'Top artists': 'Top artistes',
  'Top albums': 'Top albums',
  'Genres': 'Genres',
  'Recent plays': 'Lectures récentes',
  'Recently listened': 'Écoutés récemment',
  'No data yet.': 'Pas encore de données.',
};

/// Every French map, merged. Later maps win on a duplicate key.
final frenchStrings = <String, String>{
  ..._frenchBase,
  ...frSettings,
  ...frTv,
  ...frPages,
  ...frWidgetsA,
  ...frWidgetsB,
  ...frCore,
};
