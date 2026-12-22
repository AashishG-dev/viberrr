// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get onboardingTitle => 'Bienvenue sur Viberrr';

  @override
  String get onboardingSubtitle => 'Choisissez votre langue et votre rÃ©gion.';

  @override
  String get continueButton => 'Continuer';

  @override
  String get navHome => 'Accueil';

  @override
  String get navLibrary => 'BibliothÃ¨que';

  @override
  String get navSearch => 'Rechercher';

  @override
  String get navLocal => 'Sur l\'appareil';

  @override
  String get navOffline => 'Hors connexion';

  @override
  String get playerEnjoyingFrom => 'Lecture depuis';

  @override
  String get playerPlayWithMix => 'Lire avec le mix automatique';

  @override
  String get playerPlayNext => 'Lire ensuite';

  @override
  String get playerAddToQueue => 'Ajouter Ã  la file d\'attente';

  @override
  String get playerAddToFavorites => 'Ajouter aux favoris';

  @override
  String get playerNoLyricsFound => 'Aucune parole trouvÃ©e';

  @override
  String get playerLyricsNoPlugin =>
      'Aucun fournisseur de paroles configurÃ©. AccÃ©dez Ã  ParamÃ¨tres â†’ Extensions pour en installer un.';

  @override
  String get localMusicTitle => 'Sur l\'appareil';

  @override
  String get localMusicGrantPermission => 'Autoriser l\'accÃ¨s';

  @override
  String get localMusicStorageAccessRequired => 'AccÃ¨s au stockage requis';

  @override
  String get localMusicStorageAccessDesc =>
      'Autorisez l\'accÃ¨s pour rechercher et lire les fichiers audio de votre appareil.';

  @override
  String get localMusicAddFolder => 'Ajouter un dossier de musique';

  @override
  String get localMusicScanNow => 'Analyser maintenant';

  @override
  String localMusicScanFailed(String message) {
    return 'Ã‰chec de l\'analyse : $message';
  }

  @override
  String get localMusicScanning =>
      'Recherche des fichiers audio sur l\'appareilâ€¦';

  @override
  String get localMusicShuffle => 'Lecture alÃ©atoire';

  @override
  String get localMusicPlayAll => 'Tout lire';

  @override
  String get localMusicSearchHint =>
      'Rechercher de la musique sur l\'appareilâ€¦';

  @override
  String get localMusicRescanDevice => 'Analyser Ã  nouveau l\'appareil';

  @override
  String get buttonCancel => 'Annuler';

  @override
  String get buttonDelete => 'Supprimer';

  @override
  String get buttonOk => 'OK';

  @override
  String get buttonUpdate => 'Mettre Ã  jour';

  @override
  String get buttonDownload => 'TÃ©lÃ©charger';

  @override
  String get buttonLater => 'Plus tard';

  @override
  String get buttonInfo => 'Informations';

  @override
  String get buttonMore => 'Plus';

  @override
  String get dialogDeleteTrack => 'Supprimer le titre';

  @override
  String dialogDeleteTrackMessage(String title) {
    return 'Supprimer Â« $title Â» de votre appareil ? Cette action est irrÃ©versible.';
  }

  @override
  String get dialogDeleteTrackLinkedPlaylists =>
      'Ce titre sera Ã©galement retirÃ© de :';

  @override
  String get dialogDontAskAgain => 'Ne plus demander';

  @override
  String get dialogUpdateAvailable => 'Mise Ã  jour disponible';

  @override
  String get dialogUpdateNow => 'Mettre Ã  jour maintenant';

  @override
  String get dialogDownloadPlaylist => 'TÃ©lÃ©charger la playlist';

  @override
  String dialogDownloadPlaylistMessage(int count, String title) {
    return 'TÃ©lÃ©charger les morceaux de Â« $title Â» ? Total : $count. Ils seront ajoutÃ©s Ã  la file de tÃ©lÃ©chargement.';
  }

  @override
  String get dialogDownloadAll => 'Tout tÃ©lÃ©charger';

  @override
  String get playlistEdit => 'Modifier la playlist';

  @override
  String get playlistShareFile => 'Partager le fichier';

  @override
  String get playlistExportFile => 'Exporter le fichier';

  @override
  String get playlistPlay => 'Lire';

  @override
  String get playlistAddToQueue => 'Ajouter la playlist Ã  la file d\'attente';

  @override
  String get playlistShare => 'Partager la playlist';

  @override
  String get playlistDelete => 'Supprimer la playlist';

  @override
  String get playlistEmptyState => 'Aucun morceau pour le moment';

  @override
  String get playlistAvailableOffline => 'Disponible hors connexion';

  @override
  String get playlistShuffle => 'Lecture alÃ©atoire';

  @override
  String get playlistNoMatchSearch =>
      'Aucune playlist ne correspond Ã  votre recherche';

  @override
  String get playlistCreateNew => 'CrÃ©er une playlist';

  @override
  String get playlistCreateFirstOne =>
      'Vous n\'avez pas encore de playlist. CrÃ©ez-en une pour commencer.';

  @override
  String get addToPlaylistNoSongSelected => 'Aucun morceau sÃ©lectionnÃ©';

  @override
  String get createPlaylistDialogBarrierLabel =>
      'FenÃªtre de crÃ©ation de playlist';

  @override
  String get createPlaylistDialogNameHint => 'Musiques d\'Ã©tÃ©';

  @override
  String get createPlaylistDialogCreate => 'CrÃ©er';

  @override
  String playlistSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count morceaux',
      one: '$count morceau',
    );
    return '$_temp0';
  }

  @override
  String playlistRemovedTrack(String title, String playlist) {
    return '$title retirÃ© de $playlist';
  }

  @override
  String get playlistFailedToLoad => 'Impossible de charger la playlist';

  @override
  String get settingsTitle => 'ParamÃ¨tres';

  @override
  String get settingsPlugins => 'Extensions';

  @override
  String get settingsPluginsSubtitle =>
      'Installez, activez et gÃ©rez les extensions.';

  @override
  String get settingsDownloads => 'TÃ©lÃ©chargements';

  @override
  String get settingsDownloadsSubtitle =>
      'Dossier de tÃ©lÃ©chargement, qualitÃ© audio et autres options';

  @override
  String get settingsLocalTracks => 'Titres sur l\'appareil';

  @override
  String get settingsLocalTracksSubtitle =>
      'Analyse des fichiers, dossiers et analyse automatique';

  @override
  String get settingsPlayer => 'ParamÃ¨tres de lecture';

  @override
  String get settingsPlayerSubtitle =>
      'QualitÃ© audio, lecture automatique et autres options';

  @override
  String get settingsPluginDefaults => 'Extensions par dÃ©faut';

  @override
  String get settingsPluginDefaultsSubtitle =>
      'Source de DÃ©couvrir et prioritÃ© des rÃ©solveurs';

  @override
  String get settingsUIElements => 'Interface et services';

  @override
  String get settingsUIElementsSubtitle =>
      'DÃ©filement automatique et rÃ©glages de l\'interface';

  @override
  String get settingsLastFM => 'ParamÃ¨tres Last.fm';

  @override
  String get settingsLastFMSubtitle =>
      'ClÃ©s API et envoi de l\'historique d\'Ã©coute';

  @override
  String get settingsStorage => 'Stockage';

  @override
  String get settingsStorageSubtitle =>
      'Sauvegarde, cache, historique et restauration';

  @override
  String get settingsLanguageCountry => 'Langue et pays';

  @override
  String get settingsLanguageCountrySubtitle =>
      'Choisissez votre langue et votre pays.';

  @override
  String get settingsAbout => 'Ã€ propos';

  @override
  String get settingsAboutSubtitle =>
      'Informations sur l\'application, la version et le dÃ©veloppeur';

  @override
  String get settingsScanning => 'Analyse des fichiers';

  @override
  String get settingsMusicFolders => 'Dossiers de musique';

  @override
  String get settingsQuality => 'QualitÃ©';

  @override
  String get settingsHistory => 'Historique';

  @override
  String get settingsBackupRestore => 'Sauvegarde et restauration';

  @override
  String get settingsAutomatic => 'Automatique';

  @override
  String get settingsDangerZone => 'RÃ©initialisation des donnÃ©es';

  @override
  String get settingsScrobbling => 'Envoi de l\'historique d\'Ã©coute';

  @override
  String get settingsAuthentication => 'Authentification';

  @override
  String get settingsHomeScreen => 'Ã‰cran d\'accueil';

  @override
  String get settingsChartVisibility => 'VisibilitÃ© des classements';

  @override
  String get dialogAddingToDownloadQueue => 'Ajout Ã  la file de tÃ©lÃ©chargement';

  @override
  String get emptyNoInternet => 'Aucune connexion Internet';

  @override
  String get emptyNoContentPlugin =>
      'Aucun rÃ©solveur de contenu actif. Activez-en un dans le gestionnaire d\'extensions.';

  @override
  String get emptyRefreshingSource =>
      'Actualisation de la source de DÃ©couvrirâ€¦ La source prÃ©cÃ©dente n\'est plus disponible.';

  @override
  String get emptyNoTracks => 'Aucun titre disponible';

  @override
  String get emptyNoResults => 'Aucune correspondance trouvÃ©e';

  @override
  String snackbarDeletedTrack(String title) {
    return 'Â« $title Â» supprimÃ©';
  }

  @override
  String snackbarDeleteFailed(String title) {
    return 'Impossible de supprimer Â« $title Â»';
  }

  @override
  String get snackbarAddedToNextQueue => 'AjoutÃ© pour Ãªtre lu ensuite';

  @override
  String get snackbarAddedToQueue => 'AjoutÃ© Ã  la file d\'attente';

  @override
  String snackbarAddedToLiked(String title) {
    return '$title ajoutÃ© aux favoris';
  }

  @override
  String snackbarNowPlaying(String name) {
    return 'Lecture de $name';
  }

  @override
  String snackbarPlaylistAddedToQueue(String name) {
    return '$name ajoutÃ© Ã  la file d\'attente';
  }

  @override
  String get snackbarPlaylistUpdated => 'Playlist mise Ã  jour';

  @override
  String get snackbarLinkCopied => 'Lien copiÃ©';

  @override
  String get snackbarCouldNotOpenLink => 'Impossible d\'ouvrir le lien';

  @override
  String snackbarSongsAddedToQueue(int count) {
    return 'Morceaux ajoutÃ©s Ã  la file de tÃ©lÃ©chargement : $count';
  }

  @override
  String get searchHintExplore => 'Que souhaitez-vous Ã©couter ?';

  @override
  String get searchHintLibrary => 'Rechercher dans la bibliothÃ¨queâ€¦';

  @override
  String get searchHintPlaylists => 'Rechercher des playlistsâ€¦';

  @override
  String get searchStartTyping => 'Saisissez du texte pour rechercher';

  @override
  String get searchNoSuggestions => 'Aucune suggestion trouvÃ©e';

  @override
  String get searchNoResults =>
      'Aucun rÃ©sultat trouvÃ©.\nEssayez un autre terme ou une autre source.';

  @override
  String get searchFailed => 'Ã‰chec de la recherche';

  @override
  String get searchDiscover => 'DÃ©couvrez de nouveaux morceaux';

  @override
  String get searchSources => 'Sources';

  @override
  String get searchNoPlugins => 'Aucune extension installÃ©e';

  @override
  String get searchTracks => 'Titres';

  @override
  String get searchAlbums => 'Albums';

  @override
  String get searchArtists => 'Artistes';

  @override
  String get searchPlaylists => 'Playlists';

  @override
  String get exploreDiscover => 'DÃ©couvrir';

  @override
  String get exploreRecently => 'Ã‰coutes rÃ©centes';

  @override
  String get exploreLastFmPicks => 'SÃ©lection Last.fm';

  @override
  String get exploreFailedToLoad =>
      'Impossible de charger les rubriques de l\'accueil.';

  @override
  String get libraryTitle => 'BibliothÃ¨que';

  @override
  String get libraryEmptyState =>
      'Votre bibliothÃ¨que est vide. Ajoutez des morceaux et des playlists pour commencer.';

  @override
  String libraryIn(String playlistName) {
    return 'dans $playlistName';
  }

  @override
  String get menuAddToPlaylist => 'Ajouter Ã  une playlist';

  @override
  String get menuSmartReplace => 'Remplacer par un titre Ã©quivalent';

  @override
  String get menuShare => 'Partager';

  @override
  String get menuAvailableOffline => 'Disponible hors connexion';

  @override
  String get menuDownload => 'TÃ©lÃ©charger';

  @override
  String get menuOpenOriginalLink => 'Ouvrir le lien d\'origine';

  @override
  String get menuDeleteTrack => 'Supprimer';

  @override
  String get tooltipRemoveFromLibrary => 'Retirer de la bibliothÃ¨que';

  @override
  String get tooltipSaveToLibrary => 'Enregistrer dans la bibliothÃ¨que';

  @override
  String get tooltipOpenOriginalLink => 'Ouvrir le lien d\'origine';

  @override
  String get tooltipAvailableOffline => 'Disponible hors connexion';

  @override
  String get tooltipMoreOptions => 'Plus d\'options';

  @override
  String get appuiTitle => 'Interface et services';

  @override
  String get appuiAutoSlideCharts => 'Faire dÃ©filer les classements';

  @override
  String get appuiAutoSlideChartsSubtitle =>
      'Faire dÃ©filer automatiquement les classements sur l\'accueil.';

  @override
  String get appuiLastFmPicksSubtitle =>
      'Afficher les suggestions Last.fm. Une connexion au compte et un redÃ©marrage sont nÃ©cessaires.';

  @override
  String get appuiNoChartsAvailable =>
      'Aucun classement disponible. Activez une extension de classements.';

  @override
  String get appuiLoginToLastFm => 'Connectez-vous d\'abord Ã  Last.fm.';

  @override
  String get appuiShowInCarousel => 'Afficher dans le carrousel de l\'accueil.';

  @override
  String get countrySettingTitle => 'Pays et langue';

  @override
  String get countrySettingAutoDetect => 'DÃ©tecter le pays automatiquement';

  @override
  String get countrySettingAutoDetectSubtitle =>
      'DÃ©tecter automatiquement votre pays Ã  l\'ouverture de l\'application.';

  @override
  String get countrySettingCountryLabel => 'Pays';

  @override
  String get countrySettingLanguageLabel => 'Langue';

  @override
  String get countrySettingSystemDefault => 'Langue du systÃ¨me';

  @override
  String get downloadSettingTitle => 'TÃ©lÃ©chargements';

  @override
  String get downloadSettingQuality => 'QualitÃ© des tÃ©lÃ©chargements';

  @override
  String get downloadSettingQualitySubtitle =>
      'QualitÃ© audio souhaitÃ©e pour tous les titres tÃ©lÃ©chargÃ©s.';

  @override
  String get downloadSettingFolder => 'Dossier de tÃ©lÃ©chargement';

  @override
  String get downloadSettingResetFolder =>
      'RÃ©tablir le dossier de tÃ©lÃ©chargement';

  @override
  String get downloadSettingResetFolderSubtitle =>
      'RÃ©tablir l\'emplacement de tÃ©lÃ©chargement par dÃ©faut.';

  @override
  String get lastfmTitle => 'Last.fm';

  @override
  String get lastfmScrobbleTracks => 'Envoyer l\'historique d\'Ã©coute';

  @override
  String get lastfmScrobbleTracksSubtitle =>
      'Envoyer les titres Ã©coutÃ©s Ã  votre profil Last.fm.';

  @override
  String get lastfmAuthFirst => 'Autorisez d\'abord l\'accÃ¨s Ã  l\'API Last.fm.';

  @override
  String get lastfmAuthenticatedAs => 'ConnectÃ© en tant que';

  @override
  String get lastfmAuthFailed => 'Ã‰chec de l\'authentification :';

  @override
  String get lastfmNotAuthenticated => 'Non authentifiÃ©';

  @override
  String get lastfmSteps =>
      'Ã‰tapes d\'authentification :\n1. CrÃ©ez un compte ou connectez-vous sur last.fm.\n2. GÃ©nÃ©rez une clÃ© API sur last.fm/api/account/create.\n3. Saisissez la clÃ© API et la clÃ© secrÃ¨te ci-dessous.\n4. Appuyez sur Â« 1. Autoriser l\'accÃ¨s Â» et validez dans le navigateur.\n5. Appuyez sur Â« 2. Obtenir et enregistrer la clÃ© de session Â».';

  @override
  String get lastfmApiKey => 'ClÃ© API';

  @override
  String get lastfmApiSecret => 'ClÃ© secrÃ¨te API';

  @override
  String get lastfmStartAuth => '1. Autoriser l\'accÃ¨s';

  @override
  String get lastfmGetSession => '2. Obtenir et enregistrer la clÃ© de session';

  @override
  String get lastfmRemoveKeys => 'Supprimer les clÃ©s';

  @override
  String get lastfmStartAuthFirst =>
      'Lancez d\'abord l\'autorisation, puis validez dans le navigateur.';

  @override
  String get localSettingTitle => 'Titres sur l\'appareil';

  @override
  String get localSettingAutoScan => 'Analyser au dÃ©marrage';

  @override
  String get localSettingAutoScanSubtitle =>
      'Rechercher automatiquement les nouveaux titres sur l\'appareil au dÃ©marrage.';

  @override
  String get localSettingLastScan => 'DerniÃ¨re analyse';

  @override
  String get localSettingNeverScanned => 'Jamais';

  @override
  String get localSettingScanInProgress => 'Analyse en coursâ€¦';

  @override
  String get localSettingScanNowSubtitle =>
      'Lancer une analyse complÃ¨te de la bibliothÃ¨que.';

  @override
  String get localSettingNoFolders =>
      'Aucun dossier ajoutÃ©. Ajoutez-en un pour rechercher des morceaux.';

  @override
  String get localSettingAddFolder => 'Ajouter un dossier';

  @override
  String get playerSettingTitle => 'ParamÃ¨tres de lecture';

  @override
  String get playerSettingStreamingHeader => 'Audio en ligne';

  @override
  String get playerSettingStreamQuality => 'QualitÃ© audio en ligne';

  @override
  String get playerSettingStreamQualitySubtitle =>
      'DÃ©bit audio utilisÃ© pour la lecture en ligne.';

  @override
  String get playerSettingQualityLow => 'Faible';

  @override
  String get playerSettingQualityMedium => 'Moyenne';

  @override
  String get playerSettingQualityHigh => 'Ã‰levÃ©e';

  @override
  String get playerSettingPlaybackHeader => 'Lecture';

  @override
  String get playerSettingAutoPlay => 'Lecture automatique';

  @override
  String get playerSettingAutoPlaySubtitle =>
      'Ajouter des morceaux similaires Ã  la fin de la file d\'attente.';

  @override
  String get playerSettingAutoFallback => 'Utiliser une source de secours';

  @override
  String get playerSettingAutoFallbackSubtitle =>
      'Si une extension manque ou ne fournit aucun flux audio, essayer un rÃ©solveur compatible uniquement pour la lecture.';

  @override
  String get playerSettingCrossfade => 'Fondu enchaÃ®nÃ©';

  @override
  String get playerSettingCrossfadeOff => 'DÃ©sactivÃ©';

  @override
  String get playerSettingCrossfadeInstant =>
      'Passage immÃ©diat d\'un titre Ã  l\'autre';

  @override
  String playerSettingCrossfadeBlend(int seconds) {
    return 'Fondu de $seconds s entre les titres';
  }

  @override
  String get playerSettingEqualizer => 'Ã‰galiseur';

  @override
  String get playerSettingEqualizerActive => 'Actif';

  @override
  String playerSettingEqualizerActivePreset(String preset) {
    return 'ActivÃ© â€” $preset';
  }

  @override
  String get playerSettingEqualizerSubtitle =>
      'Ã‰galiseur paramÃ©trique Ã  10 bandes via FFmpeg.';

  @override
  String get pluginDefaultsTitle => 'Extensions par dÃ©faut';

  @override
  String get pluginDefaultsDiscoverHeader => 'Source de DÃ©couvrir';

  @override
  String get pluginDefaultsNoResolver =>
      'Aucun rÃ©solveur de contenu actif. Activez une extension pour choisir la source de DÃ©couvrir.';

  @override
  String get pluginDefaultsAutomaticSubtitle =>
      'Utiliser le premier rÃ©solveur de contenu disponible.';

  @override
  String get pluginDefaultsPriorityHeader => 'PrioritÃ© des rÃ©solveurs';

  @override
  String get pluginDefaultsNoPriority =>
      'Aucun rÃ©solveur de contenu actif. L\'ordre de prioritÃ© apparaÃ®tra ici une fois les extensions activÃ©es.';

  @override
  String get pluginDefaultsPriorityDesc =>
      'Faites glisser pour rÃ©organiser. Les rÃ©solveurs prioritaires sont essayÃ©s en premier pour trouver une version lisible des titres des classements ou des titres importÃ©s.';

  @override
  String get pluginDefaultsLyricsHeader => 'PrioritÃ© des paroles';

  @override
  String get pluginDefaultsLyricsNone => 'Aucun fournisseur de paroles actif.';

  @override
  String get pluginDefaultsLyricsDesc =>
      'Faites glisser pour rÃ©organiser les fournisseurs de paroles. Le premier est essayÃ© en prioritÃ©.';

  @override
  String get pluginDefaultsSuggestionsHeader => 'Suggestions de recherche';

  @override
  String get pluginDefaultsSuggestionsNone =>
      'Aucun fournisseur de suggestions actif.';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlyTitle => 'Aucun';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlySubtitle =>
      'Utiliser uniquement l\'historique de recherche.';

  @override
  String get storageSettingTitle => 'Stockage';

  @override
  String get storageClearHistoryEvery => 'Effacer l\'historique tous les';

  @override
  String get storageClearHistorySubtitle =>
      'Effacer l\'historique d\'Ã©coute aprÃ¨s la durÃ©e choisie.';

  @override
  String storageDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String storageBackupCreatedAt(String path) {
    return 'Sauvegarde enregistrÃ©e dans $path';
  }

  @override
  String storageBackupShareFailed(String error) {
    return 'Impossible de partager la sauvegarde : $error';
  }

  @override
  String get storageRestoreBackup => 'Restaurer une sauvegarde';

  @override
  String get storageRestoreBackupSubtitle =>
      'Restaurer vos paramÃ¨tres et vos donnÃ©es Ã  partir d\'un fichier de sauvegarde.';

  @override
  String get storageAutoBackup => 'Sauvegarde automatique';

  @override
  String get storageAutoLyrics => 'Enregistrer les paroles automatiquement';

  @override
  String get storageAutoLyricsSubtitle =>
      'Enregistrer automatiquement les paroles pendant la lecture.';

  @override
  String get storageResetApp => 'RÃ©initialiser Viberrr';

  @override
  String get storageResetConfirmTitle => 'Confirmer la rÃ©initialisation';

  @override
  String get storageResetButton => 'RÃ©initialiser';

  @override
  String get storageRestoreOptionsTitle => 'Options de restauration';

  @override
  String get storageRestoreContinue => 'Continuer';

  @override
  String get storageRestoreConfirmTitle => 'Confirmer la restauration';

  @override
  String get storageRestoreYes => 'Oui, restaurer';

  @override
  String get storageRestoring =>
      'Restauration des donnÃ©es sÃ©lectionnÃ©esâ€¦\nVeuillez patienter jusqu\'Ã  la fin de l\'opÃ©ration.';

  @override
  String get storageRestoreFailedTitle => 'Ã‰chec de la restauration';

  @override
  String get updateSettingTitle => 'Mises Ã  jour';

  @override
  String get updateCheckForUpdates => 'Rechercher des mises Ã  jour';

  @override
  String get updateCheckSubtitle =>
      'VÃ©rifier si une nouvelle version de Viberrr est disponible.';

  @override
  String get updateAutoNotify => 'Signaler les mises Ã  jour';

  @override
  String get updateAutoNotifySubtitle =>
      'Recevoir une notification des mises Ã  jour disponibles au dÃ©marrage.';

  @override
  String get updateCheckTitle => 'Rechercher des mises Ã  jour';

  @override
  String get updateUpToDate => 'Viberrr est Ã  jour';

  @override
  String get updateViewPreRelease => 'Voir la derniÃ¨re prÃ©version';

  @override
  String updateCurrentVersion(String curr, String build) {
    return 'Version actuelle : $curr + $build';
  }

  @override
  String get updateNewVersionAvailable =>
      'Une nouvelle version de Viberrr est disponible';

  @override
  String updateVersion(String ver, String build) {
    return 'Version : $ver+$build';
  }

  @override
  String get updateDownloadNow => 'TÃ©lÃ©charger maintenant';

  @override
  String get updateChecking => 'Recherche de mises Ã  jourâ€¦';

  @override
  String get timerTitle => 'Minuterie de sommeil';

  @override
  String get timerInterludeMessage => 'La lecture s\'arrÃªtera dans :';

  @override
  String get timerHours => 'Heures';

  @override
  String get timerMinutes => 'Minutes';

  @override
  String get timerSeconds => 'Secondes';

  @override
  String get timerStop => 'ArrÃªter la minuterie';

  @override
  String get timerFinishedMessage =>
      'La minuterie de sommeil a arrÃªtÃ© la lecture.';

  @override
  String get timerGotIt => 'Compris';

  @override
  String get timerSetTimeError => 'Choisissez une durÃ©e';

  @override
  String get timerStart => 'DÃ©marrer la minuterie';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get recentsTitle => 'Historique';

  @override
  String playlistByCreator(String creator) {
    return 'par $creator';
  }

  @override
  String get playlistYou => 'Vous';

  @override
  String get pluginManagerTitle => 'Extensions';

  @override
  String get pluginManagerEmpty =>
      'Aucune extension installÃ©e.\nAppuyez sur + pour ajouter un fichier .bex.';

  @override
  String get pluginManagerFilterAll => 'Toutes';

  @override
  String get pluginManagerFilterContent => 'RÃ©solveurs de contenu';

  @override
  String get pluginManagerFilterCharts => 'Fournisseurs de classements';

  @override
  String get pluginManagerFilterLyrics => 'Fournisseurs de paroles';

  @override
  String get pluginManagerFilterSuggestions => 'Fournisseurs de suggestions';

  @override
  String get pluginManagerFilterImporters => 'Importateurs de contenu';

  @override
  String get pluginManagerTooltipRefresh => 'Actualiser';

  @override
  String get pluginManagerTooltipInstall => 'Installer une extension';

  @override
  String get pluginManagerNoMatch =>
      'Aucune extension ne correspond Ã  ce filtre';

  @override
  String pluginManagerPickFailed(String error) {
    return 'Impossible de sÃ©lectionner le fichier : $error';
  }

  @override
  String get pluginManagerInstalling => 'Installation de l\'extensionâ€¦';

  @override
  String get pluginManagerTypeContentResolver => 'RÃ©solveur de contenu';

  @override
  String get pluginManagerTypeChartProvider => 'Fournisseur de classements';

  @override
  String get pluginManagerTypeLyricsProvider => 'Fournisseur de paroles';

  @override
  String get pluginManagerTypeSuggestionProvider => 'Suggestions de recherche';

  @override
  String get pluginManagerTypeContentImporter => 'Importateur de contenu';

  @override
  String get pluginManagerDeleteTitle => 'Supprimer l\'extension ?';

  @override
  String pluginManagerDeleteMessage(String name) {
    return 'Supprimer Â« $name Â» ? Ses fichiers seront supprimÃ©s dÃ©finitivement.';
  }

  @override
  String get pluginManagerDeleteAction => 'Supprimer';

  @override
  String get pluginManagerCancel => 'Annuler';

  @override
  String get pluginManagerEnablePlugin => 'Activer l\'extension';

  @override
  String get pluginManagerUnloadPlugin => 'DÃ©sactiver l\'extension';

  @override
  String get pluginManagerDeleting => 'Suppressionâ€¦';

  @override
  String get pluginManagerApiKeysTitle => 'ClÃ©s API';

  @override
  String get pluginManagerApiKeysSaved => 'ClÃ©s API enregistrÃ©es';

  @override
  String get pluginManagerSave => 'Enregistrer';

  @override
  String get pluginManagerDetailVersion => 'Version';

  @override
  String get pluginManagerDetailType => 'Type';

  @override
  String get pluginManagerDetailPublisher => 'Ã‰diteur';

  @override
  String get pluginManagerDetailLastUpdated => 'DerniÃ¨re mise Ã  jour';

  @override
  String get pluginManagerDetailCreated => 'CrÃ©ation';

  @override
  String get pluginManagerDetailHomepage => 'Site web';

  @override
  String get pluginManagerDeleteStorageTitle =>
      'Supprimer les donnÃ©es de l\'extension ?';

  @override
  String pluginManagerDeleteStorageMessage(String name) {
    return 'Supprimer aussi les clÃ©s API et les paramÃ¨tres enregistrÃ©s pour Â« $name Â» ?';
  }

  @override
  String get pluginManagerDeleteStorageKeep => 'Conserver les donnÃ©es';

  @override
  String get pluginManagerDeleteStorageRemove => 'Supprimer les donnÃ©es';

  @override
  String get segmentsSheetTitle => 'Segments';

  @override
  String get segmentsSheetEmpty => 'Aucun segment disponible';

  @override
  String get segmentsSheetUntitled => 'Segment sans titre';

  @override
  String get smartReplaceTitle => 'Remplacer par un titre Ã©quivalent';

  @override
  String smartReplaceSubtitle(String title) {
    return 'Choisissez une version lisible de Â« $title Â» pour mettre Ã  jour ses rÃ©fÃ©rences dans les playlists enregistrÃ©es.';
  }

  @override
  String get smartReplaceClose => 'Fermer';

  @override
  String get smartReplaceNoMatch => 'Aucun remplacement trouvÃ©';

  @override
  String get smartReplaceNoMatchSubtitle =>
      'Les extensions de rÃ©solution actives n\'ont pas trouvÃ© de correspondance suffisamment proche.';

  @override
  String get smartReplaceBestMatch => 'Meilleure correspondance';

  @override
  String get smartReplaceSearchFailed => 'Ã‰chec de la recherche';

  @override
  String smartReplaceApplyFailed(String error) {
    return 'Impossible de remplacer le titre : $error';
  }

  @override
  String smartReplaceApplied(String queue) {
    return 'Titre remplacÃ©$queue.';
  }

  @override
  String get smartReplaceQueueUpdated => ' et file d\'attente mise Ã  jour';

  @override
  String get playerUnknownQueue => 'Inconnu';

  @override
  String playerLiked(String title) {
    return '$title ajoutÃ© aux favoris';
  }

  @override
  String playerUnliked(String title) {
    return '$title retirÃ© des favoris';
  }

  @override
  String get offlineNoDownloads => 'Aucun tÃ©lÃ©chargement';

  @override
  String get offlineTitle => 'Hors connexion';

  @override
  String get offlineSearchHint => 'Rechercher dans vos morceauxâ€¦';

  @override
  String get offlineRefreshTooltip => 'Actualiser les tÃ©lÃ©chargements';

  @override
  String get offlineCloseSearch => 'Fermer la recherche';

  @override
  String get offlineSearchTooltip => 'Rechercher';

  @override
  String get offlineOpenFailed =>
      'Impossible d\'ouvrir ce titre hors connexion. Essayez d\'actualiser les tÃ©lÃ©chargements.';

  @override
  String get offlinePlayFailed =>
      'Impossible de lire ce morceau hors connexion. RÃ©essayez.';

  @override
  String albumViewTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres',
      one: '$count titre',
    );
    return '$_temp0';
  }

  @override
  String get albumViewLoadFailed => 'Impossible de charger l\'album';

  @override
  String get aboutCraftingSubtitle => 'DÃ©veloppÃ© pour la musique.';

  @override
  String get aboutFollowGitHub => 'Suivre sur GitHub';

  @override
  String get aboutSendInquiry => 'Envoyer une demande professionnelle';

  @override
  String get aboutCreativeHighlights => 'ActualitÃ©s et projets';

  @override
  String get aboutTipQuote =>
      'Vous apprÃ©ciez Viberrr ? Vous pouvez soutenir son dÃ©veloppement.';

  @override
  String get aboutTipButton => 'Soutenir le projet';

  @override
  String get aboutTipDesc => 'Votre contribution aide Ã  amÃ©liorer Viberrr.';

  @override
  String get aboutGitHub => 'GitHub';

  @override
  String get songInfoSectionDetails => 'DÃ©tails du morceau';

  @override
  String get songInfoSectionTechnical => 'Informations techniques';

  @override
  String get songInfoSectionActions => 'Actions';

  @override
  String get songInfoLabelTitle => 'Titre';

  @override
  String get songInfoLabelArtist => 'Artiste';

  @override
  String get songInfoLabelAlbum => 'Album';

  @override
  String get songInfoLabelDuration => 'DurÃ©e';

  @override
  String get songInfoLabelSource => 'Source';

  @override
  String get songInfoLabelMediaId => 'Identifiant du mÃ©dia';

  @override
  String get songInfoLabelPluginId => 'Identifiant de l\'extension';

  @override
  String get songInfoCopyId => 'Copier l\'identifiant';

  @override
  String get songInfoCopyLink => 'Copier le lien';

  @override
  String get songInfoOpenBrowser => 'Ouvrir dans le navigateur';

  @override
  String get songInfoIdCopied => 'Identifiant du mÃ©dia copiÃ©';

  @override
  String get songInfoLinkCopied => 'Lien copiÃ©';

  @override
  String get songInfoNoLink => 'Aucun lien disponible';

  @override
  String get songInfoOpenFailed => 'Impossible d\'ouvrir le lien';

  @override
  String get songInfoUpdateMetadata => 'Actualiser les mÃ©tadonnÃ©es';

  @override
  String get songInfoMetadataUpdated => 'MÃ©tadonnÃ©es actualisÃ©es';

  @override
  String get songInfoMetadataUpdateFailed =>
      'Impossible d\'actualiser les mÃ©tadonnÃ©es';

  @override
  String get songInfoMetadataUnavailable =>
      'L\'actualisation des mÃ©tadonnÃ©es n\'est pas disponible pour cette source';

  @override
  String get songInfoSearchTitle => 'Rechercher ce morceau dans Viberrr';

  @override
  String get songInfoSearchArtist => 'Rechercher cet artiste dans Viberrr';

  @override
  String get songInfoSearchAlbum => 'Rechercher cet album dans Viberrr';

  @override
  String get eqTitle => 'Ã‰galiseur';

  @override
  String get chartNoItems => 'Ce classement est vide';

  @override
  String get chartLoadFailed => 'Impossible de charger le classement';

  @override
  String get chartPlay => 'Lire';

  @override
  String get chartResolving => 'Recherche d\'une correspondance';

  @override
  String get chartReady => 'PrÃªt';

  @override
  String get chartAddToPlaylist => 'Ajouter Ã  une playlist';

  @override
  String get chartNoResolver =>
      'Aucun rÃ©solveur de contenu actif. Installez une extension pour lancer la lecture.';

  @override
  String get chartResolveFailed =>
      'Aucune correspondance trouvÃ©e. Ouverture de la rechercheâ€¦';

  @override
  String get chartNoResolverAdd => 'Aucun rÃ©solveur de contenu actif.';

  @override
  String get chartNoMatch =>
      'Aucune correspondance trouvÃ©e. Essayez une recherche manuelle.';

  @override
  String get chartStatPeak => 'Meilleure position';

  @override
  String get chartStatWeeks => 'Semaines';

  @override
  String get chartStatChange => 'Ã‰volution';

  @override
  String menuSharePreparing(String title) {
    return 'PrÃ©paration de $title pour le partage.';
  }

  @override
  String get menuOpenLinkFailed => 'Impossible d\'ouvrir le lien';

  @override
  String get localMusicFolders => 'Dossiers de musique';

  @override
  String get localMusicRemoveFolder => 'Retirer le dossier';

  @override
  String get localMusicCloseSearch => 'Fermer la recherche';

  @override
  String get localMusicOpenSearch => 'Rechercher';

  @override
  String get localMusicNoMusicFound => 'Aucun morceau trouvÃ© sur l\'appareil';

  @override
  String get localMusicNoSearchResults =>
      'Aucun titre ne correspond Ã  votre recherche.';

  @override
  String localMusicTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres',
      one: '$count titre',
    );
    return '$_temp0';
  }

  @override
  String get importSongsTitle => 'Importer des morceaux';

  @override
  String get importNoPluginsLoaded =>
      'Aucune extension d\'importation de contenu active.\nInstallez-en une pour importer des playlists d\'autres services.';

  @override
  String get importViberrrFiles => 'Importer des fichiers Viberrr';

  @override
  String get importM3UFiles => 'Importer une playlist M3U';

  @override
  String get importM3UNameDialogTitle => 'Nom de la playlist';

  @override
  String get importM3UNameHint => 'Saisissez un nom pour cette playlist';

  @override
  String get importM3UNoTracks =>
      'Aucun titre valide trouvÃ© dans le fichier M3U.';

  @override
  String get importNoteTitle => 'Remarque';

  @override
  String get importNoteMessage =>
      'Seuls les fichiers crÃ©Ã©s par Viberrr peuvent Ãªtre importÃ©s.\nLes fichiers d\'autres sources ne fonctionneront pas. Continuer quand mÃªme ?';

  @override
  String get importTitle => 'Importer';

  @override
  String get importCheckingUrl => 'VÃ©rification du lienâ€¦';

  @override
  String get importFetchingTracks => 'RÃ©cupÃ©ration des titresâ€¦';

  @override
  String get importSavingToLibrary => 'Enregistrement dans la bibliothÃ¨queâ€¦';

  @override
  String get importPasteUrlHint =>
      'Collez le lien d\'une playlist ou d\'un album Ã  importer';

  @override
  String get importAction => 'Importer';

  @override
  String importTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres',
      one: '$count titre',
    );
    return '$_temp0';
  }

  @override
  String importResolvingProgress(int done, int total) {
    return 'Recherche de correspondances : $done / $total';
  }

  @override
  String importSaveTracks(int count) {
    return 'Enregistrer les titres ($count)';
  }

  @override
  String importTracksSaved(int count) {
    return 'Titres enregistrÃ©s : $count';
  }

  @override
  String get importDone => 'TerminÃ©';

  @override
  String get importMore => 'Importer d\'autres Ã©lÃ©ments';

  @override
  String get importUnknownError => 'Erreur inconnue';

  @override
  String get importTryAgain => 'RÃ©essayer';

  @override
  String get importSkipTrack => 'Ignorer ce titre';

  @override
  String get importMatchOptions => 'Options de correspondance';

  @override
  String get importSkipped => 'IgnorÃ©';

  @override
  String get importReorderTip =>
      'Appuyez longuement sur une playlist pour la rÃ©organiser';

  @override
  String get importErrorCannotHandleUrl =>
      'Cette extension ne prend pas en charge le lien fourni.';

  @override
  String get importErrorUnexpectedResponse =>
      'RÃ©ponse inattendue de l\'extension.';

  @override
  String importErrorFailedToCheck(String error) {
    return 'Impossible de vÃ©rifier le lien : $error';
  }

  @override
  String importErrorFailedToFetchInfo(String error) {
    return 'Impossible de rÃ©cupÃ©rer les informations de la collection : $error';
  }

  @override
  String importErrorFailedToFetchTracks(String error) {
    return 'Impossible de rÃ©cupÃ©rer les titres : $error';
  }

  @override
  String importErrorFailedToSave(String error) {
    return 'Impossible d\'enregistrer la playlist : $error';
  }

  @override
  String get playlistPinToTop => 'Ã‰pingler en haut';

  @override
  String get playlistUnpin => 'DÃ©sÃ©pingler';

  @override
  String get snackbarInvalidFileFormat => 'Format de fichier non valide';

  @override
  String get snackbarProcessingFile => 'Traitement du fichierâ€¦';

  @override
  String get pluginManagerTabInstalled => 'InstallÃ©es';

  @override
  String get pluginManagerTabStore => 'Catalogue d\'extensions';

  @override
  String get pluginManagerSelectPackage =>
      'Choisir un paquet d\'extension (.bex)';

  @override
  String get pluginManagerOutdatedManifest =>
      'L\'extension utilise une ancienne version du manifeste. Certaines fonctions peuvent ne pas fonctionner. Envisagez une mise Ã  jour.';

  @override
  String get pluginManagerStatusActive => 'Active';

  @override
  String get pluginManagerStatusInactive => 'Inactive';

  @override
  String get pluginRepositoryAddTitle => 'Ajouter un dÃ©pÃ´t';

  @override
  String get pluginRepositoryAddSubtitle =>
      'Saisissez le lien d\'un fichier JSON de dÃ©pÃ´t d\'extensions valide.';

  @override
  String get pluginRepositoryAddAction => 'Ajouter un dÃ©pÃ´t';

  @override
  String get pluginRepositoryTitle => 'DÃ©pÃ´ts d\'extensions';

  @override
  String get pluginRepositorySubtitle =>
      'Ajoutez une source JSON pour parcourir les extensions disponibles en ligne.';

  @override
  String get pluginRepositoryEmpty => 'Aucun dÃ©pÃ´t ajoutÃ© pour le moment.';

  @override
  String get pluginRepositoryUnknownUpdate => 'Mise Ã  jour inconnue';

  @override
  String get pluginRepositoryNoDescription => 'Aucune description fournie.';

  @override
  String get pluginRepositoryUrlCopied =>
      'Lien du dÃ©pÃ´t copiÃ© dans le presse-papiers';

  @override
  String pluginRepositoryPluginsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extensions',
      one: '$count extension',
    );
    return '$_temp0';
  }

  @override
  String pluginRepositoryUpdatedOn(String date) {
    return 'Mise Ã  jour : $date';
  }

  @override
  String pluginRepositoryAvailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extensions disponibles',
      one: '$count extension disponible',
    );
    return '$_temp0';
  }

  @override
  String get pluginRepositoryOutdatedManifest =>
      'Manifeste obsolÃ¨te. Certaines fonctions peuvent ne pas fonctionner.';

  @override
  String get pluginRepositoryUnknownPublisher => 'Ã‰diteur inconnu';

  @override
  String get pluginRepositoryActionRetry => 'RÃ©essayer';

  @override
  String get pluginRepositoryActionOutdated => 'ObsolÃ¨te';

  @override
  String get pluginRepositoryActionInstalled => 'InstallÃ©e';

  @override
  String get pluginRepositoryActionInstall => 'Installer';

  @override
  String get pluginRepositoryActionUnavailable => 'Indisponible';

  @override
  String get pluginRepositoryInstallFailed => 'Ã‰chec de l\'installation.';

  @override
  String pluginRepositoryDownloadFailed(String name) {
    return 'Impossible de tÃ©lÃ©charger $name.';
  }

  @override
  String get pluginRepositoryErrorLoad => 'Impossible de charger les dÃ©pÃ´ts.';

  @override
  String get pluginRepositoryErrorInvalid =>
      'Lien ou fichier de dÃ©pÃ´t non valide.';

  @override
  String get pluginRepositoryErrorRemove => 'Impossible de retirer le dÃ©pÃ´t.';

  @override
  String smartReplaceAppliedPlaylistsSummary(int count, String queue) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Titre remplacÃ© dans $count playlists$queue.',
      one: 'Titre remplacÃ© dans $count playlist$queue.',
    );
    return '$_temp0';
  }

  @override
  String get lyricsSearchFieldLabel => 'Rechercher des parolesâ€¦';

  @override
  String get lyricsSearchEmptyPrompt =>
      'Saisissez le nom d\'un morceau ou d\'un artiste pour trouver des paroles.';

  @override
  String lyricsSearchNoResults(String query) {
    return 'Aucune parole trouvÃ©e pour Â« $query Â»';
  }

  @override
  String get lyricsSearchApplied => 'Paroles appliquÃ©es';

  @override
  String get lyricsSearchFetchFailed => 'Impossible de rÃ©cupÃ©rer les paroles';

  @override
  String get lyricsSearchPreview => 'AperÃ§u';

  @override
  String get lyricsSearchPreviewTooltip => 'Afficher un aperÃ§u des paroles';

  @override
  String get lyricsSearchSynced => 'SynchronisÃ©es';

  @override
  String get lyricsSearchPreviewLoadFailed =>
      'Impossible de charger les paroles.';

  @override
  String get lyricsSearchApplyAction => 'Appliquer les paroles';

  @override
  String get lyricsSettingsSearchTitle => 'Rechercher d\'autres paroles';

  @override
  String get lyricsSettingsSearchSubtitle =>
      'Trouver d\'autres versions en ligne';

  @override
  String get lyricsSettingsSyncTitle => 'RÃ©gler la synchronisation';

  @override
  String get lyricsSettingsSyncSubtitle =>
      'Corriger les paroles qui s\'affichent trop tÃ´t ou trop tard';

  @override
  String get lyricsSettingsSaveTitle => 'Enregistrer hors connexion';

  @override
  String get lyricsSettingsSaveSubtitle =>
      'Conserver ces paroles sur votre appareil';

  @override
  String get lyricsSettingsDeleteTitle => 'Supprimer les paroles enregistrÃ©es';

  @override
  String get lyricsSettingsDeleteSubtitle =>
      'Retirer les paroles conservÃ©es hors connexion';

  @override
  String get lyricsSyncTapToReset => 'Appuyer pour rÃ©initialiser';

  @override
  String get upNextTitle => 'Ã€ suivre';

  @override
  String upNextItemsInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ã©lÃ©ments dans la file d\'attente',
      one: '$count Ã©lÃ©ment dans la file d\'attente',
    );
    return '$_temp0';
  }

  @override
  String get tooltipCopyToClipboard => 'Copier dans le presse-papiers';

  @override
  String get snackbarCopiedToClipboard => 'CopiÃ© dans le presse-papiers';

  @override
  String get tooltipSongInfo => 'Informations du morceau';

  @override
  String get snackbarCannotDeletePlayingSong =>
      'Impossible de supprimer le morceau en cours de lecture';

  @override
  String get playerLoopOff => 'DÃ©sactivÃ©';

  @override
  String get playerLoopOne => 'RÃ©pÃ©ter le titre';

  @override
  String get playerLoopAll => 'Tout rÃ©pÃ©ter';

  @override
  String get snackbarOpeningAlbumPage =>
      'Ouverture de la page d\'origine de l\'album.';

  @override
  String updateAvailableBody(String ver, String build) {
    return 'Une nouvelle version de Viberrr est disponible.\n\nVersion : $ver+$build';
  }

  @override
  String pluginSnackbarInstalled(String id) {
    return 'Extension Â« $id Â» installÃ©e';
  }

  @override
  String pluginSnackbarDeleted(String id) {
    return 'Extension Â« $id Â» supprimÃ©e';
  }

  @override
  String get pluginBootstrapTitle => 'Configuration de Viberrr';

  @override
  String pluginBootstrapProgress(int percent) {
    return 'Configuration du nouveau moteur d\'extensionsâ€¦ $percent %';
  }

  @override
  String get pluginBootstrapHint =>
      'Cette Ã©tape n\'est nÃ©cessaire qu\'une seule fois.';

  @override
  String get backupSave => 'Enregistrer la sauvegarde en JSON';

  @override
  String get backupShare => 'Partager la sauvegarde JSON';

  @override
  String get backupPortableDetails =>
      'Inclut les playlists, les favoris, les collections enregistrÃ©es, les historiques et les prÃ©fÃ©rences transfÃ©rables. Les fichiers audio, les comptes et les dossiers de l\'appareil sont exclus.';

  @override
  String get backupHistories => 'Historiques d\'Ã©coute et de recherche';

  @override
  String get backupPreferences => 'PrÃ©fÃ©rences transfÃ©rables';

  @override
  String get backupNewCopy => 'Importer comme nouvelles playlists';

  @override
  String get backupMerge => 'Fusionner avec les donnÃ©es existantes';

  @override
  String get backupReplace => 'Remplacer les sections sÃ©lectionnÃ©es';

  @override
  String get backupMergeDetails =>
      'Les titres, les mÃ©tadonnÃ©es et les prÃ©fÃ©rences existants sont conservÃ©s. Les titres manquants sont ajoutÃ©s Ã  la fin, dans l\'ordre du fichier. Les favoris sont fusionnÃ©s.';

  @override
  String get backupReplaceWarning =>
      'Les sections sÃ©lectionnÃ©es seront remplacÃ©es, y compris les playlists et les favoris existants si la bibliothÃ¨que est sÃ©lectionnÃ©e. Les sections non sÃ©lectionnÃ©es et les fichiers de l\'appareil seront conservÃ©s. Une copie de rÃ©cupÃ©ration privÃ©e sera d\'abord crÃ©Ã©e.';

  @override
  String get backupAutoDetails =>
      'Conserve sept copies de rÃ©cupÃ©ration privÃ©es. La vÃ©rification a lieu Ã  l\'ouverture de l\'application, avec au maximum une copie par pÃ©riode de 24 heures. Ces copies sont supprimÃ©es lors de la dÃ©sinstallation.';

  @override
  String get backupLocationDetails =>
      'Choisissez un emplacement lors de l\'enregistrement de la sauvegarde. Les copies de rÃ©cupÃ©ration privÃ©es restent dans l\'application.';

  @override
  String get backupResetDetails =>
      'RÃ©initialise toutes les donnÃ©es de la base au prochain dÃ©marrage. Les fichiers audio tÃ©lÃ©chargÃ©s et les fichiers des extensions installÃ©es restent sur l\'appareil. Une copie de rÃ©cupÃ©ration privÃ©e est d\'abord crÃ©Ã©e.';

  @override
  String get backupResetPending =>
      'RÃ©initialisation programmÃ©e. Fermez puis rouvrez Viberrr pour la terminer.';

  @override
  String backupPreviewCounts(int playlists, int tracks) {
    return 'Playlists : $playlists Â· Titres : $tracks';
  }

  @override
  String backupImportResult(
      int playlists, int tracks, int history, int settings) {
    return 'Importation terminÃ©e. Playlists crÃ©Ã©es : $playlists ; entrÃ©es de titres ajoutÃ©es : $tracks ; entrÃ©es d\'historique ajoutÃ©es : $history ; prÃ©fÃ©rences appliquÃ©es : $settings.';
  }

  @override
  String get backupRefreshFailed =>
      'Les donnÃ©es ont Ã©tÃ© importÃ©es. Fermez puis rouvrez Viberrr pour actualiser toutes les prÃ©fÃ©rences.';

  @override
  String get backupRecoveryCopies => 'Copies de rÃ©cupÃ©ration';

  @override
  String get backupNoRecoveryCopies =>
      'Aucune copie de rÃ©cupÃ©ration pour le moment.';

  @override
  String get backupRecoveryAutomatic => 'Sauvegarde automatique';

  @override
  String get backupRecoveryBeforeImport => 'Avant une importation';

  @override
  String get backupRecoveryBeforeReset => 'Avant une rÃ©initialisation';

  @override
  String get backupCancelReset => 'Annuler la rÃ©initialisation';

  @override
  String get libraryRecoveryTitle => 'RÃ©cupÃ©rer la bibliothÃ¨que manquante';

  @override
  String get libraryRecoverySubtitle =>
      'Rechercher les playlists et les entrÃ©es de tÃ©lÃ©chargement conservÃ©es des versions prÃ©cÃ©dentes.';

  @override
  String get libraryRecoveryChooseSource =>
      'Choisissez une base de donnÃ©es conservÃ©e Ã  analyser. Votre bibliothÃ¨que actuelle et les fichiers d\'origine seront conservÃ©s.';

  @override
  String get libraryRecoveryNoSources =>
      'Aucune base de donnÃ©es conservÃ©e trouvÃ©e. Les fichiers audio seuls ne permettent pas de retrouver les playlists auxquelles ils appartenaient.';

  @override
  String libraryRecoverySummary(
      int tracks, int playlists, int downloads, int unavailable) {
    return 'Ã‰lÃ©ments trouvÃ©s : $tracks titres, $playlists playlists et $downloads entrÃ©es de tÃ©lÃ©chargement. Fichiers actuellement indisponibles : $unavailable ; leurs entrÃ©es seront conservÃ©es.';
  }

  @override
  String libraryRecoveryWarnings(int broken) {
    return 'RÃ©fÃ©rences de playlists endommagÃ©es qui n\'ont pas pu Ãªtre reconstruites Ã  partir de cette copie : $broken.';
  }

  @override
  String get libraryRecoveryMergeDetails =>
      'La rÃ©cupÃ©ration ajoute les titres, les entrÃ©es de playlists et les entrÃ©es de tÃ©lÃ©chargement manquants. Les playlists, les associations de fichiers et les paramÃ¨tres existants sont conservÃ©s. Une copie de rÃ©cupÃ©ration est d\'abord crÃ©Ã©e. RÃ©pÃ©tez l\'opÃ©ration avec une autre copie conservÃ©e si elle contient d\'autres Ã©lÃ©ments de votre bibliothÃ¨que.';

  @override
  String get libraryRecoveryMerge => 'Fusionner la bibliothÃ¨que rÃ©cupÃ©rÃ©e';

  @override
  String libraryRecoveryComplete(int entries, int downloads) {
    return 'RÃ©cupÃ©ration terminÃ©e. EntrÃ©es de playlists ajoutÃ©es : $entries ; entrÃ©es de tÃ©lÃ©chargement ajoutÃ©es : $downloads.';
  }

  @override
  String get backupStartupFailed => 'Impossible de dÃ©marrer Viberrr';

  @override
  String get backupStartupFailedDetails =>
      'Le dÃ©marrage a Ã©tÃ© interrompu sans rÃ©parer ni remplacer automatiquement votre base de donnÃ©es. Fermez l\'application et rÃ©essayez. Conservez les donnÃ©es de l\'application lorsque vous signalez cette erreur.';

  @override
  String get lyricsTitle => 'Paroles';

  @override
  String get lyricsEnterFullscreen => 'Paroles en plein Ã©cran';

  @override
  String get lyricsExitFullscreen => 'Quitter le plein Ã©cran';

  @override
  String get lyricsFollowPlayback => 'Suivre la lecture';

  @override
  String get lyricsTimingEarlier => 'Afficher plus tÃ´t';

  @override
  String get lyricsTimingLater => 'Afficher plus tard';

  @override
  String get lyricsTimingSave => 'Enregistrer la synchronisation';

  @override
  String get lyricsSaved => 'Paroles enregistrÃ©es.';

  @override
  String get lyricsSaveFailed =>
      'Impossible d\'enregistrer les paroles. RÃ©essayez.';

  @override
  String get lyricsDeleteFailed =>
      'Impossible de supprimer les paroles enregistrÃ©es. RÃ©essayez.';

  @override
  String get artistTopSongs => 'Titres populaires';

  @override
  String get artistLoadFailed => 'Impossible de charger l\'artiste';

  @override
  String get artistNoTopSongs => 'Aucun titre populaire disponible';

  @override
  String get artistNoAlbums => 'Aucun album disponible';

  @override
  String get snackbarOpeningArtistPage =>
      'Ouverture de la page d\'origine de l\'artiste.';

  @override
  String get snackbarOpeningPlaylistPage =>
      'Ouverture de la page d\'origine de la playlist.';

  @override
  String get playlistSaveOrderFailed =>
      'Impossible d\'enregistrer l\'ordre de la playlist. RÃ©essayez.';

  @override
  String get playlistReorderTracksHint =>
      'Maintenez la poignÃ©e pour rÃ©organiser les titres';

  @override
  String get playlistTrackCountLabel => 'Nombre de titres';

  @override
  String get playlistDescription => 'Description';

  @override
  String get playlistOriginalUrl => 'Lien d\'origine';

  @override
  String get searchSearching => 'Rechercheâ€¦';

  @override
  String get searchSuggestions => 'Suggestions';

  @override
  String get searchTopResults => 'Meilleurs rÃ©sultats';

  @override
  String get changelogEmpty =>
      'Aucune information sur les modifications disponible.';

  @override
  String get changelogTitle => 'NouveautÃ©s';

  @override
  String get changelogLatest => 'DerniÃ¨re version';

  @override
  String get changelogNext => 'Prochaine version';

  @override
  String changelogVersion(String version) {
    return 'Version $version';
  }

  @override
  String get pluginBootstrapIncomplete => 'Configuration incomplÃ¨te';

  @override
  String get pluginBootstrapRetryBody =>
      'Certaines extensions n\'ont pas pu Ãªtre installÃ©es. RÃ©essayez pour terminer la configuration.';

  @override
  String get pluginBootstrapInternetTitle => 'Connexion Internet requise';

  @override
  String get pluginBootstrapInternetBody =>
      'Viberrr a besoin d\'une connexion Internet lors de la configuration initiale pour dÃ©tecter votre pays et configurer le moteur d\'extensions.';

  @override
  String get buttonExit => 'Quitter';

  @override
  String get eqSource => 'Source de l\'Ã©galiseur';

  @override
  String get eqBuiltin => 'Ã‰galiseur de l\'application';

  @override
  String get eqBuiltinSubtitle => 'Ã‰galiseur Ã  10 bandes';

  @override
  String get eqDevice => 'Ã‰galiseur de l\'appareil';

  @override
  String get eqDeviceSubtitle => 'SystÃ¨me / Dolby Atmos';

  @override
  String get eqDeviceHint =>
      'L\'Ã©galiseur de l\'application est dÃ©sactivÃ©. Configurez celui de votre appareil dans ses paramÃ¨tres audio.';

  @override
  String get eqPresets => 'PrÃ©rÃ©glages';

  @override
  String get eqCustomCurve => 'Courbe personnalisÃ©e';

  @override
  String get shortcutMuted => 'Son coupÃ©';

  @override
  String get shortcutUnmuted => 'Son rÃ©tabli';

  @override
  String get shortcutShuffleOn => 'Lecture alÃ©atoire activÃ©e';

  @override
  String get shortcutShuffleOff => 'Lecture alÃ©atoire dÃ©sactivÃ©e';

  @override
  String get shortcutRepeatOff => 'RÃ©pÃ©tition dÃ©sactivÃ©e';

  @override
  String get shortcutLiked => 'AjoutÃ© aux favoris';

  @override
  String get shortcutUnliked => 'RetirÃ© des favoris';

  @override
  String downloadFolderSelectFailed(String error) {
    return 'Impossible de sÃ©lectionner le dossier de tÃ©lÃ©chargement : $error';
  }

  @override
  String get aboutVersionUnavailable => 'Version indisponible';

  @override
  String get backupNewCopyDetails =>
      'CrÃ©e des playlists distinctes et fusionne les favoris. Les playlists existantes sont conservÃ©es. Les historiques et les prÃ©fÃ©rences sÃ©lectionnÃ©s sont aussi importÃ©s.';

  @override
  String get changelogCurrent => 'Actuelle';

  @override
  String get backupLibrary =>
      'BibliothÃ¨que (playlists, favoris et collections enregistrÃ©es)';

  @override
  String get eqPresetFlat => 'Neutre';

  @override
  String get eqPresetAcoustic => 'Acoustique';

  @override
  String get eqPresetBassBoost => 'Renforcement des graves';

  @override
  String get eqPresetBassReducer => 'RÃ©duction des graves';

  @override
  String get eqPresetClassical => 'Classique';

  @override
  String get eqPresetDance => 'Dance';

  @override
  String get eqPresetDeep => 'Profond';

  @override
  String get eqPresetEDM => 'EDM';

  @override
  String get eqPresetElectronic => 'Ã‰lectronique';

  @override
  String get eqPresetHipHop => 'Hip-hop';

  @override
  String get eqPresetJazz => 'Jazz';

  @override
  String get eqPresetLatin => 'Latino';

  @override
  String get eqPresetLive => 'Concert';

  @override
  String get eqPresetLounge => 'Lounge';

  @override
  String get eqPresetMetal => 'Metal';

  @override
  String get eqPresetPiano => 'Piano';

  @override
  String get eqPresetPop => 'Pop';

  @override
  String get eqPresetRB => 'R&B';

  @override
  String get eqPresetRock => 'Rock';

  @override
  String get eqPresetSmallSpeakers => 'Petites enceintes';

  @override
  String get eqPresetSpokenWord => 'Voix parlÃ©e';

  @override
  String get eqPresetTrebleBoost => 'Renforcement des aigus';

  @override
  String get eqPresetTrebleReducer => 'RÃ©duction des aigus';

  @override
  String get eqPresetVocalBooster => 'Renforcement des voix';

  @override
  String get eqPresetCustom => 'PersonnalisÃ©';

  @override
  String get lastfmStatusSection => 'Ã‰tat du scrobbling';

  @override
  String get lastfmStatusSynced => 'Tout est Ã  jour';

  @override
  String get lastfmStatusSending => 'Envoi en coursâ€¦';

  @override
  String lastfmStatusQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scrobbles en attente',
      one: '1 scrobble en attente',
    );
    return '$_temp0';
  }

  @override
  String get lastfmStatusRetrying => 'Hors ligne Â· nouvelle tentative bientÃ´t';

  @override
  String get lastfmStatusAuthPaused => 'En pause Â· reconnectez-vous';

  @override
  String get lastfmStatusOff => 'Le scrobbling est dÃ©sactivÃ©';

  @override
  String get lastfmStatQueued => 'En file d\'attente';

  @override
  String get lastfmStatLastSent => 'Dernier envoi';

  @override
  String get lastfmNever => 'Jamais';

  @override
  String get lastfmJustNow => 'Ã€ l\'instant';

  @override
  String lastfmMinutesAgo(int n) {
    return 'il y a $n min';
  }

  @override
  String lastfmHoursAgo(int n) {
    return 'il y a $n h';
  }

  @override
  String lastfmDaysAgo(int n) {
    return 'il y a $n j';
  }

  @override
  String get lastfmLastTrack => 'Dernier scrobble';

  @override
  String get lastfmErrorNetwork =>
      'Impossible de joindre Last.fm. Vos scrobbles sont en sÃ©curitÃ© et seront envoyÃ©s automatiquement.';

  @override
  String get lastfmErrorAuth =>
      'Votre session Last.fm n\'est plus valide. Supprimez les clÃ©s et authentifiez-vous Ã  nouveau.';

  @override
  String lastfmErrorRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last.fm a rejetÃ© $count scrobbles et ils ont Ã©tÃ© supprimÃ©s.',
      one: 'Last.fm a rejetÃ© 1 scrobble et il a Ã©tÃ© supprimÃ©.',
    );
    return '$_temp0';
  }

  @override
  String get lastfmSyncNow => 'Synchroniser maintenant';

  @override
  String get lastfmClearQueue => 'Vider la file';

  @override
  String get lastfmQueueCleared => 'File de scrobbles vidÃ©e';

  @override
  String get settingsDiscord => 'Discord';

  @override
  String get settingsDiscordSubtitle =>
      'Rich Presence : affiche ce que vous Ã©coutez.';

  @override
  String get discordTitle => 'Discord';

  @override
  String get discordEnable => 'Afficher sur Discord';

  @override
  String get discordEnableSubtitle =>
      'Partagez le titre en cours sur votre profil Discord.';

  @override
  String get discordStatusIdle => 'PrÃªt Ã  partager';

  @override
  String get discordStatusConnecting => 'Connexion Ã  Discordâ€¦';

  @override
  String discordStatusConnected(String name) {
    return 'ConnectÃ© en tant que $name';
  }

  @override
  String get discordStatusConnectedNoUser => 'ConnectÃ© Ã  Discord';

  @override
  String get discordStatusNotFound => 'Discord nâ€™est pas lancÃ©';

  @override
  String get discordStatusError => 'Discord a refusÃ© la connexion';

  @override
  String get discordReconnect => 'Reconnecter';

  @override
  String get discordSectionPreview => 'AperÃ§u';

  @override
  String get discordSectionCard => 'Apparence';

  @override
  String get discordSectionPrivacy => 'ConfidentialitÃ©';

  @override
  String get discordPreviewEmpty => 'Lancez un titre pour voir votre carte.';

  @override
  String get discordKindListening => 'Ã‰coute Viberrr';

  @override
  String get discordWhenPaused => 'En pause';

  @override
  String get discordPausedKeep => 'Continuer Ã  afficher';

  @override
  String get discordPausedHideLater => 'Masquer aprÃ¨s 5 minutes';

  @override
  String get discordPausedHide => 'Masquer immÃ©diatement';

  @override
  String get discordShowArtwork => 'Pochette de lâ€™album';

  @override
  String get discordShowArtworkSubtitle =>
      'Pochette avec un badge lecture ou pause.';

  @override
  String get discordShowProgress => 'Barre de temps';

  @override
  String get discordShowProgressSubtitle =>
      'Barre de progression en direct qui suit les sauts.';

  @override
  String get discordShowLinks => 'Liens cliquables';

  @override
  String get discordShowLinksSubtitle =>
      'Titre, artiste et album ouvrent leurs pages.';

  @override
  String get discordShareLocal => 'Partager les fichiers locaux';

  @override
  String get discordShareLocalSubtitle =>
      'Publie aussi les titres de votre bibliothÃ¨que locale.';

  @override
  String get discordFooter =>
      'Lâ€™application Discord pour ordinateur doit Ãªtre ouverte sur cet appareil. Les changements sâ€™appliquent immÃ©diatement ; Discord accepte environ une mise Ã  jour toutes les 4 secondes.';

  @override
  String discordStatusRetry(int seconds) {
    return 'Nouvel essai dans $seconds s';
  }

  @override
  String get discordStatusIdleDetail =>
      'Se connecte automatiquement dÃ¨s que la musique joue.';

  @override
  String get discordPausedKeepSubtitle =>
      'Affiche un badge pause sans barre de temps.';

  @override
  String get discordPausedHideLaterSubtitle =>
      'Les courtes pauses gardent la carte, les longues lâ€™effacent.';

  @override
  String get discordPausedHideSubtitle =>
      'EffacÃ©e dÃ¨s que vous mettez en pause.';

  @override
  String get discordPreviewCaption => 'Ce que vos amis voient sur Discord.';

  @override
  String get discordStatusText => 'Texte du statut';

  @override
  String get discordStatusTextSubtitle =>
      'Ce que vos amis voient Ã  cÃ´tÃ© de votre nom.';

  @override
  String get discordStatusTextApp => 'Nom de lâ€™app';

  @override
  String get discordStatusTextArtist => 'Artiste';

  @override
  String get discordStatusTextSong => 'Titre du morceau';

  @override
  String get libraryReorderHint => 'Faites glisser pour rÃ©organiser';

  @override
  String get libraryReorderHintPinned =>
      'Faites glisser pour rÃ©organiser. Les Ã©lÃ©ments Ã©pinglÃ©s restent en haut.';

  @override
  String get tooltipRemoveFromQueue => 'Retirer de la file d\'attente';

  @override
  String get windowMinimize => 'RÃ©duire';

  @override
  String get windowMaximize => 'Agrandir';

  @override
  String get windowRestore => 'Niveau infÃ©rieur';

  @override
  String get windowClose => 'Fermer';

  @override
  String get settingsWindow => 'FenÃªtre et zone de notification';

  @override
  String get settingsWindowSubtitle =>
      'Bouton Fermer, icÃ´ne de notification et lecture en arriÃ¨re-plan';

  @override
  String get windowCloseSection => 'Ã€ la fermeture de la fenÃªtre';

  @override
  String get windowCloseTray =>
      'Continuer la lecture dans la zone de notification';

  @override
  String get windowCloseTrayMac =>
      'Continuer la lecture dans la barre des menus';

  @override
  String get windowCloseTraySubtitle =>
      'Masque la fenÃªtre et la musique continue. Utilise le moins de ressources.';

  @override
  String get windowCloseMinimize => 'RÃ©duire la fenÃªtre';

  @override
  String get windowCloseMinimizeSubtitle =>
      'La lecture continue, fenÃªtre rÃ©duite dans la barre des tÃ¢ches.';

  @override
  String get windowCloseMinimizeSubtitleMac =>
      'La lecture continue, fenÃªtre rÃ©duite dans le Dock.';

  @override
  String get windowCloseQuit => 'Quitter Viberrr';

  @override
  String get windowCloseQuitSubtitle =>
      'ArrÃªte la lecture et ferme complÃ¨tement l\'application.';

  @override
  String get windowTrayUnavailable =>
      'Aucune zone de notification n\'est disponible : la fenÃªtre est rÃ©duite Ã  la place.';

  @override
  String get windowTrayMenuSection => 'Menu de la zone de notification';

  @override
  String get windowTrayFootnote =>
      'Cliquez sur l\'icÃ´ne pour rouvrir Viberrr, ou faites un clic droit pour les commandes de lecture.';

  @override
  String get windowTrayFootnoteMac =>
      'Cliquez sur l\'icÃ´ne de la barre des menus pour les commandes ou pour rouvrir Viberrr.';

  @override
  String get windowTrayFootnoteLinux =>
      'Ouvrez le menu de l\'icÃ´ne pour les commandes de lecture. Sous GNOME, l\'extension AppIndicator est nÃ©cessaire.';

  @override
  String get trayNothingPlaying => 'Aucune lecture';

  @override
  String get trayPlay => 'Lecture';

  @override
  String get trayPause => 'Pause';

  @override
  String get trayNext => 'Suivant';

  @override
  String get trayPrevious => 'PrÃ©cÃ©dent';

  @override
  String get trayShowWindow => 'Afficher Viberrr';

  @override
  String get trayHideWindow => 'Masquer Viberrr';

  @override
  String get trayQuit => 'Quitter Viberrr';

  @override
  String get feedKindAnnouncement => 'ActualitÃ©s';

  @override
  String get feedKindApp => 'Nouvelle app';

  @override
  String get feedKindForm => 'S\'inscrire';

  @override
  String get feedKindNotice => 'Important';

  @override
  String get feedKindUpdate => 'Mise Ã  jour';

  @override
  String feedUpdateTitle(String version) {
    return 'Viberrr $version est disponible';
  }

  @override
  String get feedUpdateBody => 'DÃ©couvrez les nouveautÃ©s et tÃ©lÃ©chargez-la.';

  @override
  String get feedUpdateAction => 'Voir la mise Ã  jour';

  @override
  String get feedOpen => 'Ouvrir';

  @override
  String get feedDismiss => 'Masquer';

  @override
  String get feedNew => 'Nouveau';

  @override
  String get feedDraft => 'Brouillon';

  @override
  String get feedPreview => 'Voir les brouillons';

  @override
  String get feedEmpty => 'Vous Ãªtes Ã  jour';

  @override
  String get feedEmptySubtitle =>
      'Les actualitÃ©s, nouvelles apps et mises Ã  jour apparaÃ®tront ici.';

  @override
  String get settingsNotifications => 'Mises Ã  jour et actualitÃ©s';

  @override
  String get settingsNotificationsSubtitle =>
      'Alertes de mise Ã  jour, actualitÃ©s et annonces';

  @override
  String get feedSection => 'ActualitÃ©s et annonces';

  @override
  String get feedOnHome => 'Afficher sur l\'accueil';

  @override
  String get feedOnHomeSubtitle =>
      'Une petite carte pour les actualitÃ©s et les nouvelles apps. Les avis importants s\'affichent toujours.';
}
