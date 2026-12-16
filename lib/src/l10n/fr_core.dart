/// French strings for core, data, domain and provider code (outside the UI).
const frCore = <String, String>{
  // Android Auto / car / tray / notification channel
  'Up next': 'À suivre',
  'Sign in on your phone': 'Connectez-vous sur votre téléphone',
  'Open JellyBox to connect to your server':
      'Ouvrez JellyBox pour vous connecter à votre serveur',
  "JellyBox can't connect to your server":
      'JellyBox ne peut pas se connecter à votre serveur',
  'Downloads are still available': 'Les téléchargements restent disponibles',
  'Play all': 'Tout lire',
  'Load more…': 'Charger plus…',
  'Song': 'Titre',
  'Artist': 'Artiste',
  'Album': 'Album',
  'Shuffle on': 'Aléatoire activé',
  'Repeat': 'Répéter',
  'Repeat all': 'Tout répéter',
  'Repeat one': 'Répéter ce titre',
  'Like': 'Aimer',
  'Liked': 'Aimé',
  'Instant mix': 'Mix instantané',
  'Show JellyBox': 'Afficher JellyBox',
  'Quit JellyBox': 'Quitter JellyBox',
  'Audio playback': 'Lecture audio',
  "What's new": 'Nouveautés',

  // Sort labels
  'Album Artist': 'Artiste de l’album',
  'Date Added': 'Date d’ajout',
  'Recently Updated': 'Mis à jour récemment',
  'Date Liked': 'Date de l’ajout aux favoris',
  'Random': 'Aléatoire',
  'Rating': 'Note',

  // Item names
  'All libraries': 'Toutes les bibliothèques',
  'All music': 'Toute la musique',
  'All songs': 'Tous les titres',
  'Liked songs': 'Titres aimés',
  'On repeat': 'En boucle',
  'Unavailable track': 'Titre indisponible',

  // Metadata links
  'MusicBrainz release': 'Sortie MusicBrainz',
  'MusicBrainz release group': 'Groupe de sorties MusicBrainz',
  'MusicBrainz artist': 'Artiste MusicBrainz',
  'MusicBrainz track': 'Piste MusicBrainz',
  'MusicBrainz recording': 'Enregistrement MusicBrainz',
  'Discogs release': 'Sortie Discogs',
  'Discogs master': 'Master Discogs',
  'Discogs artist': 'Artiste Discogs',
  'TheAudioDB album': 'Album TheAudioDB',
  'TheAudioDB artist': 'Artiste TheAudioDB',

  // Scrobbling accounts
  'user token': 'jeton utilisateur',
  'API key': 'clé d’API',
  'Enter your {service} {token}': 'Saisissez votre {token} {service}',
  'Enter the address of your {service} server':
      'Saisissez l’adresse de votre serveur {service}',
  'Enter a valid {service} API URL': 'Saisissez une URL d’API {service} valide',
  '{address} is not a {service} server':
      '{address} n’est pas un serveur {service}',
  '{service} did not accept this {token}':
      '{service} n’a pas accepté ce {token}',
  'Could not reach {service}: {message}':
      'Impossible de joindre {service} : {message}',
  'Connecting failed: {error}': 'Échec de la connexion : {error}',
  '{service} rejected the saved {token}. Connect again with a new one.':
      '{service} a rejeté le {token} enregistré. Reconnectez-vous avec un nouveau.',
  'Enter your Last.fm API key and shared secret':
      'Saisissez votre clé d’API Last.fm et votre secret partagé',
  'Last.fm did not accept this API key and secret':
      'Last.fm n’a pas accepté cette clé d’API et ce secret',
  'Last.fm refused the request: {message}':
      'Last.fm a refusé la requête : {message}',
  'Could not reach Last.fm: {message}':
      'Impossible de joindre Last.fm : {message}',
  'Open Last.fm first to allow access':
      'Ouvrez d’abord Last.fm pour autoriser l’accès',
  'Last.fm has not allowed access yet. Finish in your browser, then press Done again.':
      'Last.fm n’a pas encore autorisé l’accès. Terminez dans votre navigateur, puis appuyez de nouveau sur Terminé.',
  'The Last.fm authorization expired. Start again.':
      'L’autorisation Last.fm a expiré. Recommencez.',
  'Last.fm refused the connection: {message}':
      'Last.fm a refusé la connexion : {message}',
  'Last.fm rejected the saved session. Connect again.':
      'Last.fm a rejeté la session enregistrée. Reconnectez-vous.',
  'fanart.tv rejected these keys': 'fanart.tv a rejeté ces clés',
  'Could not reach fanart.tv: {message}':
      'Impossible de joindre fanart.tv : {message}',
  'Enter the address of your Lidarr server':
      'Saisissez l’adresse de votre serveur Lidarr',
  'Enter the Lidarr API key': 'Saisissez la clé d’API Lidarr',
  'Could not reach Lidarr: {message}':
      'Impossible de joindre Lidarr : {message}',

  // Companion
  "Can't reach the companion. Check that it is running and the address is right.":
      'Impossible de joindre le companion. Vérifiez qu’il est lancé et que l’adresse est correcte.',
  'The companion answered with an error ({code}).':
      'Le companion a répondu par une erreur ({code}).',
  'The companion no longer knows this device. Pair it again.':
      'Le companion ne reconnaît plus cet appareil. Associez-le de nouveau.',
  'Enter the address of the companion': 'Saisissez l’adresse du companion',
  'This address does not answer like a JellyBox Companion.':
      'Cette adresse ne répond pas comme un JellyBox Companion.',
  'The code expired. Start again.': 'Le code a expiré. Recommencez.',
  'This is not a valid address.': 'Cette adresse n’est pas valide.',
  'Something answers here, but it is not a JellyBox Companion.':
      'Quelque chose répond ici, mais ce n’est pas un JellyBox Companion.',
  'Nothing answers at {url}.': 'Rien ne répond à l’adresse {url}.',

  // Casting
  '{device} did not take the whole queue, so this device sends it one song at a time. Playback may stop when the phone locks.':
      '{device} n’a pas accepté toute la file d’attente : cet appareil l’envoie donc titre par titre. La lecture peut s’arrêter quand le téléphone se verrouille.',
  '{device} is now playing something else — switched back to this device.':
      '{device} lit maintenant autre chose — retour à cet appareil.',
  'Unable to cast to {device} — switched back to this device.':
      'Impossible de diffuser vers {device} — retour à cet appareil.',
  'An error report was submitted and Alex will look into whether this device can be supported.':
      'Un rapport d’erreur a été envoyé et Alex examinera si cet appareil peut être pris en charge.',

  // Sign-in errors
  'Server is not accessible. Check the server URL and your connection.':
      'Le serveur est inaccessible. Vérifiez l’URL du serveur et votre connexion.',
  'Incorrect login or password': 'Identifiant ou mot de passe incorrect',
  "The server's security certificate is not trusted.":
      'Le certificat de sécurité du serveur n’est pas approuvé.',
  'Quick Connect is not available on this server.':
      'Quick Connect n’est pas disponible sur ce serveur.',
  'The Quick Connect code expired. Try again.':
      'Le code Quick Connect a expiré. Réessayez.',
  'This server is already added.': 'Ce serveur est déjà ajouté.',

  // Network errors
  'Bad response status: {code}': 'Statut de réponse incorrect : {code}',
  'Network request canceled': 'Requête réseau annulée',
  'Network connection error': 'Erreur de connexion réseau',
  'Network connection timeout': 'Délai de connexion réseau dépassé',
  'Unknown network error': 'Erreur réseau inconnue',
  'No connection to the server': 'Aucune connexion au serveur',
};
