// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get onboardingTitle => 'Viberrrì— ì˜¤ì‹  ê²ƒì„ í™˜ì˜í•©ë‹ˆë‹¤';

  @override
  String get onboardingSubtitle => 'ì–¸ì–´ì™€ ì§€ì—­ ì„¤ì •ì„ ì‹œìž‘í•©ë‹ˆë‹¤.';

  @override
  String get continueButton => 'ê³„ì†í•˜ê¸°';

  @override
  String get navHome => 'í™ˆ';

  @override
  String get navLibrary => 'ë³´ê´€í•¨';

  @override
  String get navSearch => 'ê²€ìƒ‰';

  @override
  String get navLocal => 'ë¡œì»¬';

  @override
  String get navOffline => 'ì˜¤í”„ë¼ì¸';

  @override
  String get playerEnjoyingFrom => 'ìž¬ìƒ ì¤‘ì¸ ì†ŒìŠ¤';

  @override
  String get playerPlayWithMix => 'ìžë™ ë¯¹ìŠ¤ ìž¬ìƒ';

  @override
  String get playerPlayNext => 'ë‹¤ìŒì— ìž¬ìƒ';

  @override
  String get playerAddToQueue => 'ëŒ€ê¸°ì—´ì— ì¶”ê°€';

  @override
  String get playerAddToFavorites => 'ì¦ê²¨ì°¾ê¸°ì— ì¶”ê°€';

  @override
  String get playerNoLyricsFound => 'ê°€ì‚¬ë¥¼ ì°¾ì„ ìˆ˜ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get playerLyricsNoPlugin => 'ì„¤ì •ëœ ê°€ì‚¬ ì œê³µìžê°€ ì—†ìŠµë‹ˆë‹¤. ì„¤ì • â†’ í”ŒëŸ¬ê·¸ì¸ì—ì„œ ì„¤ì¹˜í•´ ì£¼ì„¸ìš”.';

  @override
  String get localMusicTitle => 'ë¡œì»¬ ìŒì•…';

  @override
  String get localMusicGrantPermission => 'ê¶Œí•œ í—ˆìš©';

  @override
  String get localMusicStorageAccessRequired => 'ì €ìž¥ê³µê°„ ì•¡ì„¸ìŠ¤ ê¶Œí•œ í•„ìš”';

  @override
  String get localMusicStorageAccessDesc =>
      'ê¸°ê¸°ì— ì €ìž¥ëœ ì˜¤ë””ì˜¤ íŒŒì¼ì„ ìŠ¤ìº”í•˜ê³  ìž¬ìƒí•˜ë ¤ë©´ ê¶Œí•œ í—ˆìš©ì´ í•„ìš”í•©ë‹ˆë‹¤.';

  @override
  String get localMusicAddFolder => 'ìŒì•… í´ë” ì¶”ê°€';

  @override
  String get localMusicScanNow => 'ì§€ê¸ˆ ìŠ¤ìº”';

  @override
  String localMusicScanFailed(String message) {
    return 'ìŠ¤ìº” ì‹¤íŒ¨: $message';
  }

  @override
  String get localMusicScanning => 'ì˜¤ë””ì˜¤ íŒŒì¼ì„ ì°¾ëŠ” ì¤‘...';

  @override
  String get localMusicShuffle => 'ì…”í”Œ ìž¬ìƒ';

  @override
  String get localMusicPlayAll => 'ì „ì²´ ìž¬ìƒ';

  @override
  String get localMusicSearchHint => 'ë¡œì»¬ ìŒì•… ê²€ìƒ‰...';

  @override
  String get localMusicRescanDevice => 'ê¸°ê¸° ë‹¤ì‹œ ìŠ¤ìº”';

  @override
  String get buttonCancel => 'ì·¨ì†Œ';

  @override
  String get buttonDelete => 'ì‚­ì œ';

  @override
  String get buttonOk => 'í™•ì¸';

  @override
  String get buttonUpdate => 'ì—…ë°ì´íŠ¸';

  @override
  String get buttonDownload => 'ë‹¤ìš´ë¡œë“œ';

  @override
  String get buttonLater => 'ë‚˜ì¤‘ì—';

  @override
  String get buttonInfo => 'ì •ë³´';

  @override
  String get buttonMore => 'ë”ë³´ê¸°';

  @override
  String get dialogDeleteTrack => 'íŠ¸ëž™ ì‚­ì œ';

  @override
  String dialogDeleteTrackMessage(String title) {
    return 'ê¸°ê¸°ì—ì„œ \"$title\" íŠ¸ëž™ì„ ì‚­ì œí•˜ì‹œê² ìŠµë‹ˆê¹Œ? ì´ ìž‘ì—…ì€ ì·¨ì†Œí•  ìˆ˜ ì—†ìŠµë‹ˆë‹¤.';
  }

  @override
  String get dialogDeleteTrackLinkedPlaylists => 'ì´ íŠ¸ëž™ì€ ë‹¤ìŒ í•­ëª©ì—ì„œë„ ì‚­ì œë©ë‹ˆë‹¤:';

  @override
  String get dialogDontAskAgain => 'ë‹¤ì‹œ ë¬»ì§€ ì•ŠìŒ';

  @override
  String get dialogUpdateAvailable => 'ì—…ë°ì´íŠ¸ ê°€ëŠ¥';

  @override
  String get dialogUpdateNow => 'ì§€ê¸ˆ ì—…ë°ì´íŠ¸';

  @override
  String get dialogDownloadPlaylist => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ë‹¤ìš´ë¡œë“œ';

  @override
  String dialogDownloadPlaylistMessage(int count, String title) {
    return '\"$title\"ì—ì„œ $countê³¡ì„ ë‹¤ìš´ë¡œë“œí•˜ì‹œê² ìŠµë‹ˆê¹Œ? ë‹¤ìš´ë¡œë“œ ëŒ€ê¸°ì—´ì— ì¶”ê°€ë©ë‹ˆë‹¤.';
  }

  @override
  String get dialogDownloadAll => 'ëª¨ë‘ ë‹¤ìš´ë¡œë“œ';

  @override
  String get playlistEdit => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ìˆ˜ì •';

  @override
  String get playlistShareFile => 'íŒŒì¼ ê³µìœ ';

  @override
  String get playlistExportFile => 'íŒŒì¼ ë‚´ë³´ë‚´ê¸°';

  @override
  String get playlistPlay => 'ìž¬ìƒ';

  @override
  String get playlistAddToQueue => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ë¥¼ ëŒ€ê¸°ì—´ì— ì¶”ê°€';

  @override
  String get playlistShare => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ê³µìœ ';

  @override
  String get playlistDelete => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ì‚­ì œ';

  @override
  String get playlistEmptyState => 'ê³¡ì´ ì•„ì§ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get playlistAvailableOffline => 'ì˜¤í”„ë¼ì¸ ì‚¬ìš© ê°€ëŠ¥';

  @override
  String get playlistShuffle => 'ì…”í”Œ ìž¬ìƒ';

  @override
  String get playlistNoMatchSearch => 'ì¼ì¹˜í•˜ëŠ” í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ê°€ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get playlistCreateNew => 'ìƒˆ í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ë§Œë“¤ê¸° ðŸ˜';

  @override
  String get playlistCreateFirstOne => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ê°€ ì—†ìŠµë‹ˆë‹¤. ì²« ë²ˆì§¸ ë¦¬ìŠ¤íŠ¸ë¥¼ ë§Œë“¤ì–´ ë³´ì„¸ìš”!';

  @override
  String get addToPlaylistNoSongSelected => 'ì„ íƒëœ ê³¡ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get createPlaylistDialogBarrierLabel => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ìƒì„± ëŒ€í™”ìƒìž';

  @override
  String get createPlaylistDialogNameHint => 'ì¸ë¨¸ ë°”ì´ë¸Œ';

  @override
  String get createPlaylistDialogCreate => 'ë§Œë“¤ê¸°';

  @override
  String playlistSongCount(int count) {
    return 'ê³¡ $countê°œ';
  }

  @override
  String playlistRemovedTrack(String title, String playlist) {
    return '$playlistì—ì„œ $title ì‚­ì œë¨';
  }

  @override
  String get playlistFailedToLoad => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ë¥¼ ë¶ˆëŸ¬ì˜¤ì§€ ëª»í–ˆìŠµë‹ˆë‹¤';

  @override
  String get settingsTitle => 'ì„¤ì •';

  @override
  String get settingsPlugins => 'í”ŒëŸ¬ê·¸ì¸';

  @override
  String get settingsPluginsSubtitle => 'í”ŒëŸ¬ê·¸ì¸ ì„¤ì¹˜ ë° ê´€ë¦¬';

  @override
  String get settingsDownloads => 'ë‹¤ìš´ë¡œë“œ';

  @override
  String get settingsDownloadsSubtitle => 'ê²½ë¡œ, í’ˆì§ˆ ë° ê¸°íƒ€ ì„¤ì •';

  @override
  String get settingsLocalTracks => 'ë¡œì»¬ íŠ¸ëž™';

  @override
  String get settingsLocalTracksSubtitle => 'í´ë” ê´€ë¦¬ ë° ìžë™ ìŠ¤ìº”';

  @override
  String get settingsPlayer => 'í”Œë ˆì´ì–´ ì„¤ì •';

  @override
  String get settingsPlayerSubtitle => 'ìŠ¤íŠ¸ë¦¬ë° í’ˆì§ˆ, ìžë™ ìž¬ìƒ ë“±';

  @override
  String get settingsPluginDefaults => 'ê¸°ë³¸ í”ŒëŸ¬ê·¸ì¸';

  @override
  String get settingsPluginDefaultsSubtitle => 'ê²€ìƒ‰ ì†ŒìŠ¤ ë° ìš°ì„ ìˆœìœ„ ì„¤ì •';

  @override
  String get settingsUIElements => 'UI ë° ì„œë¹„ìŠ¤';

  @override
  String get settingsUIElementsSubtitle => 'ë””ìžì¸ ë° UI íŠ¸ìœ… ì„¤ì •';

  @override
  String get settingsLastFM => 'Last.FM ì„¤ì •';

  @override
  String get settingsLastFMSubtitle => 'ê³„ì • ì—°ë™ ë° ìŠ¤í¬ë¡œë¸”ë§ ì„¤ì •';

  @override
  String get settingsStorage => 'ì €ìž¥ê³µê°„';

  @override
  String get settingsStorageSubtitle => 'ë°±ì—…, ìºì‹œ ë° ë°ì´í„° ë³µêµ¬';

  @override
  String get settingsLanguageCountry => 'ì–¸ì–´ ë° ì§€ì—­';

  @override
  String get settingsLanguageCountrySubtitle => 'ì‚¬ìš©í•  ì–¸ì–´ì™€ ì§€ì—­ ì„ íƒ';

  @override
  String get settingsAbout => 'ì •ë³´';

  @override
  String get settingsAboutSubtitle => 'ì•± ë²„ì „, ê°œë°œìž ì •ë³´ ë“±';

  @override
  String get settingsScanning => 'ìŠ¤ìº” ì¤‘';

  @override
  String get settingsMusicFolders => 'ìŒì•… í´ë”';

  @override
  String get settingsQuality => 'ìŒì§ˆ';

  @override
  String get settingsHistory => 'ê¸°ë¡';

  @override
  String get settingsBackupRestore => 'ë°±ì—… ë° ë³µêµ¬';

  @override
  String get settingsAutomatic => 'ìžë™';

  @override
  String get settingsDangerZone => 'ë°ì´í„° ì£¼ì˜';

  @override
  String get settingsScrobbling => 'ìŠ¤í¬ë¡œë¸”ë§';

  @override
  String get settingsAuthentication => 'ì¸ì¦';

  @override
  String get settingsHomeScreen => 'í™ˆ í™”ë©´';

  @override
  String get settingsChartVisibility => 'ì°¨íŠ¸ í‘œì‹œ ì„¤ì •';

  @override
  String get dialogAddingToDownloadQueue => 'ë‹¤ìš´ë¡œë“œ ëŒ€ê¸°ì—´ì— ì¶”ê°€ ì¤‘';

  @override
  String get emptyNoInternet => 'ì¸í„°ë„· ì—°ê²° ì—†ìŒ';

  @override
  String get emptyNoContentPlugin => 'ë¡œë“œëœ ì½˜í…ì¸  í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤. ì„¤ì •ì—ì„œ ì¶”ê°€í•´ ì£¼ì„¸ìš”.';

  @override
  String get emptyRefreshingSource => 'ì†ŒìŠ¤ë¥¼ ìƒˆë¡œê³ ì¹¨í•˜ëŠ” ì¤‘...';

  @override
  String get emptyNoTracks => 'ê³¡ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get emptyNoResults => 'ê²°ê³¼ê°€ ì—†ìŠµë‹ˆë‹¤';

  @override
  String snackbarDeletedTrack(String title) {
    return '\"$title\" ì‚­ì œë¨';
  }

  @override
  String snackbarDeleteFailed(String title) {
    return '\"$title\" ì‚­ì œ ì‹¤íŒ¨';
  }

  @override
  String get snackbarAddedToNextQueue => 'ë‹¤ìŒì— ìž¬ìƒë  ëŒ€ê¸°ì—´ì— ì¶”ê°€ë¨';

  @override
  String get snackbarAddedToQueue => 'ëŒ€ê¸°ì—´ì— ì¶”ê°€ë¨';

  @override
  String snackbarAddedToLiked(String title) {
    return '$title ê³¡ì„ ì¢‹ì•„í•¨ì— ì¶”ê°€í–ˆìŠµë‹ˆë‹¤!';
  }

  @override
  String snackbarNowPlaying(String name) {
    return '$name ìž¬ìƒ ì¤‘';
  }

  @override
  String snackbarPlaylistAddedToQueue(String name) {
    return '$name í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ë¥¼ ëŒ€ê¸°ì—´ì— ì¶”ê°€í•¨';
  }

  @override
  String get snackbarPlaylistUpdated => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ì—…ë°ì´íŠ¸ ì™„ë£Œ!';

  @override
  String get snackbarLinkCopied => 'ë§í¬ ë³µì‚¬ë¨';

  @override
  String get snackbarCouldNotOpenLink => 'ë§í¬ë¥¼ ì—´ ìˆ˜ ì—†ìŠµë‹ˆë‹¤';

  @override
  String snackbarSongsAddedToQueue(int count) {
    return '$countê³¡ì„ ë‹¤ìš´ë¡œë“œ ëŒ€ê¸°ì—´ì— ì¶”ê°€í•¨';
  }

  @override
  String get searchHintExplore => 'ì–´ë–¤ ìŒì•…ì„ ë“£ê³  ì‹¶ìœ¼ì‹ ê°€ìš”?';

  @override
  String get searchHintLibrary => 'ë³´ê´€í•¨ ê²€ìƒ‰...';

  @override
  String get searchHintPlaylists => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ê²€ìƒ‰...';

  @override
  String get searchStartTyping => 'ê²€ìƒ‰ì–´ë¥¼ ìž…ë ¥í•˜ì„¸ìš”...';

  @override
  String get searchNoSuggestions => 'ì¶”ì²œ ê²€ìƒ‰ì–´ê°€ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get searchNoResults => 'ê²€ìƒ‰ ê²°ê³¼ê°€ ì—†ìŠµë‹ˆë‹¤.\në‹¤ë¥¸ í‚¤ì›Œë“œë‚˜ ì†ŒìŠ¤ë¥¼ ì‹œë„í•´ ë³´ì„¸ìš”.';

  @override
  String get searchFailed => 'ê²€ìƒ‰ ì‹¤íŒ¨';

  @override
  String get searchDiscover => 'ìƒˆë¡œìš´ ìŒì•…ì„ ì°¾ì•„ë³´ì„¸ìš”...';

  @override
  String get searchSources => 'ì†ŒìŠ¤';

  @override
  String get searchNoPlugins => 'ì„¤ì¹˜ëœ í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get searchTracks => 'ê³¡';

  @override
  String get searchAlbums => 'ì•¨ë²”';

  @override
  String get searchArtists => 'ì•„í‹°ìŠ¤íŠ¸';

  @override
  String get searchPlaylists => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸';

  @override
  String get exploreDiscover => 'ë‘˜ëŸ¬ë³´ê¸°';

  @override
  String get exploreRecently => 'ìµœê·¼ ê°ìƒ';

  @override
  String get exploreLastFmPicks => 'Last.Fm ì¶”ì²œ';

  @override
  String get exploreFailedToLoad => 'ì„¹ì…˜ì„ ë¶ˆëŸ¬ì˜¤ì§€ ëª»í–ˆìŠµë‹ˆë‹¤.';

  @override
  String get libraryTitle => 'ë³´ê´€í•¨';

  @override
  String get libraryEmptyState => 'ë³´ê´€í•¨ì´ ë¹„ì–´ ìžˆìŠµë‹ˆë‹¤. ì¢‹ì•„í•˜ëŠ” ìŒì•…ì„ ì±„ì›Œë³´ì„¸ìš”!';

  @override
  String libraryIn(String playlistName) {
    return '$playlistName ìˆ˜ë¡';
  }

  @override
  String get menuAddToPlaylist => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ì— ì¶”ê°€';

  @override
  String get menuSmartReplace => 'ìŠ¤ë§ˆíŠ¸ êµì²´';

  @override
  String get menuShare => 'ê³µìœ ';

  @override
  String get menuAvailableOffline => 'ì˜¤í”„ë¼ì¸ ì‚¬ìš© ê°€ëŠ¥';

  @override
  String get menuDownload => 'ë‹¤ìš´ë¡œë“œ';

  @override
  String get menuOpenOriginalLink => 'ì›ë³¸ ë§í¬ ì—´ê¸°';

  @override
  String get menuDeleteTrack => 'ì‚­ì œ';

  @override
  String get tooltipRemoveFromLibrary => 'ë³´ê´€í•¨ì—ì„œ ì œê±°';

  @override
  String get tooltipSaveToLibrary => 'ë³´ê´€í•¨ì— ì €ìž¥';

  @override
  String get tooltipOpenOriginalLink => 'ì›ë³¸ ë§í¬ ì—´ê¸°';

  @override
  String get tooltipAvailableOffline => 'ì˜¤í”„ë¼ì¸ ì‚¬ìš© ê°€ëŠ¥';

  @override
  String get tooltipMoreOptions => 'ì¶”ê°€ ì˜µì…˜';

  @override
  String get appuiTitle => 'UI ë° ì„œë¹„ìŠ¤';

  @override
  String get appuiAutoSlideCharts => 'ì°¨íŠ¸ ìžë™ ìŠ¬ë¼ì´ë“œ';

  @override
  String get appuiAutoSlideChartsSubtitle => 'í™ˆ í™”ë©´ì—ì„œ ì°¨íŠ¸ë¥¼ ìžë™ìœ¼ë¡œ ë„˜ê¹ë‹ˆë‹¤.';

  @override
  String get appuiLastFmPicksSubtitle => 'Last.FM ì¶”ì²œ ê³¡ì„ í‘œì‹œí•©ë‹ˆë‹¤. (ë¡œê·¸ì¸ ë° ìž¬ì‹œìž‘ í•„ìš”)';

  @override
  String get appuiNoChartsAvailable => 'í‘œì‹œí•  ì°¨íŠ¸ê°€ ì—†ìŠµë‹ˆë‹¤. ì°¨íŠ¸ ì œê³µ í”ŒëŸ¬ê·¸ì¸ì„ ì„¤ì¹˜í•˜ì„¸ìš”.';

  @override
  String get appuiLoginToLastFm => 'ë¨¼ì € Last.FMì— ë¡œê·¸ì¸í•´ ì£¼ì„¸ìš”.';

  @override
  String get appuiShowInCarousel => 'í™ˆ ìºëŸ¬ì…€ì— í‘œì‹œ';

  @override
  String get countrySettingTitle => 'êµ­ê°€ ë° ì–¸ì–´';

  @override
  String get countrySettingAutoDetect => 'êµ­ê°€ ìžë™ ê°ì§€';

  @override
  String get countrySettingAutoDetectSubtitle => 'ì•± ì‹¤í–‰ ì‹œ êµ­ê°€ë¥¼ ìžë™ìœ¼ë¡œ ê°ì§€í•©ë‹ˆë‹¤.';

  @override
  String get countrySettingCountryLabel => 'êµ­ê°€';

  @override
  String get countrySettingLanguageLabel => 'ì–¸ì–´';

  @override
  String get countrySettingSystemDefault => 'ì‹œìŠ¤í…œ ê¸°ë³¸ê°’';

  @override
  String get downloadSettingTitle => 'ë‹¤ìš´ë¡œë“œ';

  @override
  String get downloadSettingQuality => 'ë‹¤ìš´ë¡œë“œ ìŒì§ˆ';

  @override
  String get downloadSettingQualitySubtitle => 'ë‹¤ìš´ë¡œë“œ ì‹œ ì ìš©í•  ê¸°ë³¸ ìŒì§ˆ ì„¤ì •ìž…ë‹ˆë‹¤.';

  @override
  String get downloadSettingFolder => 'ë‹¤ìš´ë¡œë“œ í´ë”';

  @override
  String get downloadSettingResetFolder => 'ë‹¤ìš´ë¡œë“œ í´ë” ìž¬ì„¤ì •';

  @override
  String get downloadSettingResetFolderSubtitle => 'ê¸°ë³¸ ë‹¤ìš´ë¡œë“œ ê²½ë¡œë¡œ ë³µì›í•©ë‹ˆë‹¤.';

  @override
  String get lastfmTitle => 'Last.FM';

  @override
  String get lastfmScrobbleTracks => 'íŠ¸ëž™ ìŠ¤í¬ë¡œë¸”';

  @override
  String get lastfmScrobbleTracksSubtitle => 'ìž¬ìƒí•œ ê³¡ì„ Last.FM í”„ë¡œí•„ì— ê¸°ë¡í•©ë‹ˆë‹¤.';

  @override
  String get lastfmAuthFirst => 'ë¨¼ì € Last.FM API ì¸ì¦ì„ ì§„í–‰í•˜ì„¸ìš”.';

  @override
  String get lastfmAuthenticatedAs => 'ì¸ì¦ëœ ê³„ì •:';

  @override
  String get lastfmAuthFailed => 'ì¸ì¦ ì‹¤íŒ¨:';

  @override
  String get lastfmNotAuthenticated => 'ì¸ì¦ë˜ì§€ ì•ŠìŒ';

  @override
  String get lastfmSteps =>
      'ì¸ì¦ ë‹¨ê³„:\n1. last.fm ê³„ì • ìƒì„±/ë¡œê·¸ì¸\n2. last.fm/api/account/createì—ì„œ API Key ìƒì„±\n3. API Keyì™€ Secret ìž…ë ¥\n4. \'ì¸ì¦ ì‹œìž‘\' í´ë¦­ í›„ ë¸Œë¼ìš°ì €ì—ì„œ ìŠ¹ì¸\n5. \'ì„¸ì…˜ í‚¤ ì €ìž¥\' í´ë¦­í•˜ì—¬ ì™„ë£Œ';

  @override
  String get lastfmApiKey => 'API Key';

  @override
  String get lastfmApiSecret => 'API Secret';

  @override
  String get lastfmStartAuth => '1. ì¸ì¦ ì‹œìž‘';

  @override
  String get lastfmGetSession => '2. ì„¸ì…˜ í‚¤ ì €ìž¥';

  @override
  String get lastfmRemoveKeys => 'í‚¤ ì‚­ì œ';

  @override
  String get lastfmStartAuthFirst => 'ë¨¼ì € ì¸ì¦ì„ ì‹œìž‘í•˜ê³  ë¸Œë¼ìš°ì €ì—ì„œ ìŠ¹ì¸í•´ ì£¼ì„¸ìš”.';

  @override
  String get localSettingTitle => 'ë¡œì»¬ íŠ¸ëž™';

  @override
  String get localSettingAutoScan => 'ì‹œìž‘ ì‹œ ìžë™ ìŠ¤ìº”';

  @override
  String get localSettingAutoScanSubtitle => 'ì•±ì„ ì—´ ë•Œë§ˆë‹¤ ìƒˆë¡œìš´ ë¡œì»¬ íŒŒì¼ì„ ìŠ¤ìº”í•©ë‹ˆë‹¤.';

  @override
  String get localSettingLastScan => 'ìµœê·¼ ìŠ¤ìº”';

  @override
  String get localSettingNeverScanned => 'ê¸°ë¡ ì—†ìŒ';

  @override
  String get localSettingScanInProgress => 'ìŠ¤ìº” ì¤‘â€¦';

  @override
  String get localSettingScanNowSubtitle => 'ì „ì²´ ë¼ì´ë¸ŒëŸ¬ë¦¬ë¥¼ ìˆ˜ë™ìœ¼ë¡œ ìŠ¤ìº”í•©ë‹ˆë‹¤.';

  @override
  String get localSettingNoFolders => 'ì¶”ê°€ëœ í´ë”ê°€ ì—†ìŠµë‹ˆë‹¤. í´ë”ë¥¼ ì¶”ê°€í•˜ì—¬ ìŠ¤ìº”ì„ ì‹œìž‘í•˜ì„¸ìš”.';

  @override
  String get localSettingAddFolder => 'í´ë” ì¶”ê°€';

  @override
  String get playerSettingTitle => 'í”Œë ˆì´ì–´ ì„¤ì •';

  @override
  String get playerSettingStreamingHeader => 'ìŠ¤íŠ¸ë¦¬ë°';

  @override
  String get playerSettingStreamQuality => 'ìŠ¤íŠ¸ë¦¬ë° ìŒì§ˆ';

  @override
  String get playerSettingStreamQualitySubtitle => 'ì˜¨ë¼ì¸ ìž¬ìƒ ì‹œ ì ìš©í•  ê¸°ë³¸ ë¹„íŠ¸ë ˆì´íŠ¸ìž…ë‹ˆë‹¤.';

  @override
  String get playerSettingQualityLow => 'ë‚®ìŒ';

  @override
  String get playerSettingQualityMedium => 'ì¤‘ê°„';

  @override
  String get playerSettingQualityHigh => 'ë†’ìŒ';

  @override
  String get playerSettingPlaybackHeader => 'ìž¬ìƒ';

  @override
  String get playerSettingAutoPlay => 'ìžë™ ìž¬ìƒ';

  @override
  String get playerSettingAutoPlaySubtitle => 'ëŒ€ê¸°ì—´ì´ ëë‚˜ë©´ ìœ ì‚¬í•œ ê³¡ì„ ìžë™ìœ¼ë¡œ ì¶”ê°€í•©ë‹ˆë‹¤.';

  @override
  String get playerSettingAutoFallback => 'ìžë™ í´ë°± ìž¬ìƒ';

  @override
  String get playerSettingAutoFallbackSubtitle =>
      'ì‚¬ìš© ì¤‘ì¸ í”ŒëŸ¬ê·¸ì¸ì— ì˜¤ë¥˜ê°€ ìžˆì„ ì‹œ ë‹¤ë¥¸ í˜¸í™˜ ì†ŒìŠ¤ë¥¼ ì°¾ìŠµë‹ˆë‹¤.';

  @override
  String get playerSettingCrossfade => 'í¬ë¡œìŠ¤íŽ˜ì´ë“œ';

  @override
  String get playerSettingCrossfadeOff => 'êº¼ì§';

  @override
  String get playerSettingCrossfadeInstant => 'ê³¡ ì „í™˜ ì¦‰ì‹œ';

  @override
  String playerSettingCrossfadeBlend(int seconds) {
    return 'íŠ¸ëž™ ê°„ $secondsì´ˆ íŽ˜ì´ë“œ ì ìš©';
  }

  @override
  String get playerSettingEqualizer => 'ì´í€„ë¼ì´ì €';

  @override
  String get playerSettingEqualizerActive => 'í™œì„±í™”ë¨';

  @override
  String playerSettingEqualizerActivePreset(String preset) {
    return 'í™œì„±í™”ë¨ â€” $preset í”„ë¦¬ì…‹';
  }

  @override
  String get playerSettingEqualizerSubtitle => 'FFmpeg ê¸°ë°˜ 10ë°´ë“œ íŒŒë¼ë©”íŠ¸ë¦­ EQìž…ë‹ˆë‹¤.';

  @override
  String get pluginDefaultsTitle => 'í”ŒëŸ¬ê·¸ì¸ ê¸°ë³¸ ì„¤ì •';

  @override
  String get pluginDefaultsDiscoverHeader => 'ê²€ìƒ‰ ì†ŒìŠ¤';

  @override
  String get pluginDefaultsNoResolver =>
      'ì½˜í…ì¸  í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤. ì†ŒìŠ¤ë¥¼ ì„ íƒí•˜ë ¤ë©´ í”ŒëŸ¬ê·¸ì¸ì„ ì„¤ì¹˜í•˜ì„¸ìš”.';

  @override
  String get pluginDefaultsAutomaticSubtitle => 'ì‚¬ìš© ê°€ëŠ¥í•œ ì²« ë²ˆì§¸ ì†ŒìŠ¤ë¥¼ ì‚¬ìš©í•©ë‹ˆë‹¤.';

  @override
  String get pluginDefaultsPriorityHeader => 'ì†ŒìŠ¤ ìš°ì„ ìˆœìœ„';

  @override
  String get pluginDefaultsNoPriority => 'í”ŒëŸ¬ê·¸ì¸ì„ ë¡œë“œí•˜ë©´ ë“œëž˜ê·¸í•˜ì—¬ ìš°ì„ ìˆœìœ„ë¥¼ ì •í•  ìˆ˜ ìžˆìŠµë‹ˆë‹¤.';

  @override
  String get pluginDefaultsPriorityDesc =>
      'ë“œëž˜ê·¸í•˜ì—¬ ìˆœì„œë¥¼ ë³€ê²½í•˜ì„¸ìš”. ìƒë‹¨ì— ìžˆì„ìˆ˜ë¡ ìž¬ìƒ ì‹œ ë¨¼ì € ì‚¬ìš©ë©ë‹ˆë‹¤.';

  @override
  String get pluginDefaultsLyricsHeader => 'ê°€ì‚¬ ìš°ì„ ìˆœìœ„';

  @override
  String get pluginDefaultsLyricsNone => 'ì„¤ì¹˜ëœ ê°€ì‚¬ ì†ŒìŠ¤ê°€ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get pluginDefaultsLyricsDesc => 'ê°€ì‚¬ë¥¼ ê°€ì ¸ì˜¬ ì„œë¹„ìŠ¤ì˜ ìˆœì„œë¥¼ ì •í•˜ì„¸ìš”.';

  @override
  String get pluginDefaultsSuggestionsHeader => 'ê²€ìƒ‰ì–´ ì¶”ì²œ';

  @override
  String get pluginDefaultsSuggestionsNone => 'ì„¤ì¹˜ëœ ì¶”ì²œ ê²€ìƒ‰ì–´ ì†ŒìŠ¤ê°€ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlyTitle => 'ì—†ìŒ';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlySubtitle => 'ê²€ìƒ‰ ê¸°ë¡ë§Œ ì‚¬ìš©í•©ë‹ˆë‹¤.';

  @override
  String get storageSettingTitle => 'ì €ìž¥ê³µê°„';

  @override
  String get storageClearHistoryEvery => 'ê¸°ë¡ ì‚­ì œ ì£¼ê¸°';

  @override
  String get storageClearHistorySubtitle => 'ì¼ì • ê¸°ê°„ì´ ì§€ë‚œ ì²­ì·¨ ê¸°ë¡ì„ ìžë™ìœ¼ë¡œ ì‚­ì œí•©ë‹ˆë‹¤.';

  @override
  String storageDays(int count) {
    return '$countì¼';
  }

  @override
  String storageBackupCreatedAt(String path) {
    return 'ë°±ì—… ìƒì„± ìœ„ì¹˜: $path';
  }

  @override
  String storageBackupShareFailed(String error) {
    return 'ë°±ì—… ê³µìœ  ì‹¤íŒ¨: $error';
  }

  @override
  String get storageRestoreBackup => 'ë°±ì—… ë³µêµ¬';

  @override
  String get storageRestoreBackupSubtitle => 'ë°±ì—… íŒŒì¼ë¡œë¶€í„° ë°ì´í„°ì™€ ì„¤ì •ì„ ë³µì›í•©ë‹ˆë‹¤.';

  @override
  String get storageAutoBackup => 'ìžë™ ë°±ì—…';

  @override
  String get storageAutoLyrics => 'ê°€ì‚¬ ìžë™ ì €ìž¥';

  @override
  String get storageAutoLyricsSubtitle => 'ìž¬ìƒ ì‹œ ê°€ì‚¬ë¥¼ ìžë™ìœ¼ë¡œ ê¸°ê¸°ì— ì €ìž¥í•©ë‹ˆë‹¤.';

  @override
  String get storageResetApp => 'ì•± ì´ˆê¸°í™”';

  @override
  String get storageResetConfirmTitle => 'ì´ˆê¸°í™” í™•ì¸';

  @override
  String get storageResetButton => 'ì´ˆê¸°í™”';

  @override
  String get storageRestoreOptionsTitle => 'ë³µêµ¬ ì˜µì…˜';

  @override
  String get storageRestoreContinue => 'ê³„ì†';

  @override
  String get storageRestoreConfirmTitle => 'ë³µêµ¬ ì§„í–‰ í™•ì¸';

  @override
  String get storageRestoreYes => 'ë„¤, ë³µêµ¬í•©ë‹ˆë‹¤';

  @override
  String get storageRestoring => 'ë°ì´í„°ë¥¼ ë³µêµ¬í•˜ëŠ” ì¤‘â€¦\nìž ì‹œë§Œ ê¸°ë‹¤ë ¤ ì£¼ì„¸ìš”.';

  @override
  String get storageRestoreFailedTitle => 'ë³µêµ¬ ì‹¤íŒ¨';

  @override
  String get updateSettingTitle => 'ì—…ë°ì´íŠ¸';

  @override
  String get updateCheckForUpdates => 'ì—…ë°ì´íŠ¸ í™•ì¸';

  @override
  String get updateCheckSubtitle => 'ìµœì‹  ë²„ì „ì´ ìžˆëŠ”ì§€ í™•ì¸í•©ë‹ˆë‹¤.';

  @override
  String get updateAutoNotify => 'ì—…ë°ì´íŠ¸ ìžë™ ì•Œë¦¼';

  @override
  String get updateAutoNotifySubtitle => 'ìƒˆ ë²„ì „ì´ ìžˆì„ ì‹œ ì•± ì‹œìž‘ ì‹œ ì•Œë ¤ì¤ë‹ˆë‹¤.';

  @override
  String get updateCheckTitle => 'ë²„ì „ í™•ì¸';

  @override
  String get updateUpToDate => 'ìµœì‹  ë²„ì „ìž…ë‹ˆë‹¤!';

  @override
  String get updateViewPreRelease => 'ìµœì‹  í”„ë¦¬ë¦´ë¦¬ì¦ˆ í™•ì¸';

  @override
  String updateCurrentVersion(String curr, String build) {
    return 'í˜„ìž¬ ë²„ì „: $curr + $build';
  }

  @override
  String get updateNewVersionAvailable => 'ìƒˆë¡œìš´ ë²„ì „ì˜ ViberrrðŸŒ¸ê°€ ì¶œì‹œë˜ì—ˆìŠµë‹ˆë‹¤!';

  @override
  String updateVersion(String ver, String build) {
    return 'ë²„ì „: $ver+$build';
  }

  @override
  String get updateDownloadNow => 'ì§€ê¸ˆ ë‹¤ìš´ë¡œë“œ';

  @override
  String get updateChecking => 'ì—…ë°ì´íŠ¸ í™•ì¸ ì¤‘...';

  @override
  String get timerTitle => 'ì·¨ì¹¨ ì˜ˆì•½';

  @override
  String get timerInterludeMessage => 'ìž ì‹œ í›„ ìŒì•…ì´ ë©ˆì¶¥ë‹ˆë‹¤â€¦';

  @override
  String get timerHours => 'ì‹œê°„';

  @override
  String get timerMinutes => 'ë¶„';

  @override
  String get timerSeconds => 'ì´ˆ';

  @override
  String get timerStop => 'íƒ€ì´ë¨¸ ì¤‘ì§€';

  @override
  String get timerFinishedMessage => 'ìŒì•…ì´ ë©ˆì·„ìŠµë‹ˆë‹¤. ì¢‹ì€ ê¿ˆ ê¾¸ì„¸ìš” ðŸ¥°.';

  @override
  String get timerGotIt => 'í™•ì¸';

  @override
  String get timerSetTimeError => 'ì‹œê°„ì„ ì„¤ì •í•´ ì£¼ì„¸ìš”';

  @override
  String get timerStart => 'íƒ€ì´ë¨¸ ì‹œìž‘';

  @override
  String get notificationsTitle => 'ì•Œë¦¼';

  @override
  String get recentsTitle => 'ê°ìƒ ê¸°ë¡';

  @override
  String playlistByCreator(String creator) {
    return '$creator ìž‘ì„±';
  }

  @override
  String get playlistYou => 'ì‚¬ìš©ìž';

  @override
  String get pluginManagerTitle => 'í”ŒëŸ¬ê·¸ì¸';

  @override
  String get pluginManagerEmpty => 'ì„¤ì¹˜ëœ í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤.\n+ ì•„ì´ì½˜ì„ ëˆŒëŸ¬ .bex íŒŒì¼ì„ ì¶”ê°€í•˜ì„¸ìš”.';

  @override
  String get pluginManagerFilterAll => 'ì „ì²´';

  @override
  String get pluginManagerFilterContent => 'ì½˜í…ì¸  ì†ŒìŠ¤';

  @override
  String get pluginManagerFilterCharts => 'ì°¨íŠ¸ ì œê³µ';

  @override
  String get pluginManagerFilterLyrics => 'ê°€ì‚¬ ì œê³µ';

  @override
  String get pluginManagerFilterSuggestions => 'ê²€ìƒ‰ì–´ ì¶”ì²œ';

  @override
  String get pluginManagerFilterImporters => 'ë°ì´í„° ê°€ì ¸ì˜¤ê¸°';

  @override
  String get pluginManagerTooltipRefresh => 'ìƒˆë¡œê³ ì¹¨';

  @override
  String get pluginManagerTooltipInstall => 'í”ŒëŸ¬ê·¸ì¸ ì„¤ì¹˜';

  @override
  String get pluginManagerNoMatch => 'ì¼ì¹˜í•˜ëŠ” í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String pluginManagerPickFailed(String error) {
    return 'íŒŒì¼ ì„ íƒ ì‹¤íŒ¨: $error';
  }

  @override
  String get pluginManagerInstalling => 'í”ŒëŸ¬ê·¸ì¸ ì„¤ì¹˜ ì¤‘...';

  @override
  String get pluginManagerTypeContentResolver => 'ì½˜í…ì¸  ë¦¬ì¡¸ë²„';

  @override
  String get pluginManagerTypeChartProvider => 'ì°¨íŠ¸ ì œê³µìž';

  @override
  String get pluginManagerTypeLyricsProvider => 'ê°€ì‚¬ ì œê³µìž';

  @override
  String get pluginManagerTypeSuggestionProvider => 'ê²€ìƒ‰ì–´ ì¶”ì²œ';

  @override
  String get pluginManagerTypeContentImporter => 'ì½˜í…ì¸  ìž„í¬í„°';

  @override
  String get pluginManagerDeleteTitle => 'í”ŒëŸ¬ê·¸ì¸ ì‚­ì œ';

  @override
  String pluginManagerDeleteMessage(String name) {
    return '\"$name\"ì„(ë¥¼) ì •ë§ ì‚­ì œí•˜ì‹œê² ìŠµë‹ˆê¹Œ?';
  }

  @override
  String get pluginManagerDeleteAction => 'ì‚­ì œ';

  @override
  String get pluginManagerCancel => 'ì·¨ì†Œ';

  @override
  String get pluginManagerEnablePlugin => 'í”ŒëŸ¬ê·¸ì¸ í™œì„±í™”';

  @override
  String get pluginManagerUnloadPlugin => 'í”ŒëŸ¬ê·¸ì¸ í•´ì œ';

  @override
  String get pluginManagerDeleting => 'ì‚­ì œ ì¤‘...';

  @override
  String get pluginManagerApiKeysTitle => 'API í‚¤';

  @override
  String get pluginManagerApiKeysSaved => 'API í‚¤ ì €ìž¥ë¨';

  @override
  String get pluginManagerSave => 'ì €ìž¥';

  @override
  String get pluginManagerDetailVersion => 'ë²„ì „';

  @override
  String get pluginManagerDetailType => 'ìœ í˜•';

  @override
  String get pluginManagerDetailPublisher => 'ê²Œì‹œìž';

  @override
  String get pluginManagerDetailLastUpdated => 'ìµœê·¼ ì—…ë°ì´íŠ¸';

  @override
  String get pluginManagerDetailCreated => 'ìƒì„±ì¼';

  @override
  String get pluginManagerDetailHomepage => 'í™ˆíŽ˜ì´ì§€';

  @override
  String get pluginManagerDeleteStorageTitle => 'ë°ì´í„°ë„ ì‚­ì œí•˜ì‹œê² ìŠµë‹ˆê¹Œ?';

  @override
  String pluginManagerDeleteStorageMessage(String name) {
    return '\"$name\"ì— ì €ìž¥ëœ API í‚¤ì™€ ì„¤ì • ë°ì´í„°ë„ ì‚­ì œí• ê¹Œìš”?';
  }

  @override
  String get pluginManagerDeleteStorageKeep => 'ë°ì´í„° ìœ ì§€';

  @override
  String get pluginManagerDeleteStorageRemove => 'ë°ì´í„° ì‚­ì œ';

  @override
  String get segmentsSheetTitle => 'êµ¬ê°„ ì •ë³´';

  @override
  String get segmentsSheetEmpty => 'ì‚¬ìš© ê°€ëŠ¥í•œ êµ¬ê°„ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get segmentsSheetUntitled => 'ì œëª© ì—†ëŠ” êµ¬ê°„';

  @override
  String get smartReplaceTitle => 'ìŠ¤ë§ˆíŠ¸ êµì²´';

  @override
  String smartReplaceSubtitle(String title) {
    return '\"$title\" íŠ¸ëž™ì„ ëŒ€ì²´í•  ìž¬ìƒ ê°€ëŠ¥í•œ ê³¡ì„ ì°¾ì•„ í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ì •ë³´ë¥¼ ì—…ë°ì´íŠ¸í•©ë‹ˆë‹¤.';
  }

  @override
  String get smartReplaceClose => 'ë‹«ê¸°';

  @override
  String get smartReplaceNoMatch => 'ëŒ€ì²´ í•­ëª©ì„ ì°¾ì§€ ëª»í•¨';

  @override
  String get smartReplaceNoMatchSubtitle => 'ë¡œë“œëœ í”ŒëŸ¬ê·¸ì¸ ì¤‘ ì¶©ë¶„ížˆ ì¼ì¹˜í•˜ëŠ” ê³¡ì´ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get smartReplaceBestMatch => 'ê°€ìž¥ ìœ ì‚¬í•œ ê³¡';

  @override
  String get smartReplaceSearchFailed => 'ê²€ìƒ‰ ì‹¤íŒ¨';

  @override
  String smartReplaceApplyFailed(String error) {
    return 'êµì²´ ì‹¤íŒ¨: $error';
  }

  @override
  String smartReplaceApplied(String queue) {
    return 'ëŒ€ì²´ ê³¡ì´ ì ìš©ë˜ì—ˆìŠµë‹ˆë‹¤$queue.';
  }

  @override
  String get smartReplaceQueueUpdated => ' (ëŒ€ê¸°ì—´ í¬í•¨)';

  @override
  String get playerUnknownQueue => 'ì•Œ ìˆ˜ ì—†ìŒ';

  @override
  String playerLiked(String title) {
    return '$title ê³¡ì„ ì¢‹ì•„í•¨ì— ì¶”ê°€í–ˆìŠµë‹ˆë‹¤!';
  }

  @override
  String playerUnliked(String title) {
    return '$title ê³¡ì„ ì¢‹ì•„í•¨ì—ì„œ í•´ì œí–ˆìŠµë‹ˆë‹¤!';
  }

  @override
  String get offlineNoDownloads => 'ë‹¤ìš´ë¡œë“œí•œ ê³¡ ì—†ìŒ';

  @override
  String get offlineTitle => 'ì˜¤í”„ë¼ì¸';

  @override
  String get offlineSearchHint => 'ë‚´ ê³¡ ê²€ìƒ‰...';

  @override
  String get offlineRefreshTooltip => 'ëª©ë¡ ìƒˆë¡œê³ ì¹¨';

  @override
  String get offlineCloseSearch => 'ê²€ìƒ‰ ë‹«ê¸°';

  @override
  String get offlineSearchTooltip => 'ê²€ìƒ‰';

  @override
  String get offlineOpenFailed => 'ì˜¤í”„ë¼ì¸ íŠ¸ëž™ì„ ì—´ ìˆ˜ ì—†ìŠµë‹ˆë‹¤. ìƒˆë¡œê³ ì¹¨ í›„ ë‹¤ì‹œ ì‹œë„í•´ ì£¼ì„¸ìš”.';

  @override
  String get offlinePlayFailed => 'ìž¬ìƒí•  ìˆ˜ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String albumViewTrackCount(int count) {
    return 'ê³¡ $countê°œ';
  }

  @override
  String get albumViewLoadFailed => 'ì•¨ë²” ì •ë³´ë¥¼ ë¶ˆëŸ¬ì˜¤ì§€ ëª»í–ˆìŠµë‹ˆë‹¤';

  @override
  String get aboutCraftingSubtitle => 'ì½”ë“œë¡œ ìŒì•…ì  ê°ì„±ì„ ë§Œë“­ë‹ˆë‹¤.';

  @override
  String get aboutFollowGitHub => 'GitHub íŒ”ë¡œìš°';

  @override
  String get aboutSendInquiry => 'ë¹„ì¦ˆë‹ˆìŠ¤ ë¬¸ì˜';

  @override
  String get aboutCreativeHighlights => 'ì—…ë°ì´íŠ¸ ë° ì£¼ìš” ì†Œì‹';

  @override
  String get aboutTipQuote => 'Viberrrê°€ ë§ˆìŒì— ë“œì‹œë‚˜ìš”? ì†Œì¤‘í•œ í›„ì›ì´ ë” ë©‹ì§„ ë°œì „ì„ ë§Œë“­ë‹ˆë‹¤. ðŸŒ¸';

  @override
  String get aboutTipButton => 'í›„ì›í•˜ê¸°';

  @override
  String get aboutTipDesc => 'ì§€ì†ì ì¸ ì•± ê°œì„ ì— íž˜ì„ ë³´íƒœì£¼ì„¸ìš”.';

  @override
  String get aboutGitHub => 'GitHub';

  @override
  String get songInfoSectionDetails => 'ê³¡ ì •ë³´';

  @override
  String get songInfoSectionTechnical => 'ê¸°ìˆ ì  ì •ë³´';

  @override
  String get songInfoSectionActions => 'ìž‘ì—…';

  @override
  String get songInfoLabelTitle => 'ì œëª©';

  @override
  String get songInfoLabelArtist => 'ì•„í‹°ìŠ¤íŠ¸';

  @override
  String get songInfoLabelAlbum => 'ì•¨ë²”';

  @override
  String get songInfoLabelDuration => 'ê¸¸ì´';

  @override
  String get songInfoLabelSource => 'ì†ŒìŠ¤';

  @override
  String get songInfoLabelMediaId => 'ë¯¸ë””ì–´ ID';

  @override
  String get songInfoLabelPluginId => 'í”ŒëŸ¬ê·¸ì¸ ID';

  @override
  String get songInfoCopyId => 'ID ë³µì‚¬';

  @override
  String get songInfoCopyLink => 'ë§í¬ ë³µì‚¬';

  @override
  String get songInfoOpenBrowser => 'ë¸Œë¼ìš°ì €ì—ì„œ ì—´ê¸°';

  @override
  String get songInfoIdCopied => 'ë¯¸ë””ì–´ ID ë³µì‚¬ë¨';

  @override
  String get songInfoLinkCopied => 'ë§í¬ ë³µì‚¬ë¨';

  @override
  String get songInfoNoLink => 'ì‚¬ìš© ê°€ëŠ¥í•œ ë§í¬ ì—†ìŒ';

  @override
  String get songInfoOpenFailed => 'ë§í¬ë¥¼ ì—´ì§€ ëª»í–ˆìŠµë‹ˆë‹¤';

  @override
  String get songInfoUpdateMetadata => 'ìµœì‹  ë©”íƒ€ë°ì´í„° ê°€ì ¸ì˜¤ê¸°';

  @override
  String get songInfoMetadataUpdated => 'ì •ë³´ ì—…ë°ì´íŠ¸ ì™„ë£Œ';

  @override
  String get songInfoMetadataUpdateFailed => 'ì •ë³´ ì—…ë°ì´íŠ¸ ì‹¤íŒ¨';

  @override
  String get songInfoMetadataUnavailable => 'ì´ ì†ŒìŠ¤ëŠ” ì •ë³´ ìƒˆë¡œê³ ì¹¨ì„ ì§€ì›í•˜ì§€ ì•ŠìŠµë‹ˆë‹¤';

  @override
  String get songInfoSearchTitle => 'ì´ ë…¸ëž˜ë¡œ ê²€ìƒ‰';

  @override
  String get songInfoSearchArtist => 'ì´ ì•„í‹°ìŠ¤íŠ¸ë¡œ ê²€ìƒ‰';

  @override
  String get songInfoSearchAlbum => 'ì´ ì•¨ë²”ìœ¼ë¡œ ê²€ìƒ‰';

  @override
  String get eqTitle => 'ì´í€„ë¼ì´ì €';

  @override
  String get chartNoItems => 'ì°¨íŠ¸ ë°ì´í„°ê°€ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get chartLoadFailed => 'ì°¨íŠ¸ë¥¼ ë¶ˆëŸ¬ì˜¤ì§€ ëª»í–ˆìŠµë‹ˆë‹¤';

  @override
  String get chartPlay => 'ìž¬ìƒ';

  @override
  String get chartResolving => 'ê³¡ ë§¤ì¹­ ì¤‘';

  @override
  String get chartReady => 'ì¤€ë¹„ ì™„ë£Œ';

  @override
  String get chartAddToPlaylist => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ì— ì¶”ê°€';

  @override
  String get chartNoResolver => 'ìž¬ìƒì„ ìœ„í•œ ì½˜í…ì¸  í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get chartResolveFailed => 'ê³¡ì„ ì°¾ì§€ ëª»í•´ ì§ì ‘ ê²€ìƒ‰ìœ¼ë¡œ ì „í™˜í•©ë‹ˆë‹¤...';

  @override
  String get chartNoResolverAdd => 'ì„¤ì¹˜ëœ í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get chartNoMatch => 'ì¼ì¹˜í•˜ëŠ” ê³¡ì´ ì—†ìŠµë‹ˆë‹¤. ìˆ˜ë™ ê²€ìƒ‰ì„ ì‚¬ìš©í•´ ì£¼ì„¸ìš”.';

  @override
  String get chartStatPeak => 'ìµœê³ ';

  @override
  String get chartStatWeeks => 'ì£¼ê°„';

  @override
  String get chartStatChange => 'ë³€ë™';

  @override
  String menuSharePreparing(String title) {
    return '$title ê³µìœ  ì¤€ë¹„ ì¤‘...';
  }

  @override
  String get menuOpenLinkFailed => 'ë§í¬ë¥¼ ì—´ ìˆ˜ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get localMusicFolders => 'ìŒì•… í´ë”';

  @override
  String get localMusicRemoveFolder => 'í´ë” ì œê±°';

  @override
  String get localMusicCloseSearch => 'ê²€ìƒ‰ ë‹«ê¸°';

  @override
  String get localMusicOpenSearch => 'ê²€ìƒ‰';

  @override
  String get localMusicNoMusicFound => 'ë¡œì»¬ ìŒì•…ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get localMusicNoSearchResults => 'ê²€ìƒ‰ ê²°ê³¼ê°€ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String localMusicTrackCount(int count) {
    return 'ê³¡ $countê°œ';
  }

  @override
  String get importSongsTitle => 'ê³¡ ê°€ì ¸ì˜¤ê¸°';

  @override
  String get importNoPluginsLoaded =>
      'ê°€ì ¸ì˜¤ê¸° í”ŒëŸ¬ê·¸ì¸ì´ ì—†ìŠµë‹ˆë‹¤. ì™¸ë¶€ í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ë¥¼ ê°€ì ¸ì˜¤ë ¤ë©´ í”ŒëŸ¬ê·¸ì¸ì„ ì„¤ì¹˜í•˜ì„¸ìš”.';

  @override
  String get importViberrrFiles => 'Viberrr íŒŒì¼ ê°€ì ¸ì˜¤ê¸°';

  @override
  String get importM3UFiles => 'M3U í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ê°€ì ¸ì˜¤ê¸°';

  @override
  String get importM3UNameDialogTitle => 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ì´ë¦„';

  @override
  String get importM3UNameHint => 'ì´ë¦„ì„ ìž…ë ¥í•˜ì„¸ìš”';

  @override
  String get importM3UNoTracks => 'M3U íŒŒì¼ì—ì„œ ìœ íš¨í•œ ê³¡ì„ ì°¾ì§€ ëª»í–ˆìŠµë‹ˆë‹¤.';

  @override
  String get importNoteTitle => 'ì£¼ì˜';

  @override
  String get importNoteMessage =>
      'Viberrrì—ì„œ ìƒì„±í•œ íŒŒì¼ë§Œ ì •ìƒì ìœ¼ë¡œ ê°€ì ¸ì˜¬ ìˆ˜ ìžˆìŠµë‹ˆë‹¤. ê³„ì†í•˜ì‹œê² ìŠµë‹ˆê¹Œ?';

  @override
  String get importTitle => 'ê°€ì ¸ì˜¤ê¸°';

  @override
  String get importCheckingUrl => 'URL í™•ì¸ ì¤‘...';

  @override
  String get importFetchingTracks => 'ê³¡ ëª©ë¡ ê°€ì ¸ì˜¤ëŠ” ì¤‘...';

  @override
  String get importSavingToLibrary => 'ë³´ê´€í•¨ì— ì €ìž¥ ì¤‘...';

  @override
  String get importPasteUrlHint => 'ê°€ì ¸ì˜¬ í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ë˜ëŠ” ì•¨ë²” URL ìž…ë ¥';

  @override
  String get importAction => 'ê°€ì ¸ì˜¤ê¸°';

  @override
  String importTrackCount(int count) {
    return 'ê³¡ $countê°œ';
  }

  @override
  String importResolvingProgress(int done, int total) {
    return 'ë§¤ì¹­ ì¤‘: $done / $total';
  }

  @override
  String importSaveTracks(int count) {
    return '$countê³¡ ì €ìž¥';
  }

  @override
  String importTracksSaved(int count) {
    return '$countê³¡ ì €ìž¥ë¨!';
  }

  @override
  String get importDone => 'ì™„ë£Œ';

  @override
  String get importMore => 'ì¶”ê°€ ê°€ì ¸ì˜¤ê¸°';

  @override
  String get importUnknownError => 'ì•Œ ìˆ˜ ì—†ëŠ” ì˜¤ë¥˜';

  @override
  String get importTryAgain => 'ë‹¤ì‹œ ì‹œë„';

  @override
  String get importSkipTrack => 'ì´ íŠ¸ëž™ ê±´ë„ˆë›°ê¸°';

  @override
  String get importMatchOptions => 'ë§¤ì¹˜ ì˜µì…˜';

  @override
  String get importSkipped => 'ê±´ë„ˆëœ€';

  @override
  String get importReorderTip => 'ê¸¸ê²Œ ëˆŒëŸ¬ ìˆœì„œë¥¼ ë³€ê²½í•˜ì„¸ìš”';

  @override
  String get importErrorCannotHandleUrl => 'ì´ í”ŒëŸ¬ê·¸ì¸ì´ ì²˜ë¦¬í•  ìˆ˜ ì—†ëŠ” URLìž…ë‹ˆë‹¤.';

  @override
  String get importErrorUnexpectedResponse => 'í”ŒëŸ¬ê·¸ì¸ì—ì„œ ì˜ˆìƒì¹˜ ëª»í•œ ì‘ë‹µì„ ë°›ì•˜ìŠµë‹ˆë‹¤.';

  @override
  String importErrorFailedToCheck(String error) {
    return 'URL í™•ì¸ ì‹¤íŒ¨: $error';
  }

  @override
  String importErrorFailedToFetchInfo(String error) {
    return 'ì •ë³´ ê°€ì ¸ì˜¤ê¸° ì‹¤íŒ¨: $error';
  }

  @override
  String importErrorFailedToFetchTracks(String error) {
    return 'ê³¡ ê°€ì ¸ì˜¤ê¸° ì‹¤íŒ¨: $error';
  }

  @override
  String importErrorFailedToSave(String error) {
    return 'í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ ì €ìž¥ ì‹¤íŒ¨: $error';
  }

  @override
  String get playlistPinToTop => 'ë§¨ ìœ„ì— ê³ ì •';

  @override
  String get playlistUnpin => 'ê³ ì • í•´ì œ';

  @override
  String get snackbarInvalidFileFormat => 'ìœ íš¨í•˜ì§€ ì•Šì€ íŒŒì¼ í˜•ì‹';

  @override
  String get snackbarProcessingFile => 'íŒŒì¼ ì²˜ë¦¬ ì¤‘...';

  @override
  String get pluginManagerTabInstalled => 'ì„¤ì¹˜ë¨';

  @override
  String get pluginManagerTabStore => 'í”ŒëŸ¬ê·¸ì¸ ìŠ¤í† ì–´';

  @override
  String get pluginManagerSelectPackage => 'í”ŒëŸ¬ê·¸ì¸ íŒ¨í‚¤ì§€(.bex) ì„ íƒ';

  @override
  String get pluginManagerOutdatedManifest => 'ì˜¤ëž˜ëœ ë²„ì „ì˜ í”ŒëŸ¬ê·¸ì¸ìž…ë‹ˆë‹¤. ì—…ë°ì´íŠ¸ë¥¼ ê¶Œìž¥í•©ë‹ˆë‹¤.';

  @override
  String get pluginManagerStatusActive => 'í™œì„±';

  @override
  String get pluginManagerStatusInactive => 'ë¹„í™œì„±';

  @override
  String get pluginRepositoryAddTitle => 'ì €ìž¥ì†Œ ì¶”ê°€';

  @override
  String get pluginRepositoryAddSubtitle => 'í”ŒëŸ¬ê·¸ì¸ ì €ìž¥ì†Œ JSON URLì„ ìž…ë ¥í•˜ì„¸ìš”.';

  @override
  String get pluginRepositoryAddAction => 'ì €ìž¥ì†Œ ì¶”ê°€';

  @override
  String get pluginRepositoryTitle => 'í”ŒëŸ¬-ê·¸ì¸ ì €ìž¥ì†Œ';

  @override
  String get pluginRepositorySubtitle => 'ì›ê²© ì €ìž¥ì†Œë¥¼ ì¶”ê°€í•˜ì—¬ íƒìƒ‰í•˜ì„¸ìš”.';

  @override
  String get pluginRepositoryEmpty => 'ì¶”ê°€ëœ ì €ìž¥ì†Œê°€ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get pluginRepositoryUnknownUpdate => 'ì—…ë°ì´íŠ¸ ì •ë³´ ì—†ìŒ';

  @override
  String get pluginRepositoryNoDescription => 'ì„¤ëª…ì´ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get pluginRepositoryUrlCopied => 'í´ë¦½ë³´ë“œì— ë³µì‚¬ë¨';

  @override
  String pluginRepositoryPluginsCount(int count) {
    return 'í”ŒëŸ¬ê·¸ì¸ $countê°œ';
  }

  @override
  String pluginRepositoryUpdatedOn(String date) {
    return '$date ì—…ë°ì´íŠ¸ë¨';
  }

  @override
  String pluginRepositoryAvailableCount(int count) {
    return '$countê°œì˜ í”ŒëŸ¬ê·¸ì¸ ì„¤ì¹˜ ê°€ëŠ¥';
  }

  @override
  String get pluginRepositoryOutdatedManifest => 'ë§¤ë‹ˆíŽ˜ìŠ¤íŠ¸ ë²„ì „ì´ ë‚®ì•„ ê¸°ëŠ¥ì´ ì œí•œë  ìˆ˜ ìžˆìŠµë‹ˆë‹¤.';

  @override
  String get pluginRepositoryUnknownPublisher => 'ì•Œ ìˆ˜ ì—†ëŠ” ê²Œì‹œìž';

  @override
  String get pluginRepositoryActionRetry => 'ë‹¤ì‹œ ì‹œë„';

  @override
  String get pluginRepositoryActionOutdated => 'ì—…ë°ì´íŠ¸ í•„ìš”';

  @override
  String get pluginRepositoryActionInstalled => 'ì„¤ì¹˜ë¨';

  @override
  String get pluginRepositoryActionInstall => 'ì„¤ì¹˜';

  @override
  String get pluginRepositoryActionUnavailable => 'ì‚¬ìš© ë¶ˆê°€';

  @override
  String get pluginRepositoryInstallFailed => 'ì„¤ì¹˜ì— ì‹¤íŒ¨í–ˆìŠµë‹ˆë‹¤.';

  @override
  String pluginRepositoryDownloadFailed(String name) {
    return '$name ë‹¤ìš´ë¡œë“œ ì‹¤íŒ¨.';
  }

  @override
  String get pluginRepositoryErrorLoad => 'ì €ìž¥ì†Œë¥¼ ë¶ˆëŸ¬ì˜¬ ìˆ˜ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get pluginRepositoryErrorInvalid => 'ìž˜ëª»ëœ ì €ìž¥ì†Œ íŒŒì¼ í˜•ì‹ìž…ë‹ˆë‹¤.';

  @override
  String get pluginRepositoryErrorRemove => 'ì €ìž¥ì†Œ ì œê±°ì— ì‹¤íŒ¨í–ˆìŠµë‹ˆë‹¤.';

  @override
  String smartReplaceAppliedPlaylistsSummary(int count, String queue) {
    return '$countê°œì˜ í”Œë ˆì´ë¦¬ìŠ¤íŠ¸ì—ì„œ ê³¡ì´ êµì²´ë˜ì—ˆìŠµë‹ˆë‹¤$queue.';
  }

  @override
  String get lyricsSearchFieldLabel => 'ê°€ì‚¬ ê²€ìƒ‰...';

  @override
  String get lyricsSearchEmptyPrompt => 'ê³¡ëª… ë˜ëŠ” ì•„í‹°ìŠ¤íŠ¸ëª…ì„ ìž…ë ¥í•´ ê°€ì‚¬ë¥¼ ì°¾ìœ¼ì„¸ìš”.';

  @override
  String lyricsSearchNoResults(String query) {
    return '\"$query\"ì— ëŒ€í•œ ê°€ì‚¬ê°€ ì—†ìŠµë‹ˆë‹¤';
  }

  @override
  String get lyricsSearchApplied => 'ê°€ì‚¬ ì ìš© ì™„ë£Œ';

  @override
  String get lyricsSearchFetchFailed => 'ê°€ì‚¬ë¥¼ ê°€ì ¸ì˜¤ì§€ ëª»í–ˆìŠµë‹ˆë‹¤';

  @override
  String get lyricsSearchPreview => 'ë¯¸ë¦¬ë³´ê¸°';

  @override
  String get lyricsSearchPreviewTooltip => 'ê°€ì‚¬ ë¯¸ë¦¬ë³´ê¸°';

  @override
  String get lyricsSearchSynced => 'ë™ê¸°í™”ë¨';

  @override
  String get lyricsSearchPreviewLoadFailed => 'ê°€ì‚¬ë¥¼ ë¶ˆëŸ¬ì˜¤ì§€ ëª»í–ˆìŠµë‹ˆë‹¤.';

  @override
  String get lyricsSearchApplyAction => 'ê°€ì‚¬ ì ìš©';

  @override
  String get lyricsSettingsSearchTitle => 'ì»¤ìŠ¤í…€ ê°€ì‚¬ ê²€ìƒ‰';

  @override
  String get lyricsSettingsSearchSubtitle => 'ì˜¨ë¼ì¸ì—ì„œ ë‹¤ë¥¸ ê°€ì‚¬ ì°¾ê¸°';

  @override
  String get lyricsSettingsSyncTitle => 'ë™ê¸°í™” ì¡°ì ˆ (ì§€ì—°/ì˜¤í”„ì…‹)';

  @override
  String get lyricsSettingsSyncSubtitle => 'ê°€ì‚¬ ì‹±í¬ê°€ ë§žì§€ ì•Šì„ ë•Œ ìˆ˜ì •í•˜ì„¸ìš”';

  @override
  String get lyricsSettingsSaveTitle => 'ì˜¤í”„ë¼ì¸ ì €ìž¥';

  @override
  String get lyricsSettingsSaveSubtitle => 'ê°€ì‚¬ë¥¼ ê¸°ê¸°ì— ì €ìž¥í•©ë‹ˆë‹¤';

  @override
  String get lyricsSettingsDeleteTitle => 'ì €ìž¥ëœ ê°€ì‚¬ ì‚­ì œ';

  @override
  String get lyricsSettingsDeleteSubtitle => 'ì €ìž¥ëœ ì˜¤í”„ë¼ì¸ ê°€ì‚¬ ë°ì´í„° ì‚­ì œ';

  @override
  String get lyricsSyncTapToReset => 'ì´ˆê¸°í™”í•˜ë ¤ë©´ íƒ­í•˜ì„¸ìš”';

  @override
  String get upNextTitle => 'ë‹¤ìŒ ìž¬ìƒ ì˜ˆì •';

  @override
  String upNextItemsInQueue(int count) {
    return 'ëŒ€ê¸°ì—´ì— $countê³¡ ìžˆìŒ';
  }

  @override
  String get tooltipCopyToClipboard => 'í´ë¦½ë³´ë“œì— ë³µì‚¬';

  @override
  String get snackbarCopiedToClipboard => 'ë³µì‚¬ë˜ì—ˆìŠµë‹ˆë‹¤';

  @override
  String get tooltipSongInfo => 'ê³¡ ì •ë³´';

  @override
  String get snackbarCannotDeletePlayingSong => 'í˜„ìž¬ ìž¬ìƒ ì¤‘ì¸ ê³¡ì€ ì‚­ì œí•  ìˆ˜ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get playerLoopOff => 'ë°˜ë³µ ì•ˆ í•¨';

  @override
  String get playerLoopOne => 'í•œ ê³¡ ë°˜ë³µ';

  @override
  String get playerLoopAll => 'ì „ì²´ ë°˜ë³µ';

  @override
  String get snackbarOpeningAlbumPage => 'ì›ë³¸ ì•¨ë²” íŽ˜ì´ì§€ë¥¼ ì—½ë‹ˆë‹¤.';

  @override
  String updateAvailableBody(String ver, String build) {
    return 'ìƒˆë¡œìš´ ë²„ì „ì˜ ViberrrðŸŒ¸ê°€ ì¶œì‹œë˜ì—ˆìŠµë‹ˆë‹¤!\n\në²„ì „: $ver+$build';
  }

  @override
  String pluginSnackbarInstalled(String id) {
    return 'í”ŒëŸ¬ê·¸ì¸ \"$id\" ì„¤ì¹˜ë¨';
  }

  @override
  String pluginSnackbarDeleted(String id) {
    return 'í”ŒëŸ¬ê·¸ì¸ \"$id\" ì‚­ì œë¨';
  }

  @override
  String get pluginBootstrapTitle => 'Viberrr ì„¤ì • ì¤‘';

  @override
  String pluginBootstrapProgress(int percent) {
    return 'í”ŒëŸ¬ê·¸ì¸ ì—”ì§„ ì„¤ì • ì¤‘... $percent%';
  }

  @override
  String get pluginBootstrapHint => 'ì´ ê³¼ì •ì€ ì²˜ìŒ í•œ ë²ˆë§Œ ì§„í–‰ë©ë‹ˆë‹¤.';

  @override
  String get backupSave => 'ë°±ì—…ì„ JSONìœ¼ë¡œ ì €ìž¥';

  @override
  String get backupShare => 'JSON ë°±ì—… ê³µìœ ';

  @override
  String get backupPortableDetails =>
      'ìž¬ìƒëª©ë¡, ì¢‹ì•„ìš”, ì €ìž¥í•œ ì»¬ë ‰ì…˜, ê¸°ë¡ ë° ë‹¤ë¥¸ ê¸°ê¸°ë¡œ ì˜®ê¸¸ ìˆ˜ ìžˆëŠ” ì„¤ì •ì´ í¬í•¨ë©ë‹ˆë‹¤. ì˜¤ë””ì˜¤ íŒŒì¼, ê³„ì • ë° ê¸°ê¸° í´ë”ëŠ” ì œì™¸ë©ë‹ˆë‹¤.';

  @override
  String get backupHistories => 'ìž¬ìƒ ë° ê²€ìƒ‰ ê¸°ë¡';

  @override
  String get backupPreferences => 'ë‹¤ë¥¸ ê¸°ê¸°ë¡œ ì˜®ê¸¸ ìˆ˜ ìžˆëŠ” ì„¤ì •';

  @override
  String get backupNewCopy => 'ìƒˆ ìž¬ìƒëª©ë¡ìœ¼ë¡œ ê°€ì ¸ì˜¤ê¸°';

  @override
  String get backupMerge => 'ê¸°ì¡´ ë°ì´í„°ì™€ ë³‘í•©';

  @override
  String get backupReplace => 'ì„ íƒí•œ í•­ëª© ë°”ê¾¸ê¸°';

  @override
  String get backupMergeDetails =>
      'ê¸°ì¡´ íŠ¸ëž™, ë©”íƒ€ë°ì´í„° ë° ì„¤ì •ì€ ìœ ì§€ë©ë‹ˆë‹¤. ëˆ„ë½ëœ íŠ¸ëž™ì€ íŒŒì¼ ìˆœì„œëŒ€ë¡œ ëì— ì¶”ê°€ë©ë‹ˆë‹¤. ì¢‹ì•„ìš”ëŠ” ë³‘í•©ë©ë‹ˆë‹¤.';

  @override
  String get backupReplaceWarning =>
      'ì„ íƒí•œ í•­ëª©ì„ ë°”ê¿‰ë‹ˆë‹¤. ë¼ì´ë¸ŒëŸ¬ë¦¬ë¥¼ ì„ íƒí•˜ë©´ ê¸°ì¡´ ìž¬ìƒëª©ë¡ê³¼ ì¢‹ì•„ìš”ë„ ë°”ë€ë‹ˆë‹¤. ì„ íƒí•˜ì§€ ì•Šì€ í•­ëª©ê³¼ ê¸°ê¸° íŒŒì¼ì€ ìœ ì§€ë©ë‹ˆë‹¤. ë¨¼ì € ë¹„ê³µê°œ ë³µêµ¬ ì‚¬ë³¸ì´ ìƒì„±ë©ë‹ˆë‹¤.';

  @override
  String get backupAutoDetails =>
      'ë¹„ê³µê°œ ë³µêµ¬ ì‚¬ë³¸ 7ê°œë¥¼ ë³´ê´€í•©ë‹ˆë‹¤. ì•±ì„ ì—´ ë•Œ í™•ì¸í•˜ë©°, 24ì‹œê°„ì— ìµœëŒ€ í•œ ë²ˆ ìƒì„±í•©ë‹ˆë‹¤. ì•±ì„ ì‚­ì œí•˜ë©´ ì´ ì‚¬ë³¸ë„ ì‚­ì œë©ë‹ˆë‹¤.';

  @override
  String get backupLocationDetails =>
      'â€˜ë°±ì—… ì €ìž¥â€™ìœ¼ë¡œ ì €ìž¥ ìœ„ì¹˜ë¥¼ ì„ íƒí•˜ì„¸ìš”. ë¹„ê³µê°œ ë³µêµ¬ ì‚¬ë³¸ì€ ì•± ë‚´ë¶€ì— ë³´ê´€ë©ë‹ˆë‹¤.';

  @override
  String get backupResetDetails =>
      'ë‹¤ìŒ ì•± ì‹œìž‘ ì‹œ ë°ì´í„°ë² ì´ìŠ¤ì˜ ëª¨ë“  ë°ì´í„°ë¥¼ ì´ˆê¸°í™”í•©ë‹ˆë‹¤. ë‹¤ìš´ë¡œë“œí•œ ì˜¤ë””ì˜¤ íŒŒì¼ê³¼ ì„¤ì¹˜ëœ í”ŒëŸ¬ê·¸ì¸ íŒŒì¼ì€ ê¸°ê¸°ì— ë‚¨ìŠµë‹ˆë‹¤. ë¨¼ì € ë¹„ê³µê°œ ë³µêµ¬ ì‚¬ë³¸ì´ ìƒì„±ë©ë‹ˆë‹¤.';

  @override
  String get backupResetPending => 'ì´ˆê¸°í™”ê°€ ì˜ˆì•½ë˜ì—ˆìŠµë‹ˆë‹¤. Viberrrë¥¼ ë‹«ì•˜ë‹¤ê°€ ë‹¤ì‹œ ì—´ë©´ ì™„ë£Œë©ë‹ˆë‹¤.';

  @override
  String backupPreviewCounts(int playlists, int tracks) {
    return 'ìž¬ìƒëª©ë¡: $playlistsê°œ Â· íŠ¸ëž™: $tracksê°œ';
  }

  @override
  String backupImportResult(
      int playlists, int tracks, int history, int settings) {
    return 'ê°€ì ¸ì˜¤ê¸° ì™„ë£Œ. ìƒì„±ëœ ìž¬ìƒëª©ë¡: $playlistsê°œ, ì¶”ê°€ëœ íŠ¸ëž™ í•­ëª©: $tracksê°œ, ì¶”ê°€ëœ ê¸°ë¡: $historyê°œ, ì ìš©ëœ ì„¤ì •: $settingsê°œ.';
  }

  @override
  String get backupRefreshFailed =>
      'ë°ì´í„°ë¥¼ ê°€ì ¸ì™”ìŠµë‹ˆë‹¤. ëª¨ë“  ì„¤ì •ì„ ìƒˆë¡œ ì ìš©í•˜ë ¤ë©´ Viberrrë¥¼ ë‹«ì•˜ë‹¤ê°€ ë‹¤ì‹œ ì—¬ì„¸ìš”.';

  @override
  String get backupRecoveryCopies => 'ë³µêµ¬ ì‚¬ë³¸';

  @override
  String get backupNoRecoveryCopies => 'ì•„ì§ ë³µêµ¬ ì‚¬ë³¸ì´ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get backupRecoveryAutomatic => 'ìžë™ ë°±ì—…';

  @override
  String get backupRecoveryBeforeImport => 'ê°€ì ¸ì˜¤ê¸° ì „';

  @override
  String get backupRecoveryBeforeReset => 'ì´ˆê¸°í™” ì „';

  @override
  String get backupCancelReset => 'ì´ˆê¸°í™” ì·¨ì†Œ';

  @override
  String get libraryRecoveryTitle => 'ì‚¬ë¼ì§„ ë¼ì´ë¸ŒëŸ¬ë¦¬ ë³µêµ¬';

  @override
  String get libraryRecoverySubtitle => 'ì´ì „ ë²„ì „ì—ì„œ ë³´ê´€ëœ ìž¬ìƒëª©ë¡ê³¼ ë‹¤ìš´ë¡œë“œ ê¸°ë¡ì„ ì°¾ìŠµë‹ˆë‹¤.';

  @override
  String get libraryRecoveryChooseSource =>
      'ê²€ìƒ‰í•  ë³´ê´€ëœ ë°ì´í„°ë² ì´ìŠ¤ë¥¼ ì„ íƒí•˜ì„¸ìš”. í˜„ìž¬ ë¼ì´ë¸ŒëŸ¬ë¦¬ì™€ ì›ë³¸ íŒŒì¼ì€ ìœ ì§€ë©ë‹ˆë‹¤.';

  @override
  String get libraryRecoveryNoSources =>
      'ë³´ê´€ëœ ë°ì´í„°ë² ì´ìŠ¤ë¥¼ ì°¾ì§€ ëª»í–ˆìŠµë‹ˆë‹¤. ì˜¤ë””ì˜¤ íŒŒì¼ë§Œìœ¼ë¡œëŠ” ì›ëž˜ ì–´ë–¤ ìž¬ìƒëª©ë¡ì— ì†í–ˆëŠ”ì§€ ë³µêµ¬í•  ìˆ˜ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String libraryRecoverySummary(
      int tracks, int playlists, int downloads, int unavailable) {
    return 'íŠ¸ëž™ $tracksê°œ, ìž¬ìƒëª©ë¡ $playlistsê°œ, ë‹¤ìš´ë¡œë“œ ê¸°ë¡ $downloadsê°œë¥¼ ì°¾ì•˜ìŠµë‹ˆë‹¤. í˜„ìž¬ ì‚¬ìš©í•  ìˆ˜ ì—†ëŠ” íŒŒì¼ì€ $unavailableê°œì´ë©°, í•´ë‹¹ ê¸°ë¡ì€ ìœ ì§€ë©ë‹ˆë‹¤.';
  }

  @override
  String libraryRecoveryWarnings(int broken) {
    return 'ì´ ì‚¬ë³¸ì—ì„œ ë³µêµ¬í•˜ì§€ ëª»í•œ ì†ìƒëœ ìž¬ìƒëª©ë¡ ì°¸ì¡°: $brokenê°œ.';
  }

  @override
  String get libraryRecoveryMergeDetails =>
      'ë³µêµ¬í•˜ë©´ ëˆ„ë½ëœ íŠ¸ëž™, ìž¬ìƒëª©ë¡ í•­ëª© ë° ë‹¤ìš´ë¡œë“œ ê¸°ë¡ì´ ì¶”ê°€ë©ë‹ˆë‹¤. ê¸°ì¡´ ìž¬ìƒëª©ë¡, íŒŒì¼ ì—°ê²° ë° ì„¤ì •ì€ ìœ ì§€ë©ë‹ˆë‹¤. ë¨¼ì € ë³µêµ¬ ì‚¬ë³¸ì´ ìƒì„±ë©ë‹ˆë‹¤. ë‹¤ë¥¸ ë³´ê´€ ì‚¬ë³¸ì— ë¼ì´ë¸ŒëŸ¬ë¦¬ì˜ ë‚˜ë¨¸ì§€ ë°ì´í„°ê°€ ìžˆë‹¤ë©´ í•´ë‹¹ ì‚¬ë³¸ìœ¼ë¡œ ë°˜ë³µí•˜ì„¸ìš”.';

  @override
  String get libraryRecoveryMerge => 'ë³µêµ¬í•œ ë¼ì´ë¸ŒëŸ¬ë¦¬ ë³‘í•©';

  @override
  String libraryRecoveryComplete(int entries, int downloads) {
    return 'ë³µêµ¬ ì™„ë£Œ. ì¶”ê°€ëœ ìž¬ìƒëª©ë¡ í•­ëª©: $entriesê°œ, ë‹¤ìš´ë¡œë“œ ê¸°ë¡: $downloadsê°œ.';
  }

  @override
  String get backupStartupFailed => 'Viberrrë¥¼ ì‹œìž‘í•  ìˆ˜ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get backupStartupFailedDetails =>
      'ë°ì´í„°ë² ì´ìŠ¤ë¥¼ ìžë™ìœ¼ë¡œ ë³µêµ¬í•˜ê±°ë‚˜ ë°”ê¾¸ì§€ ì•Šê³  ì‹œìž‘ì„ ì¤‘ë‹¨í–ˆìŠµë‹ˆë‹¤. ì•±ì„ ë‹«ê³  ë‹¤ì‹œ ì‹œë„í•˜ì„¸ìš”. ì´ ì˜¤ë¥˜ë¥¼ ë³´ê³ í•  ë•Œ ì•± ë°ì´í„°ë¥¼ ë³´ê´€í•´ ì£¼ì„¸ìš”.';

  @override
  String get lyricsTitle => 'ê°€ì‚¬';

  @override
  String get lyricsEnterFullscreen => 'ê°€ì‚¬ ì „ì²´ í™”ë©´';

  @override
  String get lyricsExitFullscreen => 'ì „ì²´ í™”ë©´ ì¢…ë£Œ';

  @override
  String get lyricsFollowPlayback => 'ìž¬ìƒì— ë§žì¶° ìŠ¤í¬ë¡¤';

  @override
  String get lyricsTimingEarlier => 'ë” ì¼ì° í‘œì‹œ';

  @override
  String get lyricsTimingLater => 'ë” ëŠ¦ê²Œ í‘œì‹œ';

  @override
  String get lyricsTimingSave => 'í‘œì‹œ ì‹œê°„ ì €ìž¥';

  @override
  String get lyricsSaved => 'ê°€ì‚¬ë¥¼ ì €ìž¥í–ˆìŠµë‹ˆë‹¤.';

  @override
  String get lyricsSaveFailed => 'ê°€ì‚¬ë¥¼ ì €ìž¥í•˜ì§€ ëª»í–ˆìŠµë‹ˆë‹¤. ë‹¤ì‹œ ì‹œë„í•˜ì„¸ìš”.';

  @override
  String get lyricsDeleteFailed => 'ì €ìž¥ëœ ê°€ì‚¬ë¥¼ ì‚­ì œí•˜ì§€ ëª»í–ˆìŠµë‹ˆë‹¤. ë‹¤ì‹œ ì‹œë„í•˜ì„¸ìš”.';

  @override
  String get artistTopSongs => 'ì¸ê¸°ê³¡';

  @override
  String get artistLoadFailed => 'ì•„í‹°ìŠ¤íŠ¸ë¥¼ ë¶ˆëŸ¬ì˜¤ì§€ ëª»í–ˆìŠµë‹ˆë‹¤';

  @override
  String get artistNoTopSongs => 'ì¸ê¸°ê³¡ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get artistNoAlbums => 'ì•¨ë²”ì´ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get snackbarOpeningArtistPage => 'ì•„í‹°ìŠ¤íŠ¸ì˜ ì›ë³¸ íŽ˜ì´ì§€ë¥¼ ì—½ë‹ˆë‹¤.';

  @override
  String get snackbarOpeningPlaylistPage => 'ìž¬ìƒëª©ë¡ì˜ ì›ë³¸ íŽ˜ì´ì§€ë¥¼ ì—½ë‹ˆë‹¤.';

  @override
  String get playlistSaveOrderFailed => 'ìž¬ìƒëª©ë¡ ìˆœì„œë¥¼ ì €ìž¥í•˜ì§€ ëª»í–ˆìŠµë‹ˆë‹¤. ë‹¤ì‹œ ì‹œë„í•˜ì„¸ìš”.';

  @override
  String get playlistReorderTracksHint => 'í•¸ë“¤ì„ ê¸¸ê²Œ ëˆŒëŸ¬ íŠ¸ëž™ ìˆœì„œë¥¼ ë°”ê¾¸ì„¸ìš”';

  @override
  String get playlistTrackCountLabel => 'íŠ¸ëž™ ìˆ˜';

  @override
  String get playlistDescription => 'ì„¤ëª…';

  @override
  String get playlistOriginalUrl => 'ì›ë³¸ URL';

  @override
  String get searchSearching => 'ê²€ìƒ‰ ì¤‘â€¦';

  @override
  String get searchSuggestions => 'ì¶”ì²œ';

  @override
  String get searchTopResults => 'ì£¼ìš” ê²°ê³¼';

  @override
  String get changelogEmpty => 'ë³€ê²½ ë‚´ì—­ì´ ì—†ìŠµë‹ˆë‹¤.';

  @override
  String get changelogTitle => 'ìƒˆë¡œìš´ ê¸°ëŠ¥';

  @override
  String get changelogLatest => 'ìµœì‹ ';

  @override
  String get changelogNext => 'ë‹¤ìŒ ë²„ì „';

  @override
  String changelogVersion(String version) {
    return 'ë²„ì „ $version';
  }

  @override
  String get pluginBootstrapIncomplete => 'ì„¤ì •ì´ ì™„ë£Œë˜ì§€ ì•Šì•˜ìŠµë‹ˆë‹¤';

  @override
  String get pluginBootstrapRetryBody =>
      'ì¼ë¶€ í”ŒëŸ¬ê·¸ì¸ì„ ì„¤ì¹˜í•˜ì§€ ëª»í–ˆìŠµë‹ˆë‹¤. ë‹¤ì‹œ ì‹œë„í•˜ì—¬ ì„¤ì •ì„ ì™„ë£Œí•˜ì„¸ìš”.';

  @override
  String get pluginBootstrapInternetTitle => 'ì¸í„°ë„· ì—°ê²° í•„ìš”';

  @override
  String get pluginBootstrapInternetBody =>
      'êµ­ê°€ë¥¼ ê°ì§€í•˜ê³  í”ŒëŸ¬ê·¸ì¸ ì—”ì§„ì„ ì„¤ì •í•˜ë ¤ë©´ Viberrrì— í•œ ë²ˆ ì¸í„°ë„· ì—°ê²°ì´ í•„ìš”í•©ë‹ˆë‹¤.';

  @override
  String get buttonExit => 'ì¢…ë£Œ';

  @override
  String get eqSource => 'ì´í€„ë¼ì´ì € ì†ŒìŠ¤';

  @override
  String get eqBuiltin => 'ì•± ë‚´ ì´í€„ë¼ì´ì €';

  @override
  String get eqBuiltinSubtitle => '10ë°´ë“œ ì´í€„ë¼ì´ì €';

  @override
  String get eqDevice => 'ê¸°ê¸° ì´í€„ë¼ì´ì €';

  @override
  String get eqDeviceSubtitle => 'ì‹œìŠ¤í…œ / Dolby Atmos';

  @override
  String get eqDeviceHint => 'ì•± ë‚´ ì´í€„ë¼ì´ì €ê°€ ë¹„í™œì„±í™”ë˜ì—ˆìŠµë‹ˆë‹¤. ê¸°ê¸°ì˜ ì†Œë¦¬ ì„¤ì •ì—ì„œ ì´í€„ë¼ì´ì €ë¥¼ ì„¤ì •í•˜ì„¸ìš”.';

  @override
  String get eqPresets => 'í”„ë¦¬ì…‹';

  @override
  String get eqCustomCurve => 'ì‚¬ìš©ìž ì§€ì • ê³¡ì„ ';

  @override
  String get shortcutMuted => 'ìŒì†Œê±°ë¨';

  @override
  String get shortcutUnmuted => 'ìŒì†Œê±° í•´ì œë¨';

  @override
  String get shortcutShuffleOn => 'ì…”í”Œ ì¼œì§';

  @override
  String get shortcutShuffleOff => 'ì…”í”Œ êº¼ì§';

  @override
  String get shortcutRepeatOff => 'ë°˜ë³µ êº¼ì§';

  @override
  String get shortcutLiked => 'ì¦ê²¨ì°¾ê¸°ì— ì¶”ê°€ë¨';

  @override
  String get shortcutUnliked => 'ì¦ê²¨ì°¾ê¸°ì—ì„œ ì‚­ì œë¨';

  @override
  String downloadFolderSelectFailed(String error) {
    return 'ë‹¤ìš´ë¡œë“œ í´ë”ë¥¼ ì„ íƒí•˜ì§€ ëª»í–ˆìŠµë‹ˆë‹¤: $error';
  }

  @override
  String get aboutVersionUnavailable => 'ë²„ì „ ì •ë³´ë¥¼ ê°€ì ¸ì˜¬ ìˆ˜ ì—†ìŠµë‹ˆë‹¤';

  @override
  String get backupNewCopyDetails =>
      'ë³„ë„ì˜ ìž¬ìƒëª©ë¡ì„ ë§Œë“¤ê³  ì¢‹ì•„ìš”ë¥¼ ë³‘í•©í•©ë‹ˆë‹¤. ê¸°ì¡´ ìž¬ìƒëª©ë¡ì€ ìœ ì§€ë©ë‹ˆë‹¤. ì„ íƒí•œ ê¸°ë¡ê³¼ ì„¤ì •ë„ ê°€ì ¸ì˜µë‹ˆë‹¤.';

  @override
  String get changelogCurrent => 'í˜„ìž¬';

  @override
  String get backupLibrary => 'ë¼ì´ë¸ŒëŸ¬ë¦¬ (ìž¬ìƒëª©ë¡, ì¢‹ì•„ìš” ë° ì €ìž¥í•œ ì»¬ë ‰ì…˜)';

  @override
  String get eqPresetFlat => 'í”Œëž«';

  @override
  String get eqPresetAcoustic => 'ì–´ì¿ ìŠ¤í‹±';

  @override
  String get eqPresetBassBoost => 'ì €ìŒ ê°•í™”';

  @override
  String get eqPresetBassReducer => 'ì €ìŒ ê°ì†Œ';

  @override
  String get eqPresetClassical => 'í´ëž˜ì‹';

  @override
  String get eqPresetDance => 'ëŒ„ìŠ¤';

  @override
  String get eqPresetDeep => 'ë”¥';

  @override
  String get eqPresetEDM => 'EDM';

  @override
  String get eqPresetElectronic => 'ì¼ë ‰íŠ¸ë¡œë‹‰';

  @override
  String get eqPresetHipHop => 'íž™í•©';

  @override
  String get eqPresetJazz => 'ìž¬ì¦ˆ';

  @override
  String get eqPresetLatin => 'ë¼í‹´';

  @override
  String get eqPresetLive => 'ë¼ì´ë¸Œ';

  @override
  String get eqPresetLounge => 'ë¼ìš´ì§€';

  @override
  String get eqPresetMetal => 'ë©”íƒˆ';

  @override
  String get eqPresetPiano => 'í”¼ì•„ë…¸';

  @override
  String get eqPresetPop => 'íŒ';

  @override
  String get eqPresetRB => 'R&B';

  @override
  String get eqPresetRock => 'ë¡';

  @override
  String get eqPresetSmallSpeakers => 'ì†Œí˜• ìŠ¤í”¼ì»¤';

  @override
  String get eqPresetSpokenWord => 'ìŒì„±';

  @override
  String get eqPresetTrebleBoost => 'ê³ ìŒ ê°•í™”';

  @override
  String get eqPresetTrebleReducer => 'ê³ ìŒ ê°ì†Œ';

  @override
  String get eqPresetVocalBooster => 'ë³´ì»¬ ê°•í™”';

  @override
  String get eqPresetCustom => 'ì‚¬ìš©ìž ì§€ì •';

  @override
  String get lastfmStatusSection => 'ìŠ¤í¬ë¡œë¸” ìƒíƒœ';

  @override
  String get lastfmStatusSynced => 'ëª¨ë‘ ìµœì‹  ìƒíƒœ';

  @override
  String get lastfmStatusSending => 'ì „ì†¡ ì¤‘â€¦';

  @override
  String lastfmStatusQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ìŠ¤í¬ë¡œë¸” $countê°œ ëŒ€ê¸° ì¤‘',
    );
    return '$_temp0';
  }

  @override
  String get lastfmStatusRetrying => 'ì˜¤í”„ë¼ì¸ Â· ê³§ ë‹¤ì‹œ ì‹œë„í•©ë‹ˆë‹¤';

  @override
  String get lastfmStatusAuthPaused => 'ì¼ì‹œ ì¤‘ì§€ë¨ Â· ë‹¤ì‹œ ë¡œê·¸ì¸í•˜ì„¸ìš”';

  @override
  String get lastfmStatusOff => 'ìŠ¤í¬ë¡œë¸”ì´ êº¼ì ¸ ìžˆìŠµë‹ˆë‹¤';

  @override
  String get lastfmStatQueued => 'ëŒ€ê¸° ì¤‘';

  @override
  String get lastfmStatLastSent => 'ë§ˆì§€ë§‰ ì „ì†¡';

  @override
  String get lastfmNever => 'ì—†ìŒ';

  @override
  String get lastfmJustNow => 'ë°©ê¸ˆ';

  @override
  String lastfmMinutesAgo(int n) {
    return '$në¶„ ì „';
  }

  @override
  String lastfmHoursAgo(int n) {
    return '$nì‹œê°„ ì „';
  }

  @override
  String lastfmDaysAgo(int n) {
    return '$nì¼ ì „';
  }

  @override
  String get lastfmLastTrack => 'ë§ˆì§€ë§‰ ìŠ¤í¬ë¡œë¸”';

  @override
  String get lastfmErrorNetwork =>
      'Last.fmì— ì—°ê²°í•  ìˆ˜ ì—†ìŠµë‹ˆë‹¤. ìŠ¤í¬ë¡œë¸”ì€ ì•ˆì „í•˜ê²Œ ë³´ê´€ë˜ë©° ìžë™ìœ¼ë¡œ ì „ì†¡ë©ë‹ˆë‹¤.';

  @override
  String get lastfmErrorAuth => 'Last.fm ì„¸ì…˜ì´ ë” ì´ìƒ ìœ íš¨í•˜ì§€ ì•ŠìŠµë‹ˆë‹¤. í‚¤ë¥¼ ì‚­ì œí•˜ê³  ë‹¤ì‹œ ì¸ì¦í•˜ì„¸ìš”.';

  @override
  String lastfmErrorRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last.fmì´ ìŠ¤í¬ë¡œë¸” $countê°œë¥¼ ê±°ë¶€í•˜ì—¬ ì‚­ì œë˜ì—ˆìŠµë‹ˆë‹¤.',
    );
    return '$_temp0';
  }

  @override
  String get lastfmSyncNow => 'ì§€ê¸ˆ ë™ê¸°í™”';

  @override
  String get lastfmClearQueue => 'ëŒ€ê¸°ì—´ ë¹„ìš°ê¸°';

  @override
  String get lastfmQueueCleared => 'ìŠ¤í¬ë¡œë¸” ëŒ€ê¸°ì—´ì„ ë¹„ì› ìŠµë‹ˆë‹¤';

  @override
  String get settingsDiscord => 'Discord';

  @override
  String get settingsDiscordSubtitle => 'Rich Presence: ë“£ê³  ìžˆëŠ” ìŒì•…ì„ ë³´ì—¬ ì¤ë‹ˆë‹¤.';

  @override
  String get discordTitle => 'Discord';

  @override
  String get discordEnable => 'Discordì— í‘œì‹œ';

  @override
  String get discordEnableSubtitle => 'ìž¬ìƒ ì¤‘ì¸ ê³¡ì„ Discord í”„ë¡œí•„ì— ê³µìœ í•©ë‹ˆë‹¤.';

  @override
  String get discordStatusIdle => 'ê³µìœ  ì¤€ë¹„ ì™„ë£Œ';

  @override
  String get discordStatusConnecting => 'Discordì— ì—°ê²° ì¤‘â€¦';

  @override
  String discordStatusConnected(String name) {
    return '$name(ìœ¼)ë¡œ ì—°ê²°ë¨';
  }

  @override
  String get discordStatusConnectedNoUser => 'Discordì— ì—°ê²°ë¨';

  @override
  String get discordStatusNotFound => 'Discordê°€ ì‹¤í–‰ ì¤‘ì´ ì•„ë‹™ë‹ˆë‹¤';

  @override
  String get discordStatusError => 'Discordê°€ ì—°ê²°ì„ ê±°ë¶€í–ˆìŠµë‹ˆë‹¤';

  @override
  String get discordReconnect => 'ë‹¤ì‹œ ì—°ê²°';

  @override
  String get discordSectionPreview => 'ë¯¸ë¦¬ ë³´ê¸°';

  @override
  String get discordSectionCard => 'ëª¨ì–‘';

  @override
  String get discordSectionPrivacy => 'ê°œì¸ì •ë³´';

  @override
  String get discordPreviewEmpty => 'ê³¡ì„ ìž¬ìƒí•˜ë©´ ì¹´ë“œë¥¼ ë¯¸ë¦¬ ë³¼ ìˆ˜ ìžˆìŠµë‹ˆë‹¤.';

  @override
  String get discordKindListening => 'Viberrr ë“£ëŠ” ì¤‘';

  @override
  String get discordWhenPaused => 'ì¼ì‹œì •ì§€ ì‹œ';

  @override
  String get discordPausedKeep => 'ê³„ì† í‘œì‹œ';

  @override
  String get discordPausedHideLater => '5ë¶„ í›„ ìˆ¨ê¸°ê¸°';

  @override
  String get discordPausedHide => 'ë°”ë¡œ ìˆ¨ê¸°ê¸°';

  @override
  String get discordShowArtwork => 'ì•¨ë²” ì•„íŠ¸';

  @override
  String get discordShowArtworkSubtitle => 'ìž¬ìƒ ë˜ëŠ” ì¼ì‹œì •ì§€ ë°°ì§€ê°€ ìžˆëŠ” ì»¤ë²„ìž…ë‹ˆë‹¤.';

  @override
  String get discordShowProgress => 'íƒ€ìž„ ë°”';

  @override
  String get discordShowProgressSubtitle => 'íƒìƒ‰ì„ ë”°ë¼ê°€ëŠ” ì‹¤ì‹œê°„ ì§„í–‰ ë°”ìž…ë‹ˆë‹¤.';

  @override
  String get discordShowLinks => 'í´ë¦­ ê°€ëŠ¥í•œ ë§í¬';

  @override
  String get discordShowLinksSubtitle => 'ê³¡, ì•„í‹°ìŠ¤íŠ¸, ì•¨ë²”ì´ ê° íŽ˜ì´ì§€ë¥¼ ì—½ë‹ˆë‹¤.';

  @override
  String get discordShareLocal => 'ë¡œì»¬ íŒŒì¼ ê³µìœ ';

  @override
  String get discordShareLocalSubtitle => 'ë¡œì»¬ ë³´ê´€í•¨ì˜ ê³¡ë„ í‘œì‹œí•©ë‹ˆë‹¤.';

  @override
  String get discordFooter =>
      'ì´ ì»´í“¨í„°ì—ì„œ Discord ë°ìŠ¤í¬í†± ì•±ì´ ì‹¤í–‰ ì¤‘ì´ì–´ì•¼ í•©ë‹ˆë‹¤. ë³€ê²½ ì‚¬í•­ì€ ì¦‰ì‹œ ì ìš©ë˜ë©°, DiscordëŠ” ì•½ 4ì´ˆë§ˆë‹¤ í•œ ë²ˆì”© ì—…ë°ì´íŠ¸ë¥¼ ë°›ìŠµë‹ˆë‹¤.';

  @override
  String discordStatusRetry(int seconds) {
    return '$secondsì´ˆ í›„ ë‹¤ì‹œ ì‹œë„';
  }

  @override
  String get discordStatusIdleDetail => 'ìŒì•…ì„ ìž¬ìƒí•˜ë©´ ìžë™ìœ¼ë¡œ ì—°ê²°ë©ë‹ˆë‹¤.';

  @override
  String get discordPausedKeepSubtitle => 'íƒ€ìž„ ë°” ì—†ì´ ì¼ì‹œì •ì§€ ë°°ì§€ë¥¼ í‘œì‹œí•©ë‹ˆë‹¤.';

  @override
  String get discordPausedHideLaterSubtitle => 'ìž ê¹ ë©ˆì¶”ë©´ ìœ ì§€ë˜ê³ , ì˜¤ëž˜ ë©ˆì¶”ë©´ ì‚¬ë¼ì§‘ë‹ˆë‹¤.';

  @override
  String get discordPausedHideSubtitle => 'ì¼ì‹œì •ì§€í•˜ë©´ ë°”ë¡œ ì‚¬ë¼ì§‘ë‹ˆë‹¤.';

  @override
  String get discordPreviewCaption => 'Discordì—ì„œ ì¹œêµ¬ë“¤ì—ê²Œ ë³´ì´ëŠ” ëª¨ìŠµìž…ë‹ˆë‹¤.';

  @override
  String get discordStatusText => 'ìƒíƒœ í…ìŠ¤íŠ¸';

  @override
  String get discordStatusTextSubtitle => 'ì¹œêµ¬ë“¤ì´ ì´ë¦„ ì˜†ì—ì„œ ë³´ê²Œ ë˜ëŠ” ë‚´ìš©ìž…ë‹ˆë‹¤.';

  @override
  String get discordStatusTextApp => 'ì•± ì´ë¦„';

  @override
  String get discordStatusTextArtist => 'ì•„í‹°ìŠ¤íŠ¸';

  @override
  String get discordStatusTextSong => 'ê³¡ ì œëª©';

  @override
  String get libraryReorderHint => 'ë“œëž˜ê·¸í•˜ì—¬ ìˆœì„œ ë³€ê²½';

  @override
  String get libraryReorderHintPinned => 'ë“œëž˜ê·¸í•˜ì—¬ ìˆœì„œ ë³€ê²½. ê³ ì •ëœ í•­ëª©ì€ ë§¨ ìœ„ì— ìœ ì§€ë©ë‹ˆë‹¤.';

  @override
  String get tooltipRemoveFromQueue => 'ëŒ€ê¸°ì—´ì—ì„œ ì œê±°';

  @override
  String get windowMinimize => 'ìµœì†Œí™”';

  @override
  String get windowMaximize => 'ìµœëŒ€í™”';

  @override
  String get windowRestore => 'ì´ì „ í¬ê¸°ë¡œ ë³µì›';

  @override
  String get windowClose => 'ë‹«ê¸°';

  @override
  String get settingsWindow => 'ì°½ ë° íŠ¸ë ˆì´';

  @override
  String get settingsWindowSubtitle => 'ë‹«ê¸° ë²„íŠ¼, íŠ¸ë ˆì´ ì•„ì´ì½˜ ë° ë°±ê·¸ë¼ìš´ë“œ ìž¬ìƒ';

  @override
  String get windowCloseSection => 'ì°½ì„ ë‹«ì„ ë•Œ';

  @override
  String get windowCloseTray => 'ì‹œìŠ¤í…œ íŠ¸ë ˆì´ì—ì„œ ê³„ì† ìž¬ìƒ';

  @override
  String get windowCloseTrayMac => 'ë©”ë‰´ ë§‰ëŒ€ì—ì„œ ê³„ì† ìž¬ìƒ';

  @override
  String get windowCloseTraySubtitle =>
      'ì°½ì„ ìˆ¨ê¸°ê³  ìŒì•…ì€ ê³„ì† ìž¬ìƒë©ë‹ˆë‹¤. ë¦¬ì†ŒìŠ¤ë¥¼ ê°€ìž¥ ì ê²Œ ì‚¬ìš©í•©ë‹ˆë‹¤.';

  @override
  String get windowCloseMinimize => 'ì°½ ìµœì†Œí™”';

  @override
  String get windowCloseMinimizeSubtitle => 'ì°½ì„ ìž‘ì—… í‘œì‹œì¤„ë¡œ ìµœì†Œí™”í•œ ì±„ ê³„ì† ìž¬ìƒí•©ë‹ˆë‹¤.';

  @override
  String get windowCloseMinimizeSubtitleMac => 'ì°½ì„ Dockìœ¼ë¡œ ìµœì†Œí™”í•œ ì±„ ê³„ì† ìž¬ìƒí•©ë‹ˆë‹¤.';

  @override
  String get windowCloseQuit => 'Viberrr ì¢…ë£Œ';

  @override
  String get windowCloseQuitSubtitle => 'ìž¬ìƒì„ ë©ˆì¶”ê³  ì•±ì„ ì™„ì „ížˆ ì¢…ë£Œí•©ë‹ˆë‹¤.';

  @override
  String get windowTrayUnavailable => 'ì‹œìŠ¤í…œ íŠ¸ë ˆì´ë¥¼ ì‚¬ìš©í•  ìˆ˜ ì—†ì–´ ë‹«ìœ¼ë©´ ì°½ì´ ìµœì†Œí™”ë©ë‹ˆë‹¤.';

  @override
  String get windowTrayMenuSection => 'íŠ¸ë ˆì´ ë©”ë‰´';

  @override
  String get windowTrayFootnote =>
      'íŠ¸ë ˆì´ ì•„ì´ì½˜ì„ í´ë¦­í•˜ë©´ Viberrrë¡œ ëŒì•„ê°€ê³ , ë§ˆìš°ìŠ¤ ì˜¤ë¥¸ìª½ ë²„íŠ¼ìœ¼ë¡œ ìž¬ìƒì„ ì œì–´í•  ìˆ˜ ìžˆìŠµë‹ˆë‹¤.';

  @override
  String get windowTrayFootnoteMac =>
      'ë©”ë‰´ ë§‰ëŒ€ ì•„ì´ì½˜ì„ í´ë¦­í•´ ìž¬ìƒì„ ì œì–´í•˜ê±°ë‚˜ Viberrrë¡œ ëŒì•„ê°ˆ ìˆ˜ ìžˆìŠµë‹ˆë‹¤.';

  @override
  String get windowTrayFootnoteLinux =>
      'íŠ¸ë ˆì´ ì•„ì´ì½˜ ë©”ë‰´ì—ì„œ ìž¬ìƒì„ ì œì–´í•  ìˆ˜ ìžˆìŠµë‹ˆë‹¤. GNOMEì—ì„œëŠ” AppIndicator í™•ìž¥ì´ í•„ìš”í•©ë‹ˆë‹¤.';

  @override
  String get trayNothingPlaying => 'ìž¬ìƒ ì¤‘ì¸ í•­ëª© ì—†ìŒ';

  @override
  String get trayPlay => 'ìž¬ìƒ';

  @override
  String get trayPause => 'ì¼ì‹œì •ì§€';

  @override
  String get trayNext => 'ë‹¤ìŒ';

  @override
  String get trayPrevious => 'ì´ì „';

  @override
  String get trayShowWindow => 'Viberrr í‘œì‹œ';

  @override
  String get trayHideWindow => 'Viberrr ìˆ¨ê¸°ê¸°';

  @override
  String get trayQuit => 'Viberrr ì¢…ë£Œ';

  @override
  String get feedKindAnnouncement => 'ì†Œì‹';

  @override
  String get feedKindApp => 'ìƒˆ ì•±';

  @override
  String get feedKindForm => 'ê°€ìž…í•˜ê¸°';

  @override
  String get feedKindNotice => 'ì¤‘ìš”';

  @override
  String get feedKindUpdate => 'ì—…ë°ì´íŠ¸';

  @override
  String feedUpdateTitle(String version) {
    return 'Viberrr $version ë²„ì „ì„ ì‚¬ìš©í•  ìˆ˜ ìžˆìŠµë‹ˆë‹¤';
  }

  @override
  String get feedUpdateBody => 'ìƒˆë¡œìš´ ê¸°ëŠ¥ì„ í™•ì¸í•˜ê³  ë‹¤ìš´ë¡œë“œí•˜ì„¸ìš”.';

  @override
  String get feedUpdateAction => 'ì—…ë°ì´íŠ¸ ë³´ê¸°';

  @override
  String get feedOpen => 'ì—´ê¸°';

  @override
  String get feedDismiss => 'ë‹«ê¸°';

  @override
  String get feedNew => 'ìƒˆ ì†Œì‹';

  @override
  String get feedDraft => 'ì´ˆì•ˆ';

  @override
  String get feedPreview => 'ì´ˆì•ˆ ë¯¸ë¦¬ë³´ê¸°';

  @override
  String get feedEmpty => 'ëª¨ë‘ í™•ì¸í–ˆìŠµë‹ˆë‹¤';

  @override
  String get feedEmptySubtitle => 'ì†Œì‹, ìƒˆ ì•±, ì—…ë°ì´íŠ¸ê°€ ì—¬ê¸°ì— í‘œì‹œë©ë‹ˆë‹¤.';

  @override
  String get settingsNotifications => 'ì—…ë°ì´íŠ¸ ë° ì†Œì‹';

  @override
  String get settingsNotificationsSubtitle => 'ì—…ë°ì´íŠ¸ ì•Œë¦¼, ì†Œì‹ ë° ê³µì§€';

  @override
  String get feedSection => 'ì†Œì‹ ë° ê³µì§€';

  @override
  String get feedOnHome => 'í™ˆì— í‘œì‹œ';

  @override
  String get feedOnHomeSubtitle => 'ì†Œì‹ê³¼ ìƒˆ ì•±ì„ ìž‘ì€ ì¹´ë“œë¡œ ë³´ì—¬ì¤ë‹ˆë‹¤. ì¤‘ìš”í•œ ê³µì§€ëŠ” í•­ìƒ í‘œì‹œë©ë‹ˆë‹¤.';
}
