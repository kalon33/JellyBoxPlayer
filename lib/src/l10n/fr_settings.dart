/// French text for the Settings screens. The key is the English text;
/// `{name}` placeholders are kept as they are.
const frSettings = <String, String>{
  'Automatic': 'Automatique',
  'Conversion format': 'Format de conversion',
  'Format your server converts downloaded and cached songs to. Opus sounds better than AAC or MP3 at the same bitrate. Streaming stays AAC on this device, at 1.5x the bitrate to make up for it.':
      'Format dans lequel votre serveur convertit les morceaux téléchargés et mis en cache. L’Opus sonne mieux que l’AAC ou le MP3 au même débit. Le streaming reste en AAC sur cet appareil, avec un débit multiplié par 1,5 pour compenser.',
  'Format your server converts songs to, for streaming and downloads. Opus sounds better than AAC or MP3 at the same bitrate. Songs that need to stay lossless are not affected.':
      'Format dans lequel votre serveur convertit les morceaux, pour le streaming et les téléchargements. L’Opus sonne mieux que l’AAC ou le MP3 au même débit. Les morceaux qui doivent rester sans perte ne sont pas concernés.',
  // Sections
  'General': 'Général',
  'Servers': 'Serveurs',
  'Connection': 'Connexion',
  'Interface': 'Interface',
  'Player': 'Lecteur',
  'Integrations': 'Intégrations',
  'About': 'À propos',
  'Closing the window, DLNA devices': 'Fermeture de la fenêtre, appareils DLNA',
  'DLNA devices': 'Appareils DLNA',
  'Accounts and addresses': 'Comptes et adresses',
  'Jellybox Link, streaming quality, cache, downloads':
      'Jellybox Link, qualité du streaming, cache, téléchargements',
  'Rows and pins on the home page': 'Rangées et épingles de la page d’accueil',
  'Start page, browse lists, colours':
      'Page de démarrage, listes de navigation, couleurs',
  'Landscape player and lyrics': 'Lecteur paysage et paroles',
  'Studio Mode and lyrics': 'Mode Studio et paroles',
  'Scrobbling, artwork, Lidarr, Companion':
      'Scrobbling, pochettes, Lidarr, Companion',
  'Email, app log, Discord, GitHub':
      'E-mail, journal de l’app, Discord, GitHub',
  'Privacy, changelog, version': 'Confidentialité, nouveautés, version',

  // General
  'Close': 'Fermer',
  'Hide to tray': 'Réduire dans la zone de notification',
  'Hide': 'Masquer',
  'Minimize': 'Réduire',
  'Window': 'Fenêtre',
  'On close': 'À la fermeture',
  'Casting': 'Diffusion',
  'Allow adding DLNA devices via direct URL':
      'Autoriser l’ajout d’appareils DLNA par URL directe',
  'Adds an option to the cast picker to add a DLNA device by its address, for networks where devices are not found automatically, such as Tailscale or another VPN.':
      'Ajoute une option au sélecteur de diffusion pour ajouter un appareil DLNA par son adresse, pour les réseaux où les appareils ne sont pas détectés automatiquement, comme Tailscale ou un autre VPN.',

  // Servers
  'Accounts': 'Comptes',
  'Enable multi-user usage': 'Activer l’usage multi-utilisateurs',
  'Login to last profile': 'Se connecter au dernier profil',
  "Who's listening?": 'Qui écoute ?',
  'Addresses': 'Adresses',
  'Libraries': 'Bibliothèques',
  'Show "All libraries" in library selector':
      'Afficher « Toutes les bibliothèques » dans le sélecteur de bibliothèque',
  'Allow multi-library selection':
      'Autoriser la sélection de plusieurs bibliothèques',
  'Log out of all servers': 'Se déconnecter de tous les serveurs',

  // Connection
  'Original': 'Original',
  'Off': 'Désactivé',
  'Never': 'Jamais',
  '1 minute': '1 minute',
  '5 minutes': '5 minutes',
  '15 minutes': '15 minutes',
  '30 minutes': '30 minutes',
  'Jellybox Link': 'Jellybox Link',
  'Hide continuity from cast selector':
      'Masquer la continuité dans le sélecteur de diffusion',
  "Continue the other device's queue here when the car connects":
      'Reprendre ici la file d’attente de l’autre appareil à la connexion à la voiture',
  'Network': 'Réseau',
  'Show offline mode toggle': 'Afficher le bouton du mode hors ligne',
  'Adds a button on the home page that stops all streaming, downloads and caching. Only downloaded songs play while it is on.':
      'Ajoute un bouton sur la page d’accueil qui arrête tout le streaming, les téléchargements et la mise en cache. Seuls les titres téléchargés sont lus tant qu’il est activé.',
  'Streaming quality on Wi-Fi': 'Qualité du streaming en Wi-Fi',
  'Streaming quality': 'Qualité du streaming',
  'Streaming quality on cellular': 'Qualité du streaming en données mobiles',
  'Songs above the limit are converted by your server. Changes apply from the next song.':
      'Les titres au-delà de la limite sont convertis par votre serveur. Les changements s’appliquent à partir du titre suivant.',
  'Cache': 'Cache',
  'Cache limit': 'Limite du cache',
  'Cache ahead': 'Cache anticipé',
  'Clear image cache': 'Vider le cache des images',
  'Downloads': 'Téléchargements',
  'Download quality': 'Qualité de téléchargement',
  'Songs above the limit are converted by your server before they are saved. Applies to new downloads only.':
      'Les titres au-delà de la limite sont convertis par votre serveur avant d’être enregistrés. Ne concerne que les nouveaux téléchargements.',
  'Update downloaded playlists on cellular':
      'Mettre à jour les playlists téléchargées en données mobiles',
  'Downloaded playlists follow your server: new songs are downloaded and removed songs are deleted. Otherwise this only happens on Wi-Fi.':
      'Les playlists téléchargées suivent votre serveur : les nouveaux titres sont téléchargés et les titres retirés sont supprimés. Sinon, cela n’a lieu qu’en Wi-Fi.',
  'Sync': 'Synchronisation',
  'Content update interval': 'Fréquence de mise à jour du contenu',
  'How often the home page refreshes and downloaded playlists check your server for changes.':
      'Fréquence d’actualisation de la page d’accueil et de vérification des modifications sur votre serveur pour les playlists téléchargées.',
  'Empty cache': 'Vider le cache',
  'Empty the cache?': 'Vider le cache ?',
  'Tracks cached ahead for offline playback will be deleted.':
      'Les titres mis en cache à l’avance pour la lecture hors ligne seront supprimés.',
  'No': 'Non',
  'Yes': 'Oui',
  'Cache emptied': 'Cache vidé',
  'Clear the image cache?': 'Vider le cache des images ?',
  'Artwork will be downloaded again from your server as you browse.':
      'Les pochettes seront de nouveau téléchargées depuis votre serveur au fil de votre navigation.',
  'Image cache cleared': 'Cache des images vidé',
  'Home page refreshed': 'Page d’accueil actualisée',
  'Refresh now': 'Actualiser maintenant',
  'Device name: {name}': 'Nom de l’appareil : {name}',
  'Rename this device': 'Renommer cet appareil',
  'Name of this device in the continuity device picker.':
      'Nom de cet appareil dans le sélecteur d’appareils de continuité.',

  // Download location
  'Internal storage': 'Stockage interne',
  'SD card': 'Carte SD',
  'SD card (missing)': 'Carte SD (absente)',
  'Download to': 'Télécharger vers',
  'You can change this only when you have no downloads.':
      'Vous ne pouvez modifier ceci que si vous n’avez aucun téléchargement.',
  '{free} free of {total}. {note}': '{free} libres sur {total}. {note}',
  'New downloads are saved to {name}':
      'Les nouveaux téléchargements sont enregistrés sur {name}',
  'Wait for the current downloads to finish first':
      'Attendez d’abord la fin des téléchargements en cours',
  'Remove your downloads first': 'Supprimez d’abord vos téléchargements',
  'Downloads can be saved to {name} only when there are no downloads on this device, including downloads from your other servers and accounts. Remove them, then change this setting.':
      'Les téléchargements ne peuvent être enregistrés sur {name} que s’il n’y a aucun téléchargement sur cet appareil, y compris ceux de vos autres serveurs et comptes. Supprimez-les, puis modifiez ce réglage.',

  // Home
  '14 days': '14 jours',
  'Infinite': 'Illimitée',
  'Rows': 'Rangées',
  'Disable auto-generated playlists':
      'Désactiver les playlists générées automatiquement',
  'Hide favourites': 'Masquer les favoris',
  'Hide recently played': 'Masquer les titres récemment écoutés',
  'Recent releases': 'Sorties récentes',
  'Hide recent releases': 'Masquer les sorties récentes',
  'Albums ordered by release year, so new music stays visible when older albums are added to the library.':
      'Albums classés par année de sortie, pour que les nouveautés restent visibles quand d’anciens albums sont ajoutés à la bibliothèque.',
  'Colour cards from cover art': 'Colorer les cartes d’après les pochettes',
  'Pins': 'Épingles',
  'Enable pins': 'Activer les épingles',
  'Pins longevity': 'Durée des épingles',
  'Auto expire pins to keep it always fresh.':
      'Les épingles expirent automatiquement pour garder l’accueil toujours à jour.',

  // Interface
  'Albums': 'Albums',
  'Songs': 'Titres',
  'Playlists': 'Playlists',
  'Cards': 'Cartes',
  'List': 'Liste',
  'Auto': 'Auto',
  'Enabled': 'Activé',
  'Disabled': 'Désactivé',
  'None': 'Aucune',
  'Minimal': 'Minimale',
  'Normal': 'Normale',
  'Hard edges': 'Bords nets',
  'Floating': 'Flottant',
  'Infinite floating': 'Flottant sans limites',
  'Navigation': 'Navigation',
  'Default start page': 'Page de démarrage par défaut',
  'Default browse tab': 'Onglet de navigation par défaut',
  'Show A–Z index on browse lists sorted by name':
      'Afficher l’index A–Z sur les listes triées par nom',
  'Browse tabs': 'Onglets de navigation',
  'Enable {tab} tab': 'Activer l’onglet {tab}',
  'Artist page': 'Page d’artiste',
  'Hide popular songs and newest release':
      'Masquer les titres populaires et la dernière sortie',
  'Show albums as': 'Afficher les albums en',
  'Look': 'Apparence',
  'Colour theme': 'Thème de couleur',
  'App font': 'Police de l’app',
  'Sidebar and player': 'Barre latérale et lecteur',
  'Corner rounding': 'Arrondi des angles',
  'Shadow': 'Ombre',
  'Make panels semi-transparent': 'Rendre les panneaux semi-transparents',
  'Match button colours to the current track':
      'Accorder la couleur des boutons au titre en cours',
  'Enable halo effect for currently playing media':
      'Activer l’effet de halo pour le média en cours de lecture',
  'Hide song ratings': 'Masquer les notes des titres',
  'Holiday touches (snow, Santa hat, snowman, greetings)':
      'Touches festives (neige, bonnet de Noël, bonhomme de neige, vœux)',
  'Tint album pages with cover art colours':
      'Teinter les pages d’album aux couleurs de la pochette',
  'Live cover art': 'Pochettes animées',
  'Show on album page': 'Afficher sur la page d’album',
  'Show on Playing now': 'Afficher dans Lecture en cours',
  'Show in landscape mode': 'Afficher en mode paysage',
  'Show 1 hidden live cover': 'Afficher 1 pochette animée masquée',
  'Show {count} hidden live covers':
      'Afficher {count} pochettes animées masquées',
  'TV': 'TV',
  'TV mode': 'Mode TV',
  'Auto turns it on in Plasma Bigscreen. Restart JellyBox to apply.':
      'Auto l’active dans Plasma Bigscreen. Redémarrez JellyBox pour appliquer.',
  'Oxblood': 'Sang-de-bœuf',
  'Midnight Brass': 'Laiton de minuit',
  'Champagne': 'Champagne',
  'Racing Green': 'Vert anglais',
  'Copper Noir': 'Cuivre noir',
  'Plum Velvet': 'Velours prune',
  'Ink & Ice': 'Encre et glace',
  'Classic Blue': 'Bleu classique',

  // About
  'Privacy': 'Confidentialité',
  'Opt out of analytics and crash reports':
      'Refuser les statistiques d’usage et les rapports de plantage',
  'Jellybox counts app launches and sends crash reports to help fix bugs. Nothing about your library or listening is collected.':
      'Jellybox compte les lancements de l’app et envoie des rapports de plantage pour aider à corriger les bogues. Aucune donnée sur votre bibliothèque ou vos écoutes n’est collectée.',
  'App': 'App',
  'Changelog': 'Nouveautés',
  'Palette settings': 'Réglages de la palette',
  'Queue cache': 'Cache de la file d’attente',
  'Version {version}': 'Version {version}',
  'Version {version} ({build})': 'Version {version} ({build})',

  // Integrations
  'Share what I am listening to on Discord':
      'Partager ce que j’écoute sur Discord',
  'Show album covers on Discord': 'Afficher les pochettes d’album sur Discord',
  'Covers are looked up on MusicBrainz by album and artist, so they can differ from the artwork on your server.':
      'Les pochettes sont recherchées sur MusicBrainz par album et artiste ; elles peuvent donc différer de celles de votre serveur.',
  'Show fanart.tv backgrounds on artist pages':
      'Afficher les fonds fanart.tv sur les pages d’artiste',
  'Hide "Add to Lidarr"': 'Masquer « Ajouter à Lidarr »',
  'Discover': 'Découvrir',
  'Discover music on {name}': 'Découvrir de la musique sur {name}',

  // Player
  'While charging': 'Pendant la charge',
  'Always': 'Toujours',
  'Per song': 'Par titre',
  'Per album': 'Par album',
  'Slow': 'Lente',
  'Medium': 'Moyenne',
  'Fast': 'Rapide',
  'Aurora': 'Aurore',
  'Fluid': 'Fluide',
  'Right side': 'Côté droit',
  'Left side': 'Côté gauche',
  'Separate page': 'Page séparée',
  'Left': 'Gauche',
  'Middle': 'Centre',
  'Right': 'Droite',
  'Hard': 'Forte',
  'Playback': 'Lecture',
  'Infinite playback': 'Lecture infinie',
  'When the queue is about to end, adds songs similar to what you have been playing. Paused while repeat is on.':
      'Quand la file d’attente touche à sa fin, ajoute des titres similaires à ceux que vous écoutiez. Suspendu lorsque la répétition est activée.',
  'Volume normalization': 'Normalisation du volume',
  'Turns loud songs down so everything plays at a similar volume. Uses the loudness your server measured: Jellyfin 10.9 or newer, or ReplayGain tags on Navidrome. Per album keeps the volume differences inside an album. This device only, not when casting.':
      'Baisse le volume des titres forts pour que tout soit lu à un volume similaire. Utilise le niveau sonore mesuré par votre serveur : Jellyfin 10.9 ou plus récent, ou balises ReplayGain sur Navidrome. « Par album » conserve les écarts de volume au sein d’un album. Uniquement sur cet appareil, pas lors de la diffusion.',
  'Landscape player': 'Lecteur paysage',
  'Keep the screen on': 'Garder l’écran allumé',
  'Animation speed': 'Vitesse d’animation',
  'Studio Mode': 'Mode Studio',
  'Make player full screen when Studio Mode enabled':
      'Passer le lecteur en plein écran quand le mode Studio est activé',
  'Use video covers when available':
      'Utiliser les pochettes vidéo lorsqu’elles sont disponibles',
  'Always show controls': 'Toujours afficher les commandes',
  'Show cover art over video background':
      'Afficher la pochette sur le fond vidéo',
  'Remember lyrics mode': 'Mémoriser le mode paroles',
  'Background': 'Arrière-plan',
  'Show lyrics': 'Afficher les paroles',
  'Applies while Studio Mode is open.':
      'S’applique tant que le mode Studio est ouvert.',
  'Lyrics': 'Paroles',
  'Lyrics text alignment': 'Alignement du texte des paroles',
  'Lyrics text size': 'Taille du texte des paroles',
  'Blur of other lines': 'Flou des autres lignes',
  'Find missing lyrics on LRCLIB': 'Chercher les paroles manquantes sur LRCLIB',
  'When your server has no lyrics for a song, looks them up on lrclib.net, a free public lyrics library.':
      'Quand votre serveur n’a pas de paroles pour un titre, les recherche sur lrclib.net, une bibliothèque de paroles publique et gratuite.',

  // Support
  'Questions, problems or ideas? Get in touch. Please try to report as much details as possible - that will help me to identify issue and help you with resolving it.':
      'Des questions, des problèmes ou des idées ? Contactez-moi. Essayez de donner autant de détails que possible : cela m’aidera à identifier le problème et à le résoudre avec vous.',
  'Email me': 'M’écrire un e-mail',
  'Send the app log': 'Envoyer le journal de l’app',
  'Show the app log': 'Afficher le journal de l’app',
  'A record of playback, connections and errors from the last days. Attach it when reporting a problem. It contains your server addresses and song titles.':
      'Un historique de la lecture, des connexions et des erreurs des derniers jours. Joignez-le lorsque vous signalez un problème. Il contient les adresses de vos serveurs et les titres des morceaux.',
  'Join Discord': 'Rejoindre Discord',
  'Chat with the me (Alex, the developer) and other users':
      'Discutez avec moi (Alex, le développeur) et d’autres utilisateurs',
  'Create a GitHub issue': 'Créer un ticket GitHub',
  'Report a bug or request a feature':
      'Signaler un bogue ou demander une fonctionnalité',
  'Donate': 'Faire un don',
  'This will help me to buy new devices to develop for and test on':
      'Cela m’aidera à acheter de nouveaux appareils pour développer et tester',
  'There is no log yet': 'Il n’y a pas encore de journal',
  'Always show Podcasts': 'Toujours afficher les podcasts',
  'Shows the Podcasts tab even when the server has no podcast support. '
          'Feeds are then kept on this device.':
      "Affiche l'onglet Podcasts même si le serveur ne gère pas les podcasts. "
      "Les flux sont alors conservés sur cet appareil.",
  'Description': 'Description',
};
