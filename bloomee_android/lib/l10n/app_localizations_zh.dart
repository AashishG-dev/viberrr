// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get onboardingTitle => 'æ¬¢è¿Žä½¿ç”¨ Viberrr';

  @override
  String get onboardingSubtitle => 'è®©æˆ‘ä»¬å¼€å§‹è®¾ç½®æ‚¨çš„è¯­è¨€å’Œåœ°åŒºã€‚';

  @override
  String get continueButton => 'ç»§ç»­';

  @override
  String get navHome => 'é¦–é¡µ';

  @override
  String get navLibrary => 'éŸ³ä¹åº“';

  @override
  String get navSearch => 'æœç´¢';

  @override
  String get navLocal => 'æœ¬åœ°';

  @override
  String get navOffline => 'ç¦»çº¿';

  @override
  String get playerEnjoyingFrom => 'æ’­æ”¾è‡ª';

  @override
  String get playerPlayWithMix => 'æ™ºèƒ½æ··éŸ³æ’­æ”¾';

  @override
  String get playerPlayNext => 'ä¸‹ä¸€é¦–æ’­æ”¾';

  @override
  String get playerAddToQueue => 'æ·»åŠ åˆ°é˜Ÿåˆ—';

  @override
  String get playerAddToFavorites => 'æ·»åŠ åˆ°æˆ‘å–œæ¬¢çš„éŸ³ä¹';

  @override
  String get playerNoLyricsFound => 'æœªæ‰¾åˆ°æ­Œè¯';

  @override
  String get playerLyricsNoPlugin => 'æœªé…ç½®æ­Œè¯æ¥æºã€‚è¯·å‰å¾€ è®¾ç½® â†’ æ’ä»¶ å®‰è£…ä¸€ä¸ªã€‚';

  @override
  String get localMusicTitle => 'æœ¬åœ°éŸ³ä¹';

  @override
  String get localMusicGrantPermission => 'æŽˆäºˆæƒé™';

  @override
  String get localMusicStorageAccessRequired => 'éœ€è¦å­˜å‚¨è®¿é—®æƒé™';

  @override
  String get localMusicStorageAccessDesc => 'è¯·æŽˆäºˆæƒé™ä»¥æ‰«æå¹¶æ’­æ”¾æ‚¨è®¾å¤‡ä¸Šå­˜å‚¨çš„éŸ³é¢‘æ–‡ä»¶ã€‚';

  @override
  String get localMusicAddFolder => 'æ·»åŠ éŸ³ä¹æ–‡ä»¶å¤¹';

  @override
  String get localMusicScanNow => 'ç«‹å³æ‰«æ';

  @override
  String localMusicScanFailed(String message) {
    return 'æ‰«æå¤±è´¥: $message';
  }

  @override
  String get localMusicScanning => 'æ­£åœ¨æ‰«æè®¾å¤‡ä¸­çš„éŸ³é¢‘æ–‡ä»¶...';

  @override
  String get localMusicShuffle => 'éšæœºæ’­æ”¾';

  @override
  String get localMusicPlayAll => 'æ’­æ”¾å…¨éƒ¨';

  @override
  String get localMusicSearchHint => 'æœç´¢æœ¬åœ°éŸ³ä¹...';

  @override
  String get localMusicRescanDevice => 'é‡æ–°æ‰«æè®¾å¤‡';

  @override
  String get buttonCancel => 'å–æ¶ˆ';

  @override
  String get buttonDelete => 'åˆ é™¤';

  @override
  String get buttonOk => 'ç¡®å®š';

  @override
  String get buttonUpdate => 'æ›´æ–°';

  @override
  String get buttonDownload => 'ä¸‹è½½';

  @override
  String get buttonLater => 'ç¨åŽ';

  @override
  String get buttonInfo => 'è¯¦æƒ…';

  @override
  String get buttonMore => 'æ›´å¤š';

  @override
  String get dialogDeleteTrack => 'åˆ é™¤éŸ³è½¨';

  @override
  String dialogDeleteTrackMessage(String title) {
    return 'ç¡®å®šè¦ä»Žè®¾å¤‡ä¸­åˆ é™¤ \"$title\" å—ï¼Ÿæ­¤æ“ä½œä¸å¯æ’¤é”€ã€‚';
  }

  @override
  String get dialogDeleteTrackLinkedPlaylists => 'è¯¥éŸ³è½¨ä¹Ÿå°†ä»Žä»¥ä¸‹ä½ç½®ç§»é™¤ï¼š';

  @override
  String get dialogDontAskAgain => 'ä¸å†è¯¢é—®';

  @override
  String get dialogUpdateAvailable => 'å‘çŽ°æ–°ç‰ˆæœ¬';

  @override
  String get dialogUpdateNow => 'ç«‹å³æ›´æ–°';

  @override
  String get dialogDownloadPlaylist => 'ä¸‹è½½æ­Œå•';

  @override
  String dialogDownloadPlaylistMessage(int count, String title) {
    return 'è¦ä¸‹è½½ \"$title\" ä¸­çš„ $count é¦–æ­Œæ›²å—ï¼Ÿå®ƒä»¬å°†è¢«æ·»åŠ åˆ°ä¸‹è½½é˜Ÿåˆ—ã€‚';
  }

  @override
  String get dialogDownloadAll => 'å…¨éƒ¨ä¸‹è½½';

  @override
  String get playlistEdit => 'ç¼–è¾‘æ­Œå•';

  @override
  String get playlistShareFile => 'åˆ†äº«æ–‡ä»¶';

  @override
  String get playlistExportFile => 'å¯¼å‡ºæ–‡ä»¶';

  @override
  String get playlistPlay => 'æ’­æ”¾';

  @override
  String get playlistAddToQueue => 'å°†æ­Œå•æ·»åŠ åˆ°é˜Ÿåˆ—';

  @override
  String get playlistShare => 'åˆ†äº«æ­Œå•';

  @override
  String get playlistDelete => 'åˆ é™¤æ­Œå•';

  @override
  String get playlistEmptyState => 'æš‚æ— æ­Œæ›²';

  @override
  String get playlistAvailableOffline => 'ç¦»çº¿å¯ç”¨';

  @override
  String get playlistShuffle => 'éšæœºæ’­æ”¾';

  @override
  String get playlistNoMatchSearch => 'æ²¡æœ‰åŒ¹é…æœç´¢çš„æ­Œå•';

  @override
  String get playlistCreateNew => 'åˆ›å»ºæ–°æ­Œå• ðŸ˜';

  @override
  String get playlistCreateFirstOne => 'æš‚æ— æ­Œå•ã€‚åˆ›å»ºä¸€ä¸ªæ¥å¼€å§‹å§ï¼';

  @override
  String get addToPlaylistNoSongSelected => 'æœªé€‰æ‹©æ­Œæ›²';

  @override
  String get createPlaylistDialogBarrierLabel => 'åˆ›å»ºæ­Œå•å¯¹è¯æ¡†';

  @override
  String get createPlaylistDialogNameHint => 'å¤æ—¥æ°›å›´';

  @override
  String get createPlaylistDialogCreate => 'åˆ›å»º';

  @override
  String playlistSongCount(int count) {
    return '$count é¦–æ­Œæ›²';
  }

  @override
  String playlistRemovedTrack(String title, String playlist) {
    return 'å·²ä»Ž $playlist ä¸­ç§»é™¤ $title';
  }

  @override
  String get playlistFailedToLoad => 'åŠ è½½æ­Œå•å¤±è´¥';

  @override
  String get settingsTitle => 'è®¾ç½®';

  @override
  String get settingsPlugins => 'æ’ä»¶ç®¡ç†';

  @override
  String get settingsPluginsSubtitle => 'å®‰è£…ã€åŠ è½½å’Œç®¡ç†æ’ä»¶ã€‚';

  @override
  String get settingsDownloads => 'ä¸‹è½½è®¾ç½®';

  @override
  String get settingsDownloadsSubtitle => 'ä¸‹è½½è·¯å¾„ã€éŸ³è´¨ç­‰...';

  @override
  String get settingsLocalTracks => 'æœ¬åœ°éŸ³è½¨';

  @override
  String get settingsLocalTracksSubtitle => 'æ‰«æã€ç®¡ç†æ–‡ä»¶å¤¹å’Œè‡ªåŠ¨æ‰«æè®¾ç½®ã€‚';

  @override
  String get settingsPlayer => 'æ’­æ”¾å™¨è®¾ç½®';

  @override
  String get settingsPlayerSubtitle => 'ä¸²æµéŸ³è´¨ã€è‡ªåŠ¨æ’­æ”¾ç­‰ã€‚';

  @override
  String get settingsPluginDefaults => 'æ’ä»¶é»˜è®¤é¡¹';

  @override
  String get settingsPluginDefaultsSubtitle => 'å‘çŽ°æºã€è§£æžå™¨ä¼˜å…ˆçº§ã€‚';

  @override
  String get settingsUIElements => 'ç•Œé¢ä¸ŽæœåŠ¡';

  @override
  String get settingsUIElementsSubtitle => 'è‡ªåŠ¨è½®æ’­ã€ç•Œé¢å¾®è°ƒç­‰ã€‚';

  @override
  String get settingsLastFM => 'Last.FM è®¾ç½®';

  @override
  String get settingsLastFMSubtitle => 'API å¯†é’¥ã€Secret å’Œæ’­æ”¾è®°å½•(Scrobble)è®¾ç½®ã€‚';

  @override
  String get settingsStorage => 'å­˜å‚¨ä¸Žå¤‡ä»½';

  @override
  String get settingsStorageSubtitle => 'å¤‡ä»½ã€ç¼“å­˜ã€åŽ†å²è®°å½•ã€æ¢å¤ç­‰...';

  @override
  String get settingsLanguageCountry => 'è¯­è¨€ä¸Žåœ°åŒº';

  @override
  String get settingsLanguageCountrySubtitle => 'é€‰æ‹©æ‚¨çš„è¯­è¨€å’Œå›½å®¶ã€‚';

  @override
  String get settingsAbout => 'å…³äºŽ';

  @override
  String get settingsAboutSubtitle => 'å…³äºŽåº”ç”¨ã€ç‰ˆæœ¬ã€å¼€å‘è€…ç­‰ã€‚';

  @override
  String get settingsScanning => 'æ­£åœ¨æ‰«æ';

  @override
  String get settingsMusicFolders => 'éŸ³ä¹æ–‡ä»¶å¤¹';

  @override
  String get settingsQuality => 'éŸ³è´¨';

  @override
  String get settingsHistory => 'åŽ†å²è®°å½•';

  @override
  String get settingsBackupRestore => 'å¤‡ä»½ä¸Žæ¢å¤';

  @override
  String get settingsAutomatic => 'è‡ªåŠ¨';

  @override
  String get settingsDangerZone => 'å±é™©åŒºåŸŸ';

  @override
  String get settingsScrobbling => 'æ’­æ”¾è®°å½•';

  @override
  String get settingsAuthentication => 'è®¤è¯';

  @override
  String get settingsHomeScreen => 'ä¸»é¡µè®¾ç½®';

  @override
  String get settingsChartVisibility => 'æŽ’è¡Œæ¦œå¯è§æ€§';

  @override
  String get dialogAddingToDownloadQueue => 'æ­£åœ¨æ·»åŠ åˆ°ä¸‹è½½é˜Ÿåˆ—';

  @override
  String get emptyNoInternet => 'æ— ç½‘ç»œè¿žæŽ¥ï¼';

  @override
  String get emptyNoContentPlugin => 'æœªåŠ è½½å†…å®¹æ’ä»¶ã€‚è¯·åœ¨æ’ä»¶ç®¡ç†å™¨ä¸­åŠ è½½ä¸€ä¸ªå†…å®¹è§£æžå™¨ã€‚';

  @override
  String get emptyRefreshingSource => 'æ­£åœ¨åˆ·æ–°å‘çŽ°æº... ä¹‹å‰çš„æ¥æºå·²ä¸å¯ç”¨ã€‚';

  @override
  String get emptyNoTracks => 'æš‚æ— éŸ³è½¨';

  @override
  String get emptyNoResults => 'æœªæ‰¾åˆ°åŒ¹é…é¡¹';

  @override
  String snackbarDeletedTrack(String title) {
    return 'å·²åˆ é™¤ \"$title\"';
  }

  @override
  String snackbarDeleteFailed(String title) {
    return 'åˆ é™¤ \"$title\" å¤±è´¥';
  }

  @override
  String get snackbarAddedToNextQueue => 'å·²æ·»åŠ åˆ°ä¸‹ä¸€é¦–æ’­æ”¾';

  @override
  String get snackbarAddedToQueue => 'å·²æ·»åŠ åˆ°é˜Ÿåˆ—';

  @override
  String snackbarAddedToLiked(String title) {
    return 'å·²å°† $title æ·»åŠ åˆ°å–œæ¬¢çš„éŸ³ä¹ï¼';
  }

  @override
  String snackbarNowPlaying(String name) {
    return 'æ­£åœ¨æ’­æ”¾ $name';
  }

  @override
  String snackbarPlaylistAddedToQueue(String name) {
    return 'å·²å°† $name æ·»åŠ åˆ°é˜Ÿåˆ—';
  }

  @override
  String get snackbarPlaylistUpdated => 'æ­Œå•å·²æ›´æ–°ï¼';

  @override
  String get snackbarLinkCopied => 'é“¾æŽ¥å·²å¤åˆ¶';

  @override
  String get snackbarCouldNotOpenLink => 'æ— æ³•æ‰“å¼€é“¾æŽ¥';

  @override
  String snackbarSongsAddedToQueue(int count) {
    return 'å·²å°† $count é¦–æ­Œæ›²æ·»åŠ åˆ°ä¸‹è½½é˜Ÿåˆ—';
  }

  @override
  String get searchHintExplore => 'æƒ³å¬ç‚¹ä»€ä¹ˆï¼Ÿ';

  @override
  String get searchHintLibrary => 'æœç´¢åº“...';

  @override
  String get searchHintPlaylists => 'æœç´¢æ­Œå•...';

  @override
  String get searchStartTyping => 'å¼€å§‹è¾“å…¥ä»¥æœç´¢...';

  @override
  String get searchNoSuggestions => 'æœªæ‰¾åˆ°å»ºè®®ï¼';

  @override
  String get searchNoResults => 'æœªæ‰¾åˆ°ç»“æžœï¼\nè¯·å°è¯•å…¶ä»–å…³é”®è¯æˆ–æ¥æºã€‚';

  @override
  String get searchFailed => 'æœç´¢å¤±è´¥ï¼';

  @override
  String get searchDiscover => 'å‘çŽ°ç¾Žå¦™éŸ³ä¹...';

  @override
  String get searchSources => 'æ¥æº';

  @override
  String get searchNoPlugins => 'æœªå®‰è£…æ’ä»¶';

  @override
  String get searchTracks => 'éŸ³è½¨';

  @override
  String get searchAlbums => 'ä¸“è¾‘';

  @override
  String get searchArtists => 'è‰ºäºº';

  @override
  String get searchPlaylists => 'æ­Œå•';

  @override
  String get exploreDiscover => 'å‘çŽ°';

  @override
  String get exploreRecently => 'æœ€è¿‘æ’­æ”¾';

  @override
  String get exploreLastFmPicks => 'Last.Fm ç²¾é€‰';

  @override
  String get exploreFailedToLoad => 'åŠ è½½ä¸»é¡µç‰ˆå—å¤±è´¥ã€‚';

  @override
  String get libraryTitle => 'éŸ³ä¹åº“';

  @override
  String get libraryEmptyState => 'æ‚¨çš„éŸ³ä¹åº“æœ‰äº›å†·æ¸…ã€‚æ·»åŠ ä¸€äº›éŸ³ä¹è®©å®ƒäº®èµ·æ¥å§ï¼';

  @override
  String libraryIn(String playlistName) {
    return 'ä½äºŽ $playlistName';
  }

  @override
  String get menuAddToPlaylist => 'æ·»åŠ åˆ°æ­Œå•';

  @override
  String get menuSmartReplace => 'æ™ºèƒ½æ›¿æ¢';

  @override
  String get menuShare => 'åˆ†äº«';

  @override
  String get menuAvailableOffline => 'ç¦»çº¿å¯ç”¨';

  @override
  String get menuDownload => 'ä¸‹è½½';

  @override
  String get menuOpenOriginalLink => 'æ‰“å¼€åŽŸå§‹é“¾æŽ¥';

  @override
  String get menuDeleteTrack => 'åˆ é™¤';

  @override
  String get tooltipRemoveFromLibrary => 'ä»ŽéŸ³ä¹åº“ç§»é™¤';

  @override
  String get tooltipSaveToLibrary => 'ä¿å­˜åˆ°éŸ³ä¹åº“';

  @override
  String get tooltipOpenOriginalLink => 'æ‰“å¼€åŽŸå§‹é“¾æŽ¥';

  @override
  String get tooltipAvailableOffline => 'ç¦»çº¿å¯ç”¨';

  @override
  String get tooltipMoreOptions => 'æ›´å¤šé€‰é¡¹';

  @override
  String get appuiTitle => 'ç•Œé¢ä¸ŽæœåŠ¡';

  @override
  String get appuiAutoSlideCharts => 'è‡ªåŠ¨è½®æ’­æ¦œå•';

  @override
  String get appuiAutoSlideChartsSubtitle => 'åœ¨é¦–é¡µè‡ªåŠ¨æ»‘åŠ¨å±•ç¤ºæ¦œå•ã€‚';

  @override
  String get appuiLastFmPicksSubtitle => 'æ˜¾ç¤ºæ¥è‡ª Last.FM çš„å»ºè®®ã€‚éœ€è¦ç™»å½•å¹¶é‡å¯ã€‚';

  @override
  String get appuiNoChartsAvailable => 'æš‚æ— å¯ç”¨æ¦œå•ã€‚è¯·åŠ è½½æ¦œå•æä¾›ç¨‹åºæ’ä»¶ã€‚';

  @override
  String get appuiLoginToLastFm => 'è¯·å…ˆç™»å½• Last.FMã€‚';

  @override
  String get appuiShowInCarousel => 'åœ¨ä¸»é¡µè½®æ’­å›¾ä¸­æ˜¾ç¤ºã€‚';

  @override
  String get countrySettingTitle => 'å›½å®¶ä¸Žè¯­è¨€';

  @override
  String get countrySettingAutoDetect => 'è‡ªåŠ¨æ£€æµ‹å›½å®¶';

  @override
  String get countrySettingAutoDetectSubtitle => 'æ‰“å¼€åº”ç”¨æ—¶è‡ªåŠ¨æ£€æµ‹æ‚¨æ‰€åœ¨çš„å›½å®¶ã€‚';

  @override
  String get countrySettingCountryLabel => 'å›½å®¶';

  @override
  String get countrySettingLanguageLabel => 'è¯­è¨€';

  @override
  String get countrySettingSystemDefault => 'ç³»ç»Ÿé»˜è®¤';

  @override
  String get downloadSettingTitle => 'ä¸‹è½½';

  @override
  String get downloadSettingQuality => 'ä¸‹è½½éŸ³è´¨';

  @override
  String get downloadSettingQualitySubtitle => 'ä¸‹è½½éŸ³è½¨æ—¶çš„é€šç”¨éŸ³è´¨åå¥½ã€‚';

  @override
  String get downloadSettingFolder => 'ä¸‹è½½æ–‡ä»¶å¤¹';

  @override
  String get downloadSettingResetFolder => 'é‡ç½®ä¸‹è½½æ–‡ä»¶å¤¹';

  @override
  String get downloadSettingResetFolderSubtitle => 'æ¢å¤é»˜è®¤ä¸‹è½½è·¯å¾„ã€‚';

  @override
  String get lastfmTitle => 'Last.FM';

  @override
  String get lastfmScrobbleTracks => 'è®°å½•æ’­æ”¾è®°å½•(Scrobble)';

  @override
  String get lastfmScrobbleTracksSubtitle => 'å°†æ’­æ”¾è¿‡çš„éŸ³è½¨å‘é€åˆ°æ‚¨çš„ Last.FM æ¡£æ¡ˆã€‚';

  @override
  String get lastfmAuthFirst => 'è¯·å…ˆè®¤è¯ Last.FM APIã€‚';

  @override
  String get lastfmAuthenticatedAs => 'å·²è®¤è¯ä¸º';

  @override
  String get lastfmAuthFailed => 'è®¤è¯å¤±è´¥ï¼š';

  @override
  String get lastfmNotAuthenticated => 'æœªè®¤è¯';

  @override
  String get lastfmSteps =>
      'è®¤è¯æ­¥éª¤ï¼š\n1. åœ¨ last.fm åˆ›å»ºæˆ–ç™»å½•è´¦å·\n2. åœ¨ last.fm/api/account/create ç”Ÿæˆ API å¯†é’¥\n3. åœ¨ä¸‹æ–¹è¾“å…¥æ‚¨çš„ API Key å’Œ Secret\n4. ç‚¹å‡»â€œå¼€å§‹è®¤è¯â€å¹¶åœ¨æµè§ˆå™¨ä¸­æ‰¹å‡†\n5. ç‚¹å‡»â€œèŽ·å–å¹¶ä¿å­˜ä¼šè¯å¯†é’¥â€ä»¥å®Œæˆ';

  @override
  String get lastfmApiKey => 'API å¯†é’¥';

  @override
  String get lastfmApiSecret => 'API Secret';

  @override
  String get lastfmStartAuth => '1. å¼€å§‹è®¤è¯';

  @override
  String get lastfmGetSession => '2. èŽ·å–å¹¶ä¿å­˜ä¼šè¯å¯†é’¥';

  @override
  String get lastfmRemoveKeys => 'ç§»é™¤å¯†é’¥';

  @override
  String get lastfmStartAuthFirst => 'è¯·å…ˆå¼€å§‹è®¤è¯ï¼Œç„¶åŽåœ¨æµè§ˆå™¨ä¸­æ‰¹å‡†ã€‚';

  @override
  String get localSettingTitle => 'æœ¬åœ°éŸ³è½¨';

  @override
  String get localSettingAutoScan => 'å¯åŠ¨æ—¶è‡ªåŠ¨æ‰«æ';

  @override
  String get localSettingAutoScanSubtitle => 'åº”ç”¨å¯åŠ¨æ—¶è‡ªåŠ¨æ‰«ææ–°çš„æœ¬åœ°éŸ³è½¨ã€‚';

  @override
  String get localSettingLastScan => 'ä¸Šæ¬¡æ‰«æ';

  @override
  String get localSettingNeverScanned => 'ä»Žæœªæ‰«æ';

  @override
  String get localSettingScanInProgress => 'æ‰«æä¸­...';

  @override
  String get localSettingScanNowSubtitle => 'æ‰‹åŠ¨è§¦å‘å…¨é‡éŸ³ä¹åº“æ‰«æã€‚';

  @override
  String get localSettingNoFolders => 'å°šæœªæ·»åŠ æ–‡ä»¶å¤¹ã€‚æ·»åŠ æ–‡ä»¶å¤¹ä»¥å¼€å§‹æ‰«æã€‚';

  @override
  String get localSettingAddFolder => 'æ·»åŠ æ–‡ä»¶å¤¹';

  @override
  String get playerSettingTitle => 'æ’­æ”¾å™¨è®¾ç½®';

  @override
  String get playerSettingStreamingHeader => 'ä¸²æµ';

  @override
  String get playerSettingStreamQuality => 'ä¸²æµéŸ³è´¨';

  @override
  String get playerSettingStreamQualitySubtitle => 'åœ¨çº¿æ’­æ”¾æ—¶çš„å…¨å±€éŸ³é¢‘æ¯”ç‰¹çŽ‡ã€‚';

  @override
  String get playerSettingQualityLow => 'ä½Ž';

  @override
  String get playerSettingQualityMedium => 'ä¸­';

  @override
  String get playerSettingQualityHigh => 'é«˜';

  @override
  String get playerSettingPlaybackHeader => 'æ’­æ”¾';

  @override
  String get playerSettingAutoPlay => 'è‡ªåŠ¨æ’­æ”¾';

  @override
  String get playerSettingAutoPlaySubtitle => 'é˜Ÿåˆ—ç»“æŸæ—¶è‡ªåŠ¨æ·»åŠ ç›¸ä¼¼æ­Œæ›²ã€‚';

  @override
  String get playerSettingAutoFallback => 'è‡ªåŠ¨å›žé€€æ’­æ”¾';

  @override
  String get playerSettingAutoFallbackSubtitle => 'å¦‚æžœæ’ä»¶ç¼ºå¤±æˆ–æ— æ³•æ’­æ”¾ï¼Œå°è¯•ä½¿ç”¨å…¼å®¹çš„è§£æžå™¨ã€‚';

  @override
  String get playerSettingCrossfade => 'æ·¡å…¥æ·¡å‡º';

  @override
  String get playerSettingCrossfadeOff => 'å…³é—­';

  @override
  String get playerSettingCrossfadeInstant => 'æ­Œæ›²å³æ—¶åˆ‡æ¢';

  @override
  String playerSettingCrossfadeBlend(int seconds) {
    return 'æ›²é—´ $seconds ç§’æ··éŸ³';
  }

  @override
  String get playerSettingEqualizer => 'å‡è¡¡å™¨';

  @override
  String get playerSettingEqualizerActive => 'å·²å¼€å¯';

  @override
  String playerSettingEqualizerActivePreset(String preset) {
    return 'å·²å¼€å¯ â€” $preset é¢„è®¾';
  }

  @override
  String get playerSettingEqualizerSubtitle => 'é€šè¿‡ FFmpeg å®žçŽ°çš„ 10 æ®µå‚æ•°å‡è¡¡å™¨ã€‚';

  @override
  String get pluginDefaultsTitle => 'æ’ä»¶é»˜è®¤é¡¹';

  @override
  String get pluginDefaultsDiscoverHeader => 'å‘çŽ°æº';

  @override
  String get pluginDefaultsNoResolver => 'æœªåŠ è½½å†…å®¹è§£æžå™¨ã€‚åŠ è½½æ’ä»¶ä»¥é€‰æ‹©å‘çŽ°æºã€‚';

  @override
  String get pluginDefaultsAutomaticSubtitle => 'ä½¿ç”¨ç¬¬ä¸€ä¸ªå¯ç”¨çš„å†…å®¹è§£æžå™¨ã€‚';

  @override
  String get pluginDefaultsPriorityHeader => 'è§£æžå™¨ä¼˜å…ˆçº§';

  @override
  String get pluginDefaultsNoPriority => 'æœªåŠ è½½å†…å®¹è§£æžå™¨ã€‚åŠ è½½æ’ä»¶åŽï¼Œä¼˜å…ˆçº§æŽ’åºå°†æ˜¾ç¤ºåœ¨è¿™é‡Œã€‚';

  @override
  String get pluginDefaultsPriorityDesc =>
      'æ‹–åŠ¨ä»¥é‡æ–°æŽ’åºã€‚è§£æžæ¦œå•é¡¹æˆ–å¯¼å…¥éŸ³è½¨æ—¶ï¼Œå°†é¦–å…ˆå°è¯•ä¼˜å…ˆçº§è¾ƒé«˜çš„è§£æžå™¨ã€‚';

  @override
  String get pluginDefaultsLyricsHeader => 'æ­Œè¯ä¼˜å…ˆçº§';

  @override
  String get pluginDefaultsLyricsNone => 'æœªåŠ è½½æ­Œè¯æä¾›ç¨‹åºã€‚';

  @override
  String get pluginDefaultsLyricsDesc => 'æ‹–åŠ¨ä»¥é‡æ–°æŽ’åºæ­Œè¯æä¾›ç¨‹åºã€‚å°†é¦–å…ˆå°è¯•ç¬¬ä¸€ä¸ªæä¾›ç¨‹åºã€‚';

  @override
  String get pluginDefaultsSuggestionsHeader => 'æœç´¢å»ºè®®';

  @override
  String get pluginDefaultsSuggestionsNone => 'æœªåŠ è½½å»ºè®®æä¾›ç¨‹åºã€‚';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlyTitle => 'æ— ';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlySubtitle => 'ä»…ä½¿ç”¨æœç´¢åŽ†å²ã€‚';

  @override
  String get storageSettingTitle => 'å­˜å‚¨';

  @override
  String get storageClearHistoryEvery => 'å®šæœŸæ¸…é™¤åŽ†å²è®°å½•';

  @override
  String get storageClearHistorySubtitle => 'åœ¨é€‰å®šçš„æ—¶é—´æ®µåŽæ¸…é™¤æ’­æ”¾åŽ†å²ã€‚';

  @override
  String storageDays(int count) {
    return '$count å¤©';
  }

  @override
  String storageBackupCreatedAt(String path) {
    return 'å¤‡ä»½å·²åˆ›å»ºäºŽ $path';
  }

  @override
  String storageBackupShareFailed(String error) {
    return 'åˆ†äº«å¤‡ä»½å¤±è´¥: $error';
  }

  @override
  String get storageRestoreBackup => 'æ¢å¤å¤‡ä»½';

  @override
  String get storageRestoreBackupSubtitle => 'ä»Žå¤‡ä»½æ–‡ä»¶æ¢å¤æ‚¨çš„è®¾ç½®å’Œæ•°æ®ã€‚';

  @override
  String get storageAutoBackup => 'è‡ªåŠ¨å¤‡ä»½';

  @override
  String get storageAutoLyrics => 'è‡ªåŠ¨ä¿å­˜æ­Œè¯';

  @override
  String get storageAutoLyricsSubtitle => 'æ’­æ”¾æ­Œæ›²æ—¶è‡ªåŠ¨ä¿å­˜æ­Œè¯ã€‚';

  @override
  String get storageResetApp => 'é‡ç½® Viberrr åº”ç”¨';

  @override
  String get storageResetConfirmTitle => 'ç¡®è®¤é‡ç½®';

  @override
  String get storageResetButton => 'é‡ç½®';

  @override
  String get storageRestoreOptionsTitle => 'æ¢å¤é€‰é¡¹';

  @override
  String get storageRestoreContinue => 'ç»§ç»­';

  @override
  String get storageRestoreConfirmTitle => 'ç¡®è®¤æ¢å¤';

  @override
  String get storageRestoreYes => 'æ˜¯çš„ï¼Œæ¢å¤';

  @override
  String get storageRestoring => 'æ­£åœ¨æ¢å¤é€‰å®šçš„æ•°æ®...\nè¯·ç­‰å¾…æ“ä½œå®Œæˆã€‚';

  @override
  String get storageRestoreFailedTitle => 'æ¢å¤å¤±è´¥';

  @override
  String get updateSettingTitle => 'æ›´æ–°';

  @override
  String get updateCheckForUpdates => 'æ£€æŸ¥æ›´æ–°';

  @override
  String get updateCheckSubtitle => 'æŸ¥çœ‹æ˜¯å¦æœ‰æ–°ç‰ˆæœ¬çš„ Viberrr å¯ç”¨ã€‚';

  @override
  String get updateAutoNotify => 'è‡ªåŠ¨æ›´æ–°é€šçŸ¥';

  @override
  String get updateAutoNotifySubtitle => 'åº”ç”¨å¯åŠ¨æ—¶å¦‚æœ‰æ–°ç‰ˆæœ¬å°†æ”¶åˆ°é€šçŸ¥ã€‚';

  @override
  String get updateCheckTitle => 'æ£€æŸ¥æ›´æ–°';

  @override
  String get updateUpToDate => 'ViberrrðŸŒ¸ å·²ç»æ˜¯æœ€æ–°ç‰ˆæœ¬ï¼';

  @override
  String get updateViewPreRelease => 'æŸ¥çœ‹æœ€æ–°é¢„å‘å¸ƒç‰ˆ';

  @override
  String updateCurrentVersion(String curr, String build) {
    return 'å½“å‰ç‰ˆæœ¬: $curr + $build';
  }

  @override
  String get updateNewVersionAvailable => 'ViberrrðŸŒ¸ æ–°ç‰ˆæœ¬çŽ°å·²å¯ç”¨ï¼';

  @override
  String updateVersion(String ver, String build) {
    return 'ç‰ˆæœ¬: $ver+$build';
  }

  @override
  String get updateDownloadNow => 'ç«‹å³ä¸‹è½½';

  @override
  String get updateChecking => 'æ­£åœ¨æ£€æŸ¥æ˜¯å¦æœ‰æ–°ç‰ˆæœ¬ï¼';

  @override
  String get timerTitle => 'ç¡çœ å®šæ—¶å™¨';

  @override
  String get timerInterludeMessage => 'éŸ³ä¹å°†åœ¨ä»¥ä¸‹æ—¶é—´åŽåœæ­¢...';

  @override
  String get timerHours => 'å°æ—¶';

  @override
  String get timerMinutes => 'åˆ†é’Ÿ';

  @override
  String get timerSeconds => 'ç§’';

  @override
  String get timerStop => 'åœæ­¢å®šæ—¶å™¨';

  @override
  String get timerFinishedMessage => 'éŸ³ä¹å·²åœæ­¢æ’­æ”¾ã€‚ç¥ä½ å¥½æ¢¦ ðŸ¥°ã€‚';

  @override
  String get timerGotIt => 'çŸ¥é“äº†ï¼';

  @override
  String get timerSetTimeError => 'è¯·è®¾ç½®æ—¶é—´';

  @override
  String get timerStart => 'å¯åŠ¨å®šæ—¶å™¨';

  @override
  String get notificationsTitle => 'é€šçŸ¥';

  @override
  String get recentsTitle => 'åŽ†å²è®°å½•';

  @override
  String playlistByCreator(String creator) {
    return 'åˆ›å»ºè€…ï¼š$creator';
  }

  @override
  String get playlistYou => 'æ‚¨';

  @override
  String get pluginManagerTitle => 'æ’ä»¶';

  @override
  String get pluginManagerEmpty => 'æœªå®‰è£…æ’ä»¶ã€‚\nç‚¹å‡» + æ·»åŠ  .bex æ–‡ä»¶ã€‚';

  @override
  String get pluginManagerFilterAll => 'å…¨éƒ¨';

  @override
  String get pluginManagerFilterContent => 'å†…å®¹è§£æžå™¨';

  @override
  String get pluginManagerFilterCharts => 'æ¦œå•ç¨‹åº';

  @override
  String get pluginManagerFilterLyrics => 'æ­Œè¯ç¨‹åº';

  @override
  String get pluginManagerFilterSuggestions => 'å»ºè®®ç¨‹åº';

  @override
  String get pluginManagerFilterImporters => 'å¯¼å…¥ç¨‹åº';

  @override
  String get pluginManagerTooltipRefresh => 'åˆ·æ–°';

  @override
  String get pluginManagerTooltipInstall => 'å®‰è£…æ’ä»¶';

  @override
  String get pluginManagerNoMatch => 'æ²¡æœ‰åŒ¹é…æ­¤è¿‡æ»¤å™¨çš„æ’ä»¶';

  @override
  String pluginManagerPickFailed(String error) {
    return 'é€‰æ‹©æ–‡ä»¶å¤±è´¥: $error';
  }

  @override
  String get pluginManagerInstalling => 'æ­£åœ¨å®‰è£…æ’ä»¶...';

  @override
  String get pluginManagerTypeContentResolver => 'å†…å®¹è§£æžå™¨';

  @override
  String get pluginManagerTypeChartProvider => 'æ¦œå•æä¾›ç¨‹åº';

  @override
  String get pluginManagerTypeLyricsProvider => 'æ­Œè¯æä¾›ç¨‹åº';

  @override
  String get pluginManagerTypeSuggestionProvider => 'æœç´¢å»ºè®®';

  @override
  String get pluginManagerTypeContentImporter => 'å†…å®¹å¯¼å…¥ç¨‹åº';

  @override
  String get pluginManagerDeleteTitle => 'åˆ é™¤æ’ä»¶ï¼Ÿ';

  @override
  String pluginManagerDeleteMessage(String name) {
    return 'ç¡®å®šè¦åˆ é™¤ \"$name\" å—ï¼Ÿè¿™å°†æ°¸ä¹…ç§»é™¤å…¶æ–‡ä»¶ã€‚';
  }

  @override
  String get pluginManagerDeleteAction => 'åˆ é™¤';

  @override
  String get pluginManagerCancel => 'å–æ¶ˆ';

  @override
  String get pluginManagerEnablePlugin => 'å¯ç”¨æ’ä»¶';

  @override
  String get pluginManagerUnloadPlugin => 'å¸è½½æ’ä»¶';

  @override
  String get pluginManagerDeleting => 'æ­£åœ¨åˆ é™¤...';

  @override
  String get pluginManagerApiKeysTitle => 'API å¯†é’¥';

  @override
  String get pluginManagerApiKeysSaved => 'API å¯†é’¥å·²ä¿å­˜';

  @override
  String get pluginManagerSave => 'ä¿å­˜';

  @override
  String get pluginManagerDetailVersion => 'ç‰ˆæœ¬';

  @override
  String get pluginManagerDetailType => 'ç±»åž‹';

  @override
  String get pluginManagerDetailPublisher => 'å‘å¸ƒè€…';

  @override
  String get pluginManagerDetailLastUpdated => 'æœ€åŽæ›´æ–°';

  @override
  String get pluginManagerDetailCreated => 'åˆ›å»ºæ—¶é—´';

  @override
  String get pluginManagerDetailHomepage => 'ä¸»é¡µ';

  @override
  String get pluginManagerDeleteStorageTitle => 'åˆ é™¤æ’ä»¶æ•°æ®ï¼Ÿ';

  @override
  String pluginManagerDeleteStorageMessage(String name) {
    return 'æ˜¯å¦åŒæ—¶ç§»é™¤ \"$name\" ä¿å­˜çš„ API å¯†é’¥å’Œè®¾ç½®ï¼Ÿ';
  }

  @override
  String get pluginManagerDeleteStorageKeep => 'ä¿ç•™æ•°æ®';

  @override
  String get pluginManagerDeleteStorageRemove => 'ç§»é™¤æ•°æ®';

  @override
  String get segmentsSheetTitle => 'ç‰‡æ®µ';

  @override
  String get segmentsSheetEmpty => 'æš‚æ— å¯ç”¨ç‰‡æ®µ';

  @override
  String get segmentsSheetUntitled => 'æ— æ ‡é¢˜ç‰‡æ®µ';

  @override
  String get smartReplaceTitle => 'æ™ºèƒ½æ›¿æ¢';

  @override
  String smartReplaceSubtitle(String title) {
    return 'ä¸º \"$title\" é€‰æ‹©ä¸€ä¸ªå¯æ’­æ”¾çš„æ›¿ä»£æºï¼Œå¹¶æ›´æ–°å·²ä¿å­˜çš„æ­Œå•å¼•ç”¨ã€‚';
  }

  @override
  String get smartReplaceClose => 'å…³é—­';

  @override
  String get smartReplaceNoMatch => 'æœªæ‰¾åˆ°æ›¿ä»£æº';

  @override
  String get smartReplaceNoMatchSubtitle => 'åŠ è½½çš„è§£æžå™¨æ’ä»¶å‡æœªè¿”å›žè¶³å¤ŸåŒ¹é…çš„ç»“æžœã€‚';

  @override
  String get smartReplaceBestMatch => 'æœ€ä½³åŒ¹é…';

  @override
  String get smartReplaceSearchFailed => 'æœç´¢å¤±è´¥';

  @override
  String smartReplaceApplyFailed(String error) {
    return 'æ™ºèƒ½æ›¿æ¢å¤±è´¥: $error';
  }

  @override
  String smartReplaceApplied(String queue) {
    return 'å·²åº”ç”¨æ›¿ä»£æº$queueã€‚';
  }

  @override
  String get smartReplaceQueueUpdated => 'å¹¶æ›´æ–°äº†é˜Ÿåˆ—';

  @override
  String get playerUnknownQueue => 'æœªçŸ¥';

  @override
  String playerLiked(String title) {
    return 'å·²å–œæ¬¢ $titleï¼ï¼';
  }

  @override
  String playerUnliked(String title) {
    return 'å·²å–æ¶ˆå–œæ¬¢ $titleï¼ï¼';
  }

  @override
  String get offlineNoDownloads => 'æš‚æ— ä¸‹è½½';

  @override
  String get offlineTitle => 'ç¦»çº¿';

  @override
  String get offlineSearchHint => 'æœç´¢æ‚¨çš„æ­Œæ›²...';

  @override
  String get offlineRefreshTooltip => 'åˆ·æ–°ä¸‹è½½é¡¹';

  @override
  String get offlineCloseSearch => 'å…³é—­æœç´¢';

  @override
  String get offlineSearchTooltip => 'æœç´¢';

  @override
  String get offlineOpenFailed => 'æ— æ³•æ‰“å¼€æ­¤ç¦»çº¿éŸ³è½¨ã€‚è¯·å°è¯•åˆ·æ–°ä¸‹è½½é¡¹ã€‚';

  @override
  String get offlinePlayFailed => 'æ— æ³•æ’­æ”¾æ­¤ç¦»çº¿æ­Œæ›²ã€‚è¯·é‡è¯•ã€‚';

  @override
  String albumViewTrackCount(int count) {
    return '$count é¦–æ­Œæ›²';
  }

  @override
  String get albumViewLoadFailed => 'åŠ è½½ä¸“è¾‘å¤±è´¥';

  @override
  String get aboutCraftingSubtitle => 'ç”¨ä»£ç ç¼–ç»‡äº¤å“ä¹ã€‚';

  @override
  String get aboutFollowGitHub => 'åœ¨ GitHub ä¸Šå…³æ³¨ä»–';

  @override
  String get aboutSendInquiry => 'å‘é€å•†åŠ¡å’¨è¯¢';

  @override
  String get aboutCreativeHighlights => 'æ›´æ–°ä¸Žåˆ›ä½œäº®ç‚¹';

  @override
  String get aboutTipQuote => 'å–œæ¬¢ Viberrr å—ï¼Ÿå°å°çš„æ‰“èµèƒ½è®©å®ƒæŒç»­ç»½æ”¾ã€‚ðŸŒ¸';

  @override
  String get aboutTipButton => 'æˆ‘è¦èµžèµ';

  @override
  String get aboutTipDesc => 'æˆ‘å¸Œæœ› Viberrr è¶Šæ¥è¶Šå¥½ã€‚';

  @override
  String get aboutGitHub => 'GitHub';

  @override
  String get songInfoSectionDetails => 'æ­Œæ›²è¯¦æƒ…';

  @override
  String get songInfoSectionTechnical => 'æŠ€æœ¯ä¿¡æ¯';

  @override
  String get songInfoSectionActions => 'æ“ä½œ';

  @override
  String get songInfoLabelTitle => 'æ ‡é¢˜';

  @override
  String get songInfoLabelArtist => 'è‰ºäºº';

  @override
  String get songInfoLabelAlbum => 'ä¸“è¾‘';

  @override
  String get songInfoLabelDuration => 'æ—¶é•¿';

  @override
  String get songInfoLabelSource => 'æ¥æº';

  @override
  String get songInfoLabelMediaId => 'åª’ä½“ ID';

  @override
  String get songInfoLabelPluginId => 'æ’ä»¶ ID';

  @override
  String get songInfoCopyId => 'å¤åˆ¶ ID';

  @override
  String get songInfoCopyLink => 'å¤åˆ¶é“¾æŽ¥';

  @override
  String get songInfoOpenBrowser => 'åœ¨æµè§ˆå™¨ä¸­æ‰“å¼€';

  @override
  String get songInfoIdCopied => 'åª’ä½“ ID å·²å¤åˆ¶';

  @override
  String get songInfoLinkCopied => 'é“¾æŽ¥å·²å¤åˆ¶';

  @override
  String get songInfoNoLink => 'æ— å¯ç”¨é“¾æŽ¥';

  @override
  String get songInfoOpenFailed => 'æ— æ³•æ‰“å¼€é“¾æŽ¥';

  @override
  String get songInfoUpdateMetadata => 'èŽ·å–æœ€æ–°å…ƒæ•°æ®';

  @override
  String get songInfoMetadataUpdated => 'å…ƒæ•°æ®å·²æ›´æ–°';

  @override
  String get songInfoMetadataUpdateFailed => 'æ— æ³•æ›´æ–°å…ƒæ•°æ®';

  @override
  String get songInfoMetadataUnavailable => 'æ­¤æ¥æºä¸æ”¯æŒåˆ·æ–°å…ƒæ•°æ®';

  @override
  String get songInfoSearchTitle => 'åœ¨ Viberrr ä¸­æœç´¢æ­¤æ­Œæ›²';

  @override
  String get songInfoSearchArtist => 'åœ¨ Viberrr ä¸­æœç´¢æ­¤è‰ºäºº';

  @override
  String get songInfoSearchAlbum => 'åœ¨ Viberrr ä¸­æœç´¢æ­¤ä¸“è¾‘';

  @override
  String get eqTitle => 'å‡è¡¡å™¨';

  @override
  String get chartNoItems => 'æ­¤æ¦œå•ä¸­æ²¡æœ‰é¡¹ç›®';

  @override
  String get chartLoadFailed => 'åŠ è½½æ¦œå•å¤±è´¥';

  @override
  String get chartPlay => 'æ’­æ”¾';

  @override
  String get chartResolving => 'æ­£åœ¨è§£æž';

  @override
  String get chartReady => 'å°±ç»ª';

  @override
  String get chartAddToPlaylist => 'æ·»åŠ åˆ°æ­Œå•';

  @override
  String get chartNoResolver => 'æœªåŠ è½½å†…å®¹è§£æžå™¨ã€‚è¯·å®‰è£…æ’ä»¶ä»¥æ’­æ”¾ã€‚';

  @override
  String get chartResolveFailed => 'æ— æ³•è§£æžã€‚æ­£åœ¨è½¬ä¸ºæœç´¢...';

  @override
  String get chartNoResolverAdd => 'æœªåŠ è½½å†…å®¹è§£æžå™¨ã€‚';

  @override
  String get chartNoMatch => 'æœªæ‰¾åˆ°åŒ¹é…é¡¹ã€‚è¯·å°è¯•æ‰‹åŠ¨æœç´¢ã€‚';

  @override
  String get chartStatPeak => 'æœ€é«˜';

  @override
  String get chartStatWeeks => 'å‘¨æ•°';

  @override
  String get chartStatChange => 'å˜åŒ–';

  @override
  String menuSharePreparing(String title) {
    return 'æ­£åœ¨å‡†å¤‡åˆ†äº« \"$title\"ã€‚';
  }

  @override
  String get menuOpenLinkFailed => 'æ— æ³•æ‰“å¼€é“¾æŽ¥';

  @override
  String get localMusicFolders => 'éŸ³ä¹æ–‡ä»¶å¤¹';

  @override
  String get localMusicRemoveFolder => 'ç§»é™¤æ–‡ä»¶å¤¹';

  @override
  String get localMusicCloseSearch => 'å…³é—­æœç´¢';

  @override
  String get localMusicOpenSearch => 'æœç´¢';

  @override
  String get localMusicNoMusicFound => 'æœªæ‰¾åˆ°æœ¬åœ°éŸ³ä¹';

  @override
  String get localMusicNoSearchResults => 'æœªæ‰¾åˆ°åŒ¹é…æœç´¢çš„éŸ³è½¨ã€‚';

  @override
  String localMusicTrackCount(int count) {
    return '$count é¦–æ­Œæ›²';
  }

  @override
  String get importSongsTitle => 'å¯¼å…¥æ­Œæ›²';

  @override
  String get importNoPluginsLoaded => 'æœªåŠ è½½å†…å®¹å¯¼å…¥æ’ä»¶ã€‚\nè¯·å®‰è£…å¯¼å…¥æ’ä»¶ä»¥ä»Žå¤–éƒ¨æœåŠ¡å¯¼å…¥æ­Œå•ã€‚';

  @override
  String get importViberrrFiles => 'å¯¼å…¥ Viberrr æ–‡ä»¶';

  @override
  String get importM3UFiles => 'å¯¼å…¥ M3U æ­Œå•';

  @override
  String get importM3UNameDialogTitle => 'æ­Œå•åç§°';

  @override
  String get importM3UNameHint => 'ä¸ºæ­¤æ­Œå•è¾“å…¥åç§°';

  @override
  String get importM3UNoTracks => 'M3U æ–‡ä»¶ä¸­æœªæ‰¾åˆ°æœ‰æ•ˆéŸ³è½¨ã€‚';

  @override
  String get importNoteTitle => 'æ³¨';

  @override
  String get importNoteMessage =>
      'æ‚¨åªèƒ½å¯¼å…¥ç”± Viberrr åˆ›å»ºçš„æ–‡ä»¶ã€‚\nå¦‚æžœæ–‡ä»¶æ¥è‡ªå…¶ä»–æ¥æºï¼Œå°†æ— æ³•å·¥ä½œã€‚æ˜¯å¦ä»è¦ç»§ç»­ï¼Ÿ';

  @override
  String get importTitle => 'å¯¼å…¥';

  @override
  String get importCheckingUrl => 'æ­£åœ¨æ£€æŸ¥ URL...';

  @override
  String get importFetchingTracks => 'æ­£åœ¨èŽ·å–éŸ³è½¨...';

  @override
  String get importSavingToLibrary => 'æ­£åœ¨ä¿å­˜åˆ°éŸ³ä¹åº“...';

  @override
  String get importPasteUrlHint => 'ç²˜è´´æ­Œå•æˆ–ä¸“è¾‘ URL ä»¥å¯¼å…¥';

  @override
  String get importAction => 'å¯¼å…¥';

  @override
  String importTrackCount(int count) {
    return '$count é¦–æ­Œæ›²';
  }

  @override
  String importResolvingProgress(int done, int total) {
    return 'æ­£åœ¨è§£æžéŸ³è½¨ï¼š$done / $total';
  }

  @override
  String importSaveTracks(int count) {
    return 'ä¿å­˜ $count é¦–éŸ³è½¨';
  }

  @override
  String importTracksSaved(int count) {
    return 'å·²ä¿å­˜ $count é¦–éŸ³è½¨ï¼';
  }

  @override
  String get importDone => 'å®Œæˆ';

  @override
  String get importMore => 'å¯¼å…¥æ›´å¤š';

  @override
  String get importUnknownError => 'æœªçŸ¥é”™è¯¯';

  @override
  String get importTryAgain => 'é‡è¯•';

  @override
  String get importSkipTrack => 'è·³è¿‡æ­¤éŸ³è½¨';

  @override
  String get importMatchOptions => 'åŒ¹é…é€‰é¡¹';

  @override
  String get importSkipped => 'å·²è·³è¿‡';

  @override
  String get importReorderTip => 'é•¿æŒ‰æ­Œå•ä»¥å¼€å§‹é‡æ–°æŽ’åº';

  @override
  String get importErrorCannotHandleUrl => 'æ­¤æ’ä»¶æ— æ³•å¤„ç†æä¾›çš„ URLã€‚';

  @override
  String get importErrorUnexpectedResponse => 'æ’ä»¶è¿”å›žæ„å¤–å“åº”ã€‚';

  @override
  String importErrorFailedToCheck(String error) {
    return 'æ£€æŸ¥ URL å¤±è´¥: $error';
  }

  @override
  String importErrorFailedToFetchInfo(String error) {
    return 'èŽ·å–é›†åˆä¿¡æ¯å¤±è´¥: $error';
  }

  @override
  String importErrorFailedToFetchTracks(String error) {
    return 'èŽ·å–éŸ³è½¨å¤±è´¥: $error';
  }

  @override
  String importErrorFailedToSave(String error) {
    return 'ä¿å­˜æ­Œå•å¤±è´¥: $error';
  }

  @override
  String get playlistPinToTop => 'ç½®é¡¶';

  @override
  String get playlistUnpin => 'å–æ¶ˆç½®é¡¶';

  @override
  String get snackbarInvalidFileFormat => 'æ— æ•ˆçš„æ–‡ä»¶æ ¼å¼';

  @override
  String get snackbarProcessingFile => 'æ­£åœ¨å¤„ç†æ–‡ä»¶...';

  @override
  String get pluginManagerTabInstalled => 'å·²å®‰è£…';

  @override
  String get pluginManagerTabStore => 'æ’ä»¶å•†åº—';

  @override
  String get pluginManagerSelectPackage => 'é€‰æ‹©æ’ä»¶åŒ… (.bex)';

  @override
  String get pluginManagerOutdatedManifest => 'æ­¤æ’ä»¶ä½¿ç”¨æ—§ç‰ˆæ¸…å•ã€‚æŸäº›åŠŸèƒ½å¯èƒ½ä¼šå¤±æ•ˆã€‚è¯·è€ƒè™‘æ›´æ–°ã€‚';

  @override
  String get pluginManagerStatusActive => 'å·²å¯ç”¨';

  @override
  String get pluginManagerStatusInactive => 'æœªå¯ç”¨';

  @override
  String get pluginRepositoryAddTitle => 'æ·»åŠ ä»“åº“';

  @override
  String get pluginRepositoryAddSubtitle => 'è¾“å…¥æœ‰æ•ˆçš„æ’ä»¶ä»“åº“ JSON æ–‡ä»¶ URLã€‚';

  @override
  String get pluginRepositoryAddAction => 'æ·»åŠ ä»“åº“';

  @override
  String get pluginRepositoryTitle => 'æ’ä»¶ä»“åº“';

  @override
  String get pluginRepositorySubtitle => 'æ·»åŠ  JSON æºä»¥æµè§ˆè¿œç¨‹æ’ä»¶ã€‚';

  @override
  String get pluginRepositoryEmpty => 'å°šæœªæ·»åŠ ä»»ä½•ä»“åº“ã€‚';

  @override
  String get pluginRepositoryUnknownUpdate => 'æœªçŸ¥æ›´æ–°';

  @override
  String get pluginRepositoryNoDescription => 'æœªæä¾›æè¿°ã€‚';

  @override
  String get pluginRepositoryUrlCopied => 'ä»“åº“ URL å·²å¤åˆ¶åˆ°å‰ªè´´æ¿';

  @override
  String pluginRepositoryPluginsCount(int count) {
    return '$count ä¸ªæ’ä»¶';
  }

  @override
  String pluginRepositoryUpdatedOn(String date) {
    return 'æ›´æ–°äºŽ $date';
  }

  @override
  String pluginRepositoryAvailableCount(int count) {
    return '$count ä¸ªå¯ç”¨æ’ä»¶';
  }

  @override
  String get pluginRepositoryOutdatedManifest => 'æ¸…å•ç‰ˆæœ¬è¿‡æ—§ã€‚åŠŸèƒ½å¯èƒ½å¤±æ•ˆã€‚';

  @override
  String get pluginRepositoryUnknownPublisher => 'æœªçŸ¥å‘å¸ƒè€…';

  @override
  String get pluginRepositoryActionRetry => 'é‡è¯•';

  @override
  String get pluginRepositoryActionOutdated => 'æ—§ç‰ˆæœ¬';

  @override
  String get pluginRepositoryActionInstalled => 'å·²å®‰è£…';

  @override
  String get pluginRepositoryActionInstall => 'å®‰è£…';

  @override
  String get pluginRepositoryActionUnavailable => 'ä¸å¯ç”¨';

  @override
  String get pluginRepositoryInstallFailed => 'å®‰è£…å¤±è´¥ã€‚';

  @override
  String pluginRepositoryDownloadFailed(String name) {
    return 'ä¸‹è½½ $name å¤±è´¥ã€‚';
  }

  @override
  String get pluginRepositoryErrorLoad => 'åŠ è½½ä»“åº“å¤±è´¥ã€‚';

  @override
  String get pluginRepositoryErrorInvalid => 'æ— æ•ˆçš„ä»“åº“ URL æˆ–ä»“åº“æ–‡ä»¶ã€‚';

  @override
  String get pluginRepositoryErrorRemove => 'ç§»é™¤ä»“åº“å¤±è´¥ã€‚';

  @override
  String smartReplaceAppliedPlaylistsSummary(int count, String queue) {
    return 'å·²åœ¨ $count ä¸ªæ­Œå•ä¸­æ›¿æ¢$queueã€‚';
  }

  @override
  String get lyricsSearchFieldLabel => 'æœç´¢æ­Œè¯...';

  @override
  String get lyricsSearchEmptyPrompt => 'è¾“å…¥æ­Œæ›²æˆ–è‰ºäººåä»¥æŸ¥æ‰¾æ­Œè¯ã€‚';

  @override
  String lyricsSearchNoResults(String query) {
    return 'æœªæ‰¾åˆ° \"$query\" çš„æ­Œè¯';
  }

  @override
  String get lyricsSearchApplied => 'æ­Œè¯åº”ç”¨æˆåŠŸ';

  @override
  String get lyricsSearchFetchFailed => 'èŽ·å–æ­Œè¯å¤±è´¥';

  @override
  String get lyricsSearchPreview => 'é¢„è§ˆ';

  @override
  String get lyricsSearchPreviewTooltip => 'é¢„è§ˆæ­Œè¯';

  @override
  String get lyricsSearchSynced => 'åŒæ­¥';

  @override
  String get lyricsSearchPreviewLoadFailed => 'åŠ è½½æ­Œè¯å¤±è´¥ã€‚';

  @override
  String get lyricsSearchApplyAction => 'åº”ç”¨æ­Œè¯';

  @override
  String get lyricsSettingsSearchTitle => 'æœç´¢è‡ªå®šä¹‰æ­Œè¯';

  @override
  String get lyricsSettingsSearchSubtitle => 'åœ¨çº¿æŸ¥æ‰¾å…¶ä»–ç‰ˆæœ¬';

  @override
  String get lyricsSettingsSyncTitle => 'è°ƒæ•´åŒæ­¥ (å»¶è¿Ÿ/åç§»)';

  @override
  String get lyricsSettingsSyncSubtitle => 'ä¿®å¤è¿‡å¿«æˆ–è¿‡æ…¢çš„æ­Œè¯';

  @override
  String get lyricsSettingsSaveTitle => 'ç¦»çº¿ä¿å­˜';

  @override
  String get lyricsSettingsSaveSubtitle => 'å°†æ­Œè¯å­˜å‚¨åœ¨æ‚¨çš„è®¾å¤‡ä¸Š';

  @override
  String get lyricsSettingsDeleteTitle => 'åˆ é™¤å·²ä¿å­˜æ­Œè¯';

  @override
  String get lyricsSettingsDeleteSubtitle => 'ç§»é™¤ç¦»çº¿æ­Œè¯æ•°æ®';

  @override
  String get lyricsSyncTapToReset => 'ç‚¹å‡»ä»¥é‡ç½®';

  @override
  String get upNextTitle => 'æŽ¥ä¸‹æ¥æ’­æ”¾';

  @override
  String upNextItemsInQueue(int count) {
    return 'é˜Ÿåˆ—ä¸­æœ‰ $count ä¸ªé¡¹ç›®';
  }

  @override
  String get tooltipCopyToClipboard => 'å¤åˆ¶åˆ°å‰ªè´´æ¿';

  @override
  String get snackbarCopiedToClipboard => 'å·²å¤åˆ¶åˆ°å‰ªè´´æ¿';

  @override
  String get tooltipSongInfo => 'æ­Œæ›²ä¿¡æ¯';

  @override
  String get snackbarCannotDeletePlayingSong => 'æ— æ³•åˆ é™¤å½“å‰æ’­æ”¾çš„æ­Œæ›²';

  @override
  String get playerLoopOff => 'å…³é—­å¾ªçŽ¯';

  @override
  String get playerLoopOne => 'å•æ›²å¾ªçŽ¯';

  @override
  String get playerLoopAll => 'å…¨éƒ¨å¾ªçŽ¯';

  @override
  String get snackbarOpeningAlbumPage => 'æ­£åœ¨æ‰“å¼€åŽŸå§‹ä¸“è¾‘é¡µé¢ã€‚';

  @override
  String updateAvailableBody(String ver, String build) {
    return 'ViberrrðŸŒ¸ æ–°ç‰ˆæœ¬çŽ°å·²å¯ç”¨ï¼\n\nç‰ˆæœ¬ï¼š$ver+$build';
  }

  @override
  String pluginSnackbarInstalled(String id) {
    return 'æ’ä»¶ \"$id\" å®‰è£…æˆåŠŸ';
  }

  @override
  String pluginSnackbarDeleted(String id) {
    return 'æ’ä»¶ \"$id\" å·²åˆ é™¤';
  }

  @override
  String get pluginBootstrapTitle => 'æ­£åœ¨è®¾ç½® Viberrr';

  @override
  String pluginBootstrapProgress(int percent) {
    return 'æ­£åœ¨è®¾ç½®æ–°æ’ä»¶å¼•æ“Ž... $percent%';
  }

  @override
  String get pluginBootstrapHint => 'æ­¤æ“ä½œä»…æ‰§è¡Œä¸€æ¬¡ã€‚';

  @override
  String get backupSave => 'å°†å¤‡ä»½ä¿å­˜ä¸º JSON';

  @override
  String get backupShare => 'åˆ†äº« JSON å¤‡ä»½';

  @override
  String get backupPortableDetails =>
      'åŒ…å«æ’­æ”¾åˆ—è¡¨ã€æ”¶è—çš„æ­Œæ›²ã€å·²ä¿å­˜çš„åˆé›†ã€åŽ†å²è®°å½•å’Œå¯è¿ç§»çš„åå¥½è®¾ç½®ã€‚ä¸åŒ…å«éŸ³é¢‘æ–‡ä»¶ã€è´¦å·å’Œè®¾å¤‡æ–‡ä»¶å¤¹ã€‚';

  @override
  String get backupHistories => 'æ’­æ”¾å’Œæœç´¢åŽ†å²è®°å½•';

  @override
  String get backupPreferences => 'å¯è¿ç§»çš„åå¥½è®¾ç½®';

  @override
  String get backupNewCopy => 'å¯¼å…¥ä¸ºæ–°æ’­æ”¾åˆ—è¡¨';

  @override
  String get backupMerge => 'ä¸ŽçŽ°æœ‰æ•°æ®åˆå¹¶';

  @override
  String get backupReplace => 'æ›¿æ¢æ‰€é€‰éƒ¨åˆ†';

  @override
  String get backupMergeDetails =>
      'ä¿ç•™çŽ°æœ‰æ­Œæ›²ã€å…ƒæ•°æ®å’Œåå¥½è®¾ç½®ã€‚ç¼ºå°‘çš„æ­Œæ›²å°†æŒ‰æ–‡ä»¶ä¸­çš„é¡ºåºè¿½åŠ åˆ°æœ«å°¾ï¼Œæ”¶è—çš„æ­Œæ›²å°†åˆå¹¶ã€‚';

  @override
  String get backupReplaceWarning =>
      'è¿™å°†æ›¿æ¢æ‰€é€‰éƒ¨åˆ†ã€‚é€‰ä¸­éŸ³ä¹åº“æ—¶ï¼Œä¹Ÿä¼šæ›¿æ¢çŽ°æœ‰æ’­æ”¾åˆ—è¡¨å’Œæ”¶è—çš„æ­Œæ›²ã€‚æœªé€‰ä¸­çš„éƒ¨åˆ†åŠè®¾å¤‡æ–‡ä»¶ä¼šä¿ç•™ã€‚æ“ä½œå‰ä¼šåˆ›å»ºä¸€ä»½ç§æœ‰æ¢å¤å‰¯æœ¬ã€‚';

  @override
  String get backupAutoDetails =>
      'ä¿ç•™ä¸ƒä»½ç§æœ‰æ¢å¤å‰¯æœ¬ã€‚æ‰“å¼€åº”ç”¨æ—¶æ£€æŸ¥ï¼Œæ¯ 24 å°æ—¶æœ€å¤šåˆ›å»ºä¸€æ¬¡ã€‚å¸è½½åº”ç”¨æ—¶ä¼šåˆ é™¤è¿™äº›å‰¯æœ¬ã€‚';

  @override
  String get backupLocationDetails => 'é€šè¿‡â€œä¿å­˜å¤‡ä»½â€é€‰æ‹©ä¿å­˜ä½ç½®ã€‚ç§æœ‰æ¢å¤å‰¯æœ¬ä¿å­˜åœ¨åº”ç”¨å†…éƒ¨ã€‚';

  @override
  String get backupResetDetails =>
      'ä¸‹æ¬¡å¯åŠ¨åº”ç”¨æ—¶é‡ç½®æ•°æ®åº“ä¸­çš„æ‰€æœ‰æ•°æ®ã€‚å·²ä¸‹è½½çš„éŸ³é¢‘æ–‡ä»¶å’Œå·²å®‰è£…çš„æ’ä»¶æ–‡ä»¶ä»ä¼šä¿ç•™åœ¨è®¾å¤‡ä¸Šã€‚æ“ä½œå‰ä¼šåˆ›å»ºä¸€ä»½ç§æœ‰æ¢å¤å‰¯æœ¬ã€‚';

  @override
  String get backupResetPending => 'å·²å®‰æŽ’é‡ç½®ã€‚è¯·å…³é—­å¹¶é‡æ–°æ‰“å¼€ Viberrr ä»¥å®Œæˆé‡ç½®ã€‚';

  @override
  String backupPreviewCounts(int playlists, int tracks) {
    return 'æ’­æ”¾åˆ—è¡¨ï¼š$playlists ä¸ª Â· æ­Œæ›²ï¼š$tracks é¦–';
  }

  @override
  String backupImportResult(
      int playlists, int tracks, int history, int settings) {
    return 'å¯¼å…¥å®Œæˆã€‚å·²åˆ›å»º $playlists ä¸ªæ’­æ”¾åˆ—è¡¨ï¼Œæ·»åŠ  $tracks æ¡æ­Œæ›²è®°å½•å’Œ $history æ¡åŽ†å²è®°å½•ï¼Œå¹¶åº”ç”¨ $settings é¡¹åå¥½è®¾ç½®ã€‚';
  }

  @override
  String get backupRefreshFailed => 'æ•°æ®å·²å¯¼å…¥ã€‚è¯·å…³é—­å¹¶é‡æ–°æ‰“å¼€ Viberrr ä»¥åˆ·æ–°æ‰€æœ‰åå¥½è®¾ç½®ã€‚';

  @override
  String get backupRecoveryCopies => 'æ¢å¤å‰¯æœ¬';

  @override
  String get backupNoRecoveryCopies => 'æš‚æ— æ¢å¤å‰¯æœ¬ã€‚';

  @override
  String get backupRecoveryAutomatic => 'è‡ªåŠ¨å¤‡ä»½';

  @override
  String get backupRecoveryBeforeImport => 'å¯¼å…¥å‰';

  @override
  String get backupRecoveryBeforeReset => 'é‡ç½®å‰';

  @override
  String get backupCancelReset => 'å–æ¶ˆé‡ç½®';

  @override
  String get libraryRecoveryTitle => 'æ¢å¤ä¸¢å¤±çš„éŸ³ä¹åº“';

  @override
  String get libraryRecoverySubtitle => 'æŸ¥æ‰¾ä»Žæ—§ç‰ˆæœ¬ä¿ç•™ä¸‹æ¥çš„æ’­æ”¾åˆ—è¡¨å’Œä¸‹è½½è®°å½•ã€‚';

  @override
  String get libraryRecoveryChooseSource => 'é€‰æ‹©è¦æ‰«æçš„ä¿ç•™æ•°æ®åº“ã€‚å½“å‰éŸ³ä¹åº“å’ŒåŽŸå§‹æ–‡ä»¶ä¼šä¿ç•™ã€‚';

  @override
  String get libraryRecoveryNoSources => 'æœªæ‰¾åˆ°ä¿ç•™çš„æ•°æ®åº“ã€‚ä»…å‡­éŸ³é¢‘æ–‡ä»¶æ— æ³•æ¢å¤æ­Œæ›²åŽŸå…ˆæ‰€å±žçš„æ’­æ”¾åˆ—è¡¨ã€‚';

  @override
  String libraryRecoverySummary(
      int tracks, int playlists, int downloads, int unavailable) {
    return 'æ‰¾åˆ° $tracks é¦–æ­Œæ›²ã€$playlists ä¸ªæ’­æ”¾åˆ—è¡¨å’Œ $downloads æ¡ä¸‹è½½è®°å½•ã€‚ç›®å‰æœ‰ $unavailable ä¸ªæ–‡ä»¶ä¸å¯ç”¨ï¼Œå…¶è®°å½•ä¼šä¿ç•™ã€‚';
  }

  @override
  String libraryRecoveryWarnings(int broken) {
    return 'æ­¤å‰¯æœ¬ä¸­æœ‰ $broken æ¡æŸåçš„æ’­æ”¾åˆ—è¡¨å¼•ç”¨æ— æ³•é‡å»ºã€‚';
  }

  @override
  String get libraryRecoveryMergeDetails =>
      'æ¢å¤æ“ä½œä¼šæ·»åŠ ç¼ºå°‘çš„æ­Œæ›²ã€æ’­æ”¾åˆ—è¡¨æ¡ç›®å’Œä¸‹è½½è®°å½•ã€‚çŽ°æœ‰æ’­æ”¾åˆ—è¡¨ã€æ–‡ä»¶å…³è”å’Œè®¾ç½®ä¼šä¿ç•™ã€‚æ“ä½œå‰ä¼šåˆ›å»ºä¸€ä»½æ¢å¤å‰¯æœ¬ã€‚å¦‚æžœå…¶ä»–ä¿ç•™å‰¯æœ¬ä¸­åŒ…å«æ›´å¤šéŸ³ä¹åº“æ•°æ®ï¼Œå¯å†æ¬¡ä½¿ç”¨è¯¥å‰¯æœ¬æ‰§è¡Œæ¢å¤ã€‚';

  @override
  String get libraryRecoveryMerge => 'åˆå¹¶æ¢å¤çš„éŸ³ä¹åº“';

  @override
  String libraryRecoveryComplete(int entries, int downloads) {
    return 'æ¢å¤å®Œæˆã€‚å·²æ·»åŠ  $entries ä¸ªæ’­æ”¾åˆ—è¡¨æ¡ç›®å’Œ $downloads æ¡ä¸‹è½½è®°å½•ã€‚';
  }

  @override
  String get backupStartupFailed => 'Viberrr æ— æ³•å¯åŠ¨';

  @override
  String get backupStartupFailedDetails =>
      'å¯åŠ¨å·²åœæ­¢ï¼Œæœªè‡ªåŠ¨ä¿®å¤æˆ–æ›¿æ¢æ•°æ®åº“ã€‚è¯·å…³é—­åº”ç”¨åŽé‡è¯•ã€‚æŠ¥å‘Šæ­¤é”™è¯¯æ—¶ï¼Œè¯·ä¿ç•™åº”ç”¨æ•°æ®ã€‚';

  @override
  String get lyricsTitle => 'æ­Œè¯';

  @override
  String get lyricsEnterFullscreen => 'å…¨å±æ­Œè¯';

  @override
  String get lyricsExitFullscreen => 'é€€å‡ºå…¨å±';

  @override
  String get lyricsFollowPlayback => 'è·Ÿéšæ’­æ”¾æ»šåŠ¨';

  @override
  String get lyricsTimingEarlier => 'æå‰æ˜¾ç¤º';

  @override
  String get lyricsTimingLater => 'å»¶åŽæ˜¾ç¤º';

  @override
  String get lyricsTimingSave => 'ä¿å­˜æ—¶é—´è°ƒæ•´';

  @override
  String get lyricsSaved => 'æ­Œè¯å·²ä¿å­˜ã€‚';

  @override
  String get lyricsSaveFailed => 'æ— æ³•ä¿å­˜æ­Œè¯ï¼Œè¯·é‡è¯•ã€‚';

  @override
  String get lyricsDeleteFailed => 'æ— æ³•åˆ é™¤å·²ä¿å­˜çš„æ­Œè¯ï¼Œè¯·é‡è¯•ã€‚';

  @override
  String get artistTopSongs => 'çƒ­é—¨æ­Œæ›²';

  @override
  String get artistLoadFailed => 'æ— æ³•åŠ è½½è‰ºäºº';

  @override
  String get artistNoTopSongs => 'æš‚æ— çƒ­é—¨æ­Œæ›²';

  @override
  String get artistNoAlbums => 'æš‚æ— ä¸“è¾‘';

  @override
  String get snackbarOpeningArtistPage => 'æ­£åœ¨æ‰“å¼€è‰ºäººåŽŸå§‹é¡µé¢ã€‚';

  @override
  String get snackbarOpeningPlaylistPage => 'æ­£åœ¨æ‰“å¼€æ’­æ”¾åˆ—è¡¨åŽŸå§‹é¡µé¢ã€‚';

  @override
  String get playlistSaveOrderFailed => 'æ— æ³•ä¿å­˜æ’­æ”¾åˆ—è¡¨é¡ºåºï¼Œè¯·é‡è¯•ã€‚';

  @override
  String get playlistReorderTracksHint => 'é•¿æŒ‰æ‹–åŠ¨æ‰‹æŸ„ä»¥è°ƒæ•´æ­Œæ›²é¡ºåº';

  @override
  String get playlistTrackCountLabel => 'æ­Œæ›²æ•°é‡';

  @override
  String get playlistDescription => 'æè¿°';

  @override
  String get playlistOriginalUrl => 'åŽŸå§‹é“¾æŽ¥';

  @override
  String get searchSearching => 'æ­£åœ¨æœç´¢â€¦';

  @override
  String get searchSuggestions => 'æœç´¢å»ºè®®';

  @override
  String get searchTopResults => 'æœ€ä½³ç»“æžœ';

  @override
  String get changelogEmpty => 'æš‚æ— æ›´æ–°æ—¥å¿—ã€‚';

  @override
  String get changelogTitle => 'æ›´æ–°å†…å®¹';

  @override
  String get changelogLatest => 'æœ€æ–°';

  @override
  String get changelogNext => 'ä¸‹ä¸€ç‰ˆæœ¬';

  @override
  String changelogVersion(String version) {
    return 'ç‰ˆæœ¬ $version';
  }

  @override
  String get pluginBootstrapIncomplete => 'è®¾ç½®æœªå®Œæˆ';

  @override
  String get pluginBootstrapRetryBody => 'éƒ¨åˆ†æ’ä»¶æš‚æ—¶æ— æ³•å®‰è£…ï¼Œè¯·é‡è¯•ä»¥å®Œæˆè®¾ç½®ã€‚';

  @override
  String get pluginBootstrapInternetTitle => 'éœ€è¦ç½‘ç»œè¿žæŽ¥';

  @override
  String get pluginBootstrapInternetBody =>
      'Viberrr é¦–æ¬¡è®¾ç½®æ—¶éœ€è¦è”ç½‘ä»¥æ£€æµ‹æ‰€åœ¨å›½å®¶æˆ–åœ°åŒºå¹¶é…ç½®æ’ä»¶å¼•æ“Žã€‚';

  @override
  String get buttonExit => 'é€€å‡º';

  @override
  String get eqSource => 'å‡è¡¡å™¨æ¥æº';

  @override
  String get eqBuiltin => 'åº”ç”¨å†…å‡è¡¡å™¨';

  @override
  String get eqBuiltinSubtitle => '10 æ®µå‡è¡¡å™¨';

  @override
  String get eqDevice => 'è®¾å¤‡å‡è¡¡å™¨';

  @override
  String get eqDeviceSubtitle => 'ç³»ç»Ÿ / Dolby Atmos';

  @override
  String get eqDeviceHint => 'åº”ç”¨å†…å‡è¡¡å™¨å·²åœç”¨ï¼Œè¯·åœ¨è®¾å¤‡çš„å£°éŸ³è®¾ç½®ä¸­é…ç½®è®¾å¤‡å‡è¡¡å™¨ã€‚';

  @override
  String get eqPresets => 'é¢„è®¾';

  @override
  String get eqCustomCurve => 'è‡ªå®šä¹‰æ›²çº¿';

  @override
  String get shortcutMuted => 'å·²é™éŸ³';

  @override
  String get shortcutUnmuted => 'å·²å–æ¶ˆé™éŸ³';

  @override
  String get shortcutShuffleOn => 'éšæœºæ’­æ”¾å·²å¼€å¯';

  @override
  String get shortcutShuffleOff => 'éšæœºæ’­æ”¾å·²å…³é—­';

  @override
  String get shortcutRepeatOff => 'å¾ªçŽ¯æ’­æ”¾å·²å…³é—­';

  @override
  String get shortcutLiked => 'å·²æ·»åŠ åˆ°æ”¶è—';

  @override
  String get shortcutUnliked => 'å·²ä»Žæ”¶è—ç§»é™¤';

  @override
  String downloadFolderSelectFailed(String error) {
    return 'æ— æ³•é€‰æ‹©ä¸‹è½½æ–‡ä»¶å¤¹ï¼š$error';
  }

  @override
  String get aboutVersionUnavailable => 'æ— æ³•èŽ·å–ç‰ˆæœ¬ä¿¡æ¯';

  @override
  String get backupNewCopyDetails =>
      'åˆ›å»ºç‹¬ç«‹çš„æ’­æ”¾åˆ—è¡¨å¹¶åˆå¹¶æ”¶è—çš„æ­Œæ›²ã€‚çŽ°æœ‰æ’­æ”¾åˆ—è¡¨ä¼šä¿ç•™ã€‚æ‰€é€‰åŽ†å²è®°å½•å’Œåå¥½è®¾ç½®ä¹Ÿä¼šå¯¼å…¥ã€‚';

  @override
  String get changelogCurrent => 'å½“å‰';

  @override
  String get backupLibrary => 'éŸ³ä¹åº“ï¼ˆæ’­æ”¾åˆ—è¡¨ã€æ”¶è—çš„æ­Œæ›²å’Œå·²ä¿å­˜çš„åˆé›†ï¼‰';

  @override
  String get eqPresetFlat => 'å¹³ç›´';

  @override
  String get eqPresetAcoustic => 'åŽŸå£°';

  @override
  String get eqPresetBassBoost => 'å¢žå¼ºä½ŽéŸ³';

  @override
  String get eqPresetBassReducer => 'é™ä½Žä½ŽéŸ³';

  @override
  String get eqPresetClassical => 'å¤å…¸';

  @override
  String get eqPresetDance => 'èˆžæ›²';

  @override
  String get eqPresetDeep => 'æ·±æ²‰';

  @override
  String get eqPresetEDM => 'ç”µå­èˆžæ›²';

  @override
  String get eqPresetElectronic => 'ç”µå­';

  @override
  String get eqPresetHipHop => 'å˜»å“ˆ';

  @override
  String get eqPresetJazz => 'çˆµå£«';

  @override
  String get eqPresetLatin => 'æ‹‰ä¸';

  @override
  String get eqPresetLive => 'çŽ°åœº';

  @override
  String get eqPresetLounge => 'æ²™å‘éŸ³ä¹';

  @override
  String get eqPresetMetal => 'é‡‘å±ž';

  @override
  String get eqPresetPiano => 'é’¢ç´';

  @override
  String get eqPresetPop => 'æµè¡Œ';

  @override
  String get eqPresetRB => 'èŠ‚å¥å¸ƒé²æ–¯';

  @override
  String get eqPresetRock => 'æ‘‡æ»š';

  @override
  String get eqPresetSmallSpeakers => 'å°åž‹æ‰¬å£°å™¨';

  @override
  String get eqPresetSpokenWord => 'äººå£°æœ—è¯»';

  @override
  String get eqPresetTrebleBoost => 'å¢žå¼ºé«˜éŸ³';

  @override
  String get eqPresetTrebleReducer => 'é™ä½Žé«˜éŸ³';

  @override
  String get eqPresetVocalBooster => 'å¢žå¼ºäººå£°';

  @override
  String get eqPresetCustom => 'è‡ªå®šä¹‰';

  @override
  String get lastfmStatusSection => 'Scrobble çŠ¶æ€';

  @override
  String get lastfmStatusSynced => 'å·²å…¨éƒ¨åŒæ­¥';

  @override
  String get lastfmStatusSending => 'æ­£åœ¨å‘é€â€¦';

  @override
  String lastfmStatusQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count æ¡ Scrobble ç­‰å¾…å‘é€',
    );
    return '$_temp0';
  }

  @override
  String get lastfmStatusRetrying => 'ç¦»çº¿ Â· ç¨åŽé‡è¯•';

  @override
  String get lastfmStatusAuthPaused => 'å·²æš‚åœ Â· è¯·é‡æ–°ç™»å½•';

  @override
  String get lastfmStatusOff => 'Scrobble å·²å…³é—­';

  @override
  String get lastfmStatQueued => 'æŽ’é˜Ÿä¸­';

  @override
  String get lastfmStatLastSent => 'ä¸Šæ¬¡å‘é€';

  @override
  String get lastfmNever => 'ä»Žæœª';

  @override
  String get lastfmJustNow => 'åˆšåˆš';

  @override
  String lastfmMinutesAgo(int n) {
    return '$n åˆ†é’Ÿå‰';
  }

  @override
  String lastfmHoursAgo(int n) {
    return '$n å°æ—¶å‰';
  }

  @override
  String lastfmDaysAgo(int n) {
    return '$n å¤©å‰';
  }

  @override
  String get lastfmLastTrack => 'æœ€è¿‘ä¸€æ¬¡ Scrobble';

  @override
  String get lastfmErrorNetwork => 'æ— æ³•è¿žæŽ¥åˆ° Last.fmã€‚ä½ çš„ Scrobble å·²å®‰å…¨ä¿å­˜ï¼Œå°†è‡ªåŠ¨å‘é€ã€‚';

  @override
  String get lastfmErrorAuth => 'ä½ çš„ Last.fm ä¼šè¯å·²å¤±æ•ˆã€‚è¯·ç§»é™¤å¯†é’¥å¹¶é‡æ–°è®¤è¯ã€‚';

  @override
  String lastfmErrorRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last.fm æ‹’ç»äº† $count æ¡ Scrobbleï¼Œå·²è¢«ä¸¢å¼ƒã€‚',
    );
    return '$_temp0';
  }

  @override
  String get lastfmSyncNow => 'ç«‹å³åŒæ­¥';

  @override
  String get lastfmClearQueue => 'æ¸…ç©ºé˜Ÿåˆ—';

  @override
  String get lastfmQueueCleared => 'å·²æ¸…ç©º Scrobble é˜Ÿåˆ—';

  @override
  String get settingsDiscord => 'Discord';

  @override
  String get settingsDiscordSubtitle => 'Rich Presenceï¼šæ˜¾ç¤ºä½ æ­£åœ¨å¬çš„éŸ³ä¹ã€‚';

  @override
  String get discordTitle => 'Discord';

  @override
  String get discordEnable => 'åœ¨ Discord ä¸Šæ˜¾ç¤º';

  @override
  String get discordEnableSubtitle => 'åœ¨ä½ çš„ Discord ä¸ªäººèµ„æ–™ä¸­åˆ†äº«æ­£åœ¨æ’­æ”¾çš„æ­Œæ›²ã€‚';

  @override
  String get discordStatusIdle => 'éšæ—¶å¯åˆ†äº«';

  @override
  String get discordStatusConnecting => 'æ­£åœ¨è¿žæŽ¥ Discordâ€¦';

  @override
  String discordStatusConnected(String name) {
    return 'å·²è¿žæŽ¥ï¼š$name';
  }

  @override
  String get discordStatusConnectedNoUser => 'å·²è¿žæŽ¥åˆ° Discord';

  @override
  String get discordStatusNotFound => 'Discord æœªè¿è¡Œ';

  @override
  String get discordStatusError => 'Discord æ‹’ç»äº†è¿žæŽ¥';

  @override
  String get discordReconnect => 'é‡æ–°è¿žæŽ¥';

  @override
  String get discordSectionPreview => 'é¢„è§ˆ';

  @override
  String get discordSectionCard => 'å¤–è§‚';

  @override
  String get discordSectionPrivacy => 'éšç§';

  @override
  String get discordPreviewEmpty => 'æ’­æ”¾ä¸€é¦–æ­Œå³å¯é¢„è§ˆä½ çš„å¡ç‰‡ã€‚';

  @override
  String get discordKindListening => 'æ­£åœ¨æ”¶å¬ Viberrr';

  @override
  String get discordWhenPaused => 'æš‚åœæ—¶';

  @override
  String get discordPausedKeep => 'ç»§ç»­æ˜¾ç¤º';

  @override
  String get discordPausedHideLater => '5 åˆ†é’ŸåŽéšè—';

  @override
  String get discordPausedHide => 'ç«‹å³éšè—';

  @override
  String get discordShowArtwork => 'ä¸“è¾‘å°é¢';

  @override
  String get discordShowArtworkSubtitle => 'å¸¦æ’­æ”¾æˆ–æš‚åœæ ‡è®°çš„å°é¢ã€‚';

  @override
  String get discordShowProgress => 'æ—¶é—´æ¡';

  @override
  String get discordShowProgressSubtitle => 'è·Ÿéšæ‹–åŠ¨è¿›åº¦çš„å®žæ—¶è¿›åº¦æ¡ã€‚';

  @override
  String get discordShowLinks => 'å¯ç‚¹å‡»é“¾æŽ¥';

  @override
  String get discordShowLinksSubtitle => 'æ­Œæ›²ã€è‰ºäººå’Œä¸“è¾‘å¯æ‰“å¼€å¯¹åº”é¡µé¢ã€‚';

  @override
  String get discordShareLocal => 'åˆ†äº«æœ¬åœ°æ–‡ä»¶';

  @override
  String get discordShareLocalSubtitle => 'åŒæ—¶æ˜¾ç¤ºæœ¬åœ°æ›²åº“ä¸­çš„æ­Œæ›²ã€‚';

  @override
  String get discordFooter =>
      'éœ€è¦åœ¨è¿™å°ç”µè„‘ä¸Šè¿è¡Œ Discord æ¡Œé¢ç‰ˆã€‚æ›´æ”¹ç«‹å³ç”Ÿæ•ˆï¼›Discord å¤§çº¦æ¯ 4 ç§’æŽ¥å—ä¸€æ¬¡æ›´æ–°ã€‚';

  @override
  String discordStatusRetry(int seconds) {
    return '$seconds ç§’åŽé‡è¯•';
  }

  @override
  String get discordStatusIdleDetail => 'æ’­æ”¾éŸ³ä¹æ—¶è‡ªåŠ¨è¿žæŽ¥ã€‚';

  @override
  String get discordPausedKeepSubtitle => 'æ˜¾ç¤ºæš‚åœæ ‡è®°ï¼Œä¸æ˜¾ç¤ºæ—¶é—´æ¡ã€‚';

  @override
  String get discordPausedHideLaterSubtitle => 'çŸ­æš‚æš‚åœä¿ç•™å¡ç‰‡ï¼Œé•¿æ—¶é—´æš‚åœåˆ™æ¸…é™¤ã€‚';

  @override
  String get discordPausedHideSubtitle => 'ä¸€æš‚åœå°±æ¸…é™¤ã€‚';

  @override
  String get discordPreviewCaption => 'å¥½å‹åœ¨ Discord ä¸Šçœ‹åˆ°çš„æ ·å­ã€‚';

  @override
  String get discordStatusText => 'çŠ¶æ€æ–‡å­—';

  @override
  String get discordStatusTextSubtitle => 'å¥½å‹åœ¨ä½ åå­—æ—çœ‹åˆ°çš„å†…å®¹ã€‚';

  @override
  String get discordStatusTextApp => 'åº”ç”¨åç§°';

  @override
  String get discordStatusTextArtist => 'è‰ºäºº';

  @override
  String get discordStatusTextSong => 'æ­Œæ›²å';

  @override
  String get libraryReorderHint => 'æ‹–åŠ¨ä»¥é‡æ–°æŽ’åº';

  @override
  String get libraryReorderHintPinned => 'æ‹–åŠ¨ä»¥é‡æ–°æŽ’åºã€‚å·²ç½®é¡¶çš„é¡¹ç›®ä¿æŒåœ¨æœ€ä¸Šæ–¹ã€‚';

  @override
  String get tooltipRemoveFromQueue => 'ä»Žé˜Ÿåˆ—ä¸­ç§»é™¤';

  @override
  String get windowMinimize => 'æœ€å°åŒ–';

  @override
  String get windowMaximize => 'æœ€å¤§åŒ–';

  @override
  String get windowRestore => 'å‘ä¸‹è¿˜åŽŸ';

  @override
  String get windowClose => 'å…³é—­';

  @override
  String get settingsWindow => 'çª—å£ä¸Žæ‰˜ç›˜';

  @override
  String get settingsWindowSubtitle => 'å…³é—­æŒ‰é’®ã€æ‰˜ç›˜å›¾æ ‡å’ŒåŽå°æ’­æ”¾';

  @override
  String get windowCloseSection => 'å…³é—­çª—å£æ—¶';

  @override
  String get windowCloseTray => 'åœ¨ç³»ç»Ÿæ‰˜ç›˜ä¸­ç»§ç»­æ’­æ”¾';

  @override
  String get windowCloseTrayMac => 'åœ¨èœå•æ ä¸­ç»§ç»­æ’­æ”¾';

  @override
  String get windowCloseTraySubtitle => 'éšè—çª—å£ï¼ŒéŸ³ä¹ç»§ç»­æ’­æ”¾ã€‚å ç”¨èµ„æºæœ€å°‘ã€‚';

  @override
  String get windowCloseMinimize => 'æœ€å°åŒ–çª—å£';

  @override
  String get windowCloseMinimizeSubtitle => 'çª—å£æœ€å°åŒ–åˆ°ä»»åŠ¡æ ï¼Œç»§ç»­æ’­æ”¾ã€‚';

  @override
  String get windowCloseMinimizeSubtitleMac => 'çª—å£æœ€å°åŒ–åˆ°ç¨‹åºåžï¼Œç»§ç»­æ’­æ”¾ã€‚';

  @override
  String get windowCloseQuit => 'é€€å‡º Viberrr';

  @override
  String get windowCloseQuitSubtitle => 'åœæ­¢æ’­æ”¾å¹¶å®Œå…¨å…³é—­åº”ç”¨ã€‚';

  @override
  String get windowTrayUnavailable => 'æ²¡æœ‰å¯ç”¨çš„ç³»ç»Ÿæ‰˜ç›˜ï¼Œå…³é—­æ—¶å°†æ”¹ä¸ºæœ€å°åŒ–çª—å£ã€‚';

  @override
  String get windowTrayMenuSection => 'æ‰˜ç›˜èœå•';

  @override
  String get windowTrayFootnote => 'å•å‡»æ‰˜ç›˜å›¾æ ‡è¿”å›ž Viberrrï¼Œå³é”®å•å‡»å¯æŽ§åˆ¶æ’­æ”¾ã€‚';

  @override
  String get windowTrayFootnoteMac => 'å•å‡»èœå•æ å›¾æ ‡å¯æŽ§åˆ¶æ’­æ”¾æˆ–è¿”å›ž Viberrrã€‚';

  @override
  String get windowTrayFootnoteLinux =>
      'æ‰“å¼€æ‰˜ç›˜å›¾æ ‡èœå•å¯æŽ§åˆ¶æ’­æ”¾ã€‚åœ¨ GNOME ä¸­ï¼Œæ‰˜ç›˜å›¾æ ‡éœ€è¦ AppIndicator æ‰©å±•ã€‚';

  @override
  String get trayNothingPlaying => 'æœªåœ¨æ’­æ”¾';

  @override
  String get trayPlay => 'æ’­æ”¾';

  @override
  String get trayPause => 'æš‚åœ';

  @override
  String get trayNext => 'ä¸‹ä¸€é¦–';

  @override
  String get trayPrevious => 'ä¸Šä¸€é¦–';

  @override
  String get trayShowWindow => 'æ˜¾ç¤º Viberrr';

  @override
  String get trayHideWindow => 'éšè— Viberrr';

  @override
  String get trayQuit => 'é€€å‡º Viberrr';

  @override
  String get feedKindAnnouncement => 'åŠ¨æ€';

  @override
  String get feedKindApp => 'æ–°åº”ç”¨';

  @override
  String get feedKindForm => 'æŠ¥å';

  @override
  String get feedKindNotice => 'é‡è¦';

  @override
  String get feedKindUpdate => 'æ›´æ–°';

  @override
  String feedUpdateTitle(String version) {
    return 'Viberrr $version å·²å‘å¸ƒ';
  }

  @override
  String get feedUpdateBody => 'æŸ¥çœ‹æ–°åŠŸèƒ½å¹¶ä¸‹è½½ã€‚';

  @override
  String get feedUpdateAction => 'æŸ¥çœ‹æ›´æ–°';

  @override
  String get feedOpen => 'æ‰“å¼€';

  @override
  String get feedDismiss => 'å¿½ç•¥';

  @override
  String get feedNew => 'æ–°';

  @override
  String get feedDraft => 'è‰ç¨¿';

  @override
  String get feedPreview => 'é¢„è§ˆè‰ç¨¿';

  @override
  String get feedEmpty => 'å·²å…¨éƒ¨æŸ¥çœ‹';

  @override
  String get feedEmptySubtitle => 'åŠ¨æ€ã€æ–°åº”ç”¨å’Œæ›´æ–°ä¼šæ˜¾ç¤ºåœ¨è¿™é‡Œã€‚';

  @override
  String get settingsNotifications => 'æ›´æ–°ä¸ŽåŠ¨æ€';

  @override
  String get settingsNotificationsSubtitle => 'æ›´æ–°æé†’ã€åŠ¨æ€å’Œå…¬å‘Š';

  @override
  String get feedSection => 'åŠ¨æ€ä¸Žå…¬å‘Š';

  @override
  String get feedOnHome => 'åœ¨é¦–é¡µæ˜¾ç¤º';

  @override
  String get feedOnHomeSubtitle => 'ç”¨å°å¡ç‰‡æ˜¾ç¤ºåŠ¨æ€å’Œæ–°åº”ç”¨ã€‚é‡è¦é€šçŸ¥å§‹ç»ˆæ˜¾ç¤ºã€‚';
}
