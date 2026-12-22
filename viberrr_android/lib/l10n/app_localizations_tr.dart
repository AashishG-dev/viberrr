// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get onboardingTitle => 'Viberrr\'ye hoÅŸ geldiniz';

  @override
  String get onboardingSubtitle => 'Dilinizi ve bÃ¶lgenizi seÃ§in.';

  @override
  String get continueButton => 'Devam';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navLibrary => 'KitaplÄ±k';

  @override
  String get navSearch => 'Ara';

  @override
  String get navLocal => 'Cihazdaki mÃ¼zikler';

  @override
  String get navOffline => 'Ã‡evrimdÄ±ÅŸÄ±';

  @override
  String get playerEnjoyingFrom => 'Ã‡alÄ±nan kaynak';

  @override
  String get playerPlayWithMix => 'Otomatik karÄ±ÅŸÄ±mla Ã§al';

  @override
  String get playerPlayNext => 'SÄ±radaki olarak Ã§al';

  @override
  String get playerAddToQueue => 'SÄ±raya ekle';

  @override
  String get playerAddToFavorites => 'Favorilere ekle';

  @override
  String get playerNoLyricsFound => 'ÅžarkÄ± sÃ¶zÃ¼ bulunamadÄ±';

  @override
  String get playerLyricsNoPlugin =>
      'ÅžarkÄ± sÃ¶zÃ¼ saÄŸlayÄ±cÄ±sÄ± ayarlanmamÄ±ÅŸ. YÃ¼klemek iÃ§in Ayarlar â†’ Eklentiler bÃ¶lÃ¼mÃ¼ne gidin.';

  @override
  String get localMusicTitle => 'Cihazdaki mÃ¼zikler';

  @override
  String get localMusicGrantPermission => 'Ä°zin ver';

  @override
  String get localMusicStorageAccessRequired => 'Depolama eriÅŸimi gerekli';

  @override
  String get localMusicStorageAccessDesc =>
      'CihazÄ±nÄ±zdaki ses dosyalarÄ±nÄ± taramak ve Ã§almak iÃ§in eriÅŸim izni verin.';

  @override
  String get localMusicAddFolder => 'MÃ¼zik klasÃ¶rÃ¼ ekle';

  @override
  String get localMusicScanNow => 'Åžimdi tara';

  @override
  String localMusicScanFailed(String message) {
    return 'Tarama baÅŸarÄ±sÄ±z: $message';
  }

  @override
  String get localMusicScanning => 'Cihazdaki ses dosyalarÄ± taranÄ±yorâ€¦';

  @override
  String get localMusicShuffle => 'KarÄ±ÅŸtÄ±r';

  @override
  String get localMusicPlayAll => 'TÃ¼mÃ¼nÃ¼ Ã§al';

  @override
  String get localMusicSearchHint => 'Cihazdaki mÃ¼ziklerde araâ€¦';

  @override
  String get localMusicRescanDevice => 'CihazÄ± yeniden tara';

  @override
  String get buttonCancel => 'Ä°ptal';

  @override
  String get buttonDelete => 'Sil';

  @override
  String get buttonOk => 'Tamam';

  @override
  String get buttonUpdate => 'GÃ¼ncelle';

  @override
  String get buttonDownload => 'Ä°ndir';

  @override
  String get buttonLater => 'Daha sonra';

  @override
  String get buttonInfo => 'Bilgi';

  @override
  String get buttonMore => 'DiÄŸer';

  @override
  String get dialogDeleteTrack => 'ParÃ§ayÄ± sil';

  @override
  String dialogDeleteTrackMessage(String title) {
    return 'â€œ$titleâ€ cihazÄ±nÄ±zdan silinsin mi? Bu iÅŸlem geri alÄ±namaz.';
  }

  @override
  String get dialogDeleteTrackLinkedPlaylists =>
      'Bu parÃ§a ÅŸuralardan da kaldÄ±rÄ±lacak:';

  @override
  String get dialogDontAskAgain => 'Bir daha sorma';

  @override
  String get dialogUpdateAvailable => 'GÃ¼ncelleme mevcut';

  @override
  String get dialogUpdateNow => 'Åžimdi gÃ¼ncelle';

  @override
  String get dialogDownloadPlaylist => 'Ã‡alma listesini indir';

  @override
  String dialogDownloadPlaylistMessage(int count, String title) {
    return 'â€œ$titleâ€ listesindeki $count ÅŸarkÄ± indirilsin mi? ÅžarkÄ±lar indirme sÄ±rasÄ±na eklenecek.';
  }

  @override
  String get dialogDownloadAll => 'TÃ¼mÃ¼nÃ¼ indir';

  @override
  String get playlistEdit => 'Ã‡alma listesini dÃ¼zenle';

  @override
  String get playlistShareFile => 'DosyayÄ± paylaÅŸ';

  @override
  String get playlistExportFile => 'DosyayÄ± dÄ±ÅŸa aktar';

  @override
  String get playlistPlay => 'Ã‡al';

  @override
  String get playlistAddToQueue => 'Ã‡alma listesini sÄ±raya ekle';

  @override
  String get playlistShare => 'Ã‡alma listesini paylaÅŸ';

  @override
  String get playlistDelete => 'Ã‡alma listesini sil';

  @override
  String get playlistEmptyState => 'HenÃ¼z ÅŸarkÄ± yok';

  @override
  String get playlistAvailableOffline => 'Ã‡evrimdÄ±ÅŸÄ± kullanÄ±labilir';

  @override
  String get playlistShuffle => 'KarÄ±ÅŸtÄ±r';

  @override
  String get playlistNoMatchSearch => 'AramanÄ±zla eÅŸleÅŸen Ã§alma listesi yok';

  @override
  String get playlistCreateNew => 'Ã‡alma listesi oluÅŸtur';

  @override
  String get playlistCreateFirstOne =>
      'HenÃ¼z Ã§alma listesi yok. BaÅŸlamak iÃ§in bir tane oluÅŸturun.';

  @override
  String get addToPlaylistNoSongSelected => 'ÅžarkÄ± seÃ§ilmedi';

  @override
  String get createPlaylistDialogBarrierLabel =>
      'Ã‡alma listesi oluÅŸturma penceresi';

  @override
  String get createPlaylistDialogNameHint => 'Yaz ÅŸarkÄ±larÄ±';

  @override
  String get createPlaylistDialogCreate => 'OluÅŸtur';

  @override
  String playlistSongCount(int count) {
    return '$count ÅŸarkÄ±';
  }

  @override
  String playlistRemovedTrack(String title, String playlist) {
    return '$title, $playlist listesinden kaldÄ±rÄ±ldÄ±';
  }

  @override
  String get playlistFailedToLoad => 'Ã‡alma listesi yÃ¼klenemedi';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsPlugins => 'Eklentiler';

  @override
  String get settingsPluginsSubtitle =>
      'Eklentileri yÃ¼kleyin, etkinleÅŸtirin ve yÃ¶netin.';

  @override
  String get settingsDownloads => 'Ä°ndirilenler';

  @override
  String get settingsDownloadsSubtitle =>
      'Ä°ndirme klasÃ¶rÃ¼, ses kalitesi ve diÄŸer seÃ§enekler';

  @override
  String get settingsLocalTracks => 'Cihazdaki parÃ§alar';

  @override
  String get settingsLocalTracksSubtitle =>
      'MÃ¼zik taramasÄ±, klasÃ¶rler ve otomatik tarama ayarlarÄ±';

  @override
  String get settingsPlayer => 'OynatÄ±cÄ± ayarlarÄ±';

  @override
  String get settingsPlayerSubtitle =>
      'Ses kalitesi, otomatik oynatma ve diÄŸer seÃ§enekler';

  @override
  String get settingsPluginDefaults => 'VarsayÄ±lan eklentiler';

  @override
  String get settingsPluginDefaultsSubtitle =>
      'KeÅŸfet kaynaÄŸÄ± ve kaynak Ã§Ã¶zÃ¼mleyici Ã¶nceliÄŸi';

  @override
  String get settingsUIElements => 'ArayÃ¼z ve hizmetler';

  @override
  String get settingsUIElementsSubtitle =>
      'Otomatik kaydÄ±rma ve arayÃ¼z ayarlarÄ±';

  @override
  String get settingsLastFM => 'Last.fm ayarlarÄ±';

  @override
  String get settingsLastFMSubtitle =>
      'API anahtarlarÄ± ve dinleme geÃ§miÅŸi gÃ¶nderimi';

  @override
  String get settingsStorage => 'Depolama';

  @override
  String get settingsStorageSubtitle =>
      'Yedekleme, Ã¶nbellek, geÃ§miÅŸ ve geri yÃ¼kleme';

  @override
  String get settingsLanguageCountry => 'Dil ve Ã¼lke';

  @override
  String get settingsLanguageCountrySubtitle => 'Dilinizi ve Ã¼lkenizi seÃ§in.';

  @override
  String get settingsAbout => 'HakkÄ±nda';

  @override
  String get settingsAboutSubtitle =>
      'Uygulama, sÃ¼rÃ¼m ve geliÅŸtirici bilgileri';

  @override
  String get settingsScanning => 'Tarama';

  @override
  String get settingsMusicFolders => 'MÃ¼zik klasÃ¶rleri';

  @override
  String get settingsQuality => 'Kalite';

  @override
  String get settingsHistory => 'GeÃ§miÅŸ';

  @override
  String get settingsBackupRestore => 'Yedekleme ve geri yÃ¼kleme';

  @override
  String get settingsAutomatic => 'Otomatik';

  @override
  String get settingsDangerZone => 'SÄ±fÄ±rlama iÅŸlemleri';

  @override
  String get settingsScrobbling => 'Dinleme geÃ§miÅŸi gÃ¶nderimi';

  @override
  String get settingsAuthentication => 'Kimlik doÄŸrulama';

  @override
  String get settingsHomeScreen => 'Ana ekran';

  @override
  String get settingsChartVisibility => 'Liste gÃ¶rÃ¼nÃ¼rlÃ¼ÄŸÃ¼';

  @override
  String get dialogAddingToDownloadQueue => 'Ä°ndirme sÄ±rasÄ±na ekleniyor';

  @override
  String get emptyNoInternet => 'Ä°nternet baÄŸlantÄ±sÄ± yok';

  @override
  String get emptyNoContentPlugin =>
      'Etkin iÃ§erik Ã§Ã¶zÃ¼mleyici yok. Eklenti yÃ¶neticisinden birini etkinleÅŸtirin.';

  @override
  String get emptyRefreshingSource =>
      'KeÅŸfet kaynaÄŸÄ± yenileniyorâ€¦ Ã–nceki kaynak artÄ±k kullanÄ±lamÄ±yor.';

  @override
  String get emptyNoTracks => 'KullanÄ±labilir parÃ§a yok';

  @override
  String get emptyNoResults => 'EÅŸleÅŸme bulunamadÄ±';

  @override
  String snackbarDeletedTrack(String title) {
    return 'â€œ$titleâ€ silindi';
  }

  @override
  String snackbarDeleteFailed(String title) {
    return 'â€œ$titleâ€ silinemedi';
  }

  @override
  String get snackbarAddedToNextQueue => 'SÄ±radaki olarak eklendi';

  @override
  String get snackbarAddedToQueue => 'SÄ±raya eklendi';

  @override
  String snackbarAddedToLiked(String title) {
    return '$title favorilere eklendi';
  }

  @override
  String snackbarNowPlaying(String name) {
    return 'Ã‡alÄ±nÄ±yor: $name';
  }

  @override
  String snackbarPlaylistAddedToQueue(String name) {
    return '$name sÄ±raya eklendi';
  }

  @override
  String get snackbarPlaylistUpdated => 'Ã‡alma listesi gÃ¼ncellendi';

  @override
  String get snackbarLinkCopied => 'BaÄŸlantÄ± kopyalandÄ±';

  @override
  String get snackbarCouldNotOpenLink => 'BaÄŸlantÄ± aÃ§Ä±lamadÄ±';

  @override
  String snackbarSongsAddedToQueue(int count) {
    return 'Ä°ndirme sÄ±rasÄ±na $count ÅŸarkÄ± eklendi';
  }

  @override
  String get searchHintExplore => 'Ne dinlemek istersiniz?';

  @override
  String get searchHintLibrary => 'KitaplÄ±kta araâ€¦';

  @override
  String get searchHintPlaylists => 'Ã‡alma listelerinde araâ€¦';

  @override
  String get searchStartTyping => 'Aramak iÃ§in yazmaya baÅŸlayÄ±n';

  @override
  String get searchNoSuggestions => 'Ã–neri bulunamadÄ±';

  @override
  String get searchNoResults =>
      'SonuÃ§ bulunamadÄ±.\nBaÅŸka bir sÃ¶zcÃ¼k veya kaynak deneyin.';

  @override
  String get searchFailed => 'Arama baÅŸarÄ±sÄ±z';

  @override
  String get searchDiscover => 'Yeni mÃ¼zikler keÅŸfedin';

  @override
  String get searchSources => 'Kaynaklar';

  @override
  String get searchNoPlugins => 'YÃ¼klÃ¼ eklenti yok';

  @override
  String get searchTracks => 'ParÃ§alar';

  @override
  String get searchAlbums => 'AlbÃ¼mler';

  @override
  String get searchArtists => 'SanatÃ§Ä±lar';

  @override
  String get searchPlaylists => 'Ã‡alma listeleri';

  @override
  String get exploreDiscover => 'KeÅŸfet';

  @override
  String get exploreRecently => 'Son dinlenenler';

  @override
  String get exploreLastFmPicks => 'Last.fm Ã¶nerileri';

  @override
  String get exploreFailedToLoad => 'Ana sayfa bÃ¶lÃ¼mleri yÃ¼klenemedi.';

  @override
  String get libraryTitle => 'KitaplÄ±k';

  @override
  String get libraryEmptyState =>
      'KitaplÄ±ÄŸÄ±nÄ±z henÃ¼z boÅŸ. Buraya ÅŸarkÄ± ve Ã§alma listesi ekleyebilirsiniz.';

  @override
  String libraryIn(String playlistName) {
    return '$playlistName listesinde';
  }

  @override
  String get menuAddToPlaylist => 'Ã‡alma listesine ekle';

  @override
  String get menuSmartReplace => 'EÅŸleÅŸen parÃ§ayla deÄŸiÅŸtir';

  @override
  String get menuShare => 'PaylaÅŸ';

  @override
  String get menuAvailableOffline => 'Ã‡evrimdÄ±ÅŸÄ± kullanÄ±labilir';

  @override
  String get menuDownload => 'Ä°ndir';

  @override
  String get menuOpenOriginalLink => 'Orijinal baÄŸlantÄ±yÄ± aÃ§';

  @override
  String get menuDeleteTrack => 'Sil';

  @override
  String get tooltipRemoveFromLibrary => 'KitaplÄ±ktan kaldÄ±r';

  @override
  String get tooltipSaveToLibrary => 'KitaplÄ±ÄŸa kaydet';

  @override
  String get tooltipOpenOriginalLink => 'Orijinal baÄŸlantÄ±yÄ± aÃ§';

  @override
  String get tooltipAvailableOffline => 'Ã‡evrimdÄ±ÅŸÄ± kullanÄ±labilir';

  @override
  String get tooltipMoreOptions => 'DiÄŸer seÃ§enekler';

  @override
  String get appuiTitle => 'ArayÃ¼z ve hizmetler';

  @override
  String get appuiAutoSlideCharts => 'Listeleri otomatik kaydÄ±r';

  @override
  String get appuiAutoSlideChartsSubtitle =>
      'Ana ekrandaki listeleri otomatik kaydÄ±r.';

  @override
  String get appuiLastFmPicksSubtitle =>
      'Last.fm Ã¶nerilerini gÃ¶ster. Oturum aÃ§Ä±p uygulamayÄ± yeniden baÅŸlatmanÄ±z gerekir.';

  @override
  String get appuiNoChartsAvailable =>
      'KullanÄ±labilir liste yok. Bir liste saÄŸlayÄ±cÄ±sÄ± eklentisini etkinleÅŸtirin.';

  @override
  String get appuiLoginToLastFm => 'Ã–nce Last.fm hesabÄ±nÄ±za giriÅŸ yapÄ±n.';

  @override
  String get appuiShowInCarousel => 'Ana ekrandaki dÃ¶nen bÃ¶lÃ¼mde gÃ¶ster.';

  @override
  String get countrySettingTitle => 'Ãœlke ve dil';

  @override
  String get countrySettingAutoDetect => 'Ãœlkeyi otomatik algÄ±la';

  @override
  String get countrySettingAutoDetectSubtitle =>
      'Uygulama aÃ§Ä±ldÄ±ÄŸÄ±nda Ã¼lkenizi otomatik algÄ±la.';

  @override
  String get countrySettingCountryLabel => 'Ãœlke';

  @override
  String get countrySettingLanguageLabel => 'Dil';

  @override
  String get countrySettingSystemDefault => 'Sistem varsayÄ±lanÄ±';

  @override
  String get downloadSettingTitle => 'Ä°ndirilenler';

  @override
  String get downloadSettingQuality => 'Ä°ndirme kalitesi';

  @override
  String get downloadSettingQualitySubtitle =>
      'Ä°ndirilen tÃ¼m parÃ§alar iÃ§in tercih edilen ses kalitesi.';

  @override
  String get downloadSettingFolder => 'Ä°ndirme klasÃ¶rÃ¼';

  @override
  String get downloadSettingResetFolder => 'Ä°ndirme klasÃ¶rÃ¼nÃ¼ sÄ±fÄ±rla';

  @override
  String get downloadSettingResetFolderSubtitle =>
      'VarsayÄ±lan indirme konumunu geri yÃ¼kle.';

  @override
  String get lastfmTitle => 'Last.fm';

  @override
  String get lastfmScrobbleTracks => 'Dinleme geÃ§miÅŸini gÃ¶nder';

  @override
  String get lastfmScrobbleTracksSubtitle =>
      'DinlediÄŸiniz parÃ§alarÄ± Last.fm profilinize gÃ¶nder.';

  @override
  String get lastfmAuthFirst => 'Ã–nce Last.fm API eriÅŸimini doÄŸrulayÄ±n.';

  @override
  String get lastfmAuthenticatedAs => 'GiriÅŸ yapÄ±lan hesap';

  @override
  String get lastfmAuthFailed => 'Kimlik doÄŸrulama baÅŸarÄ±sÄ±z:';

  @override
  String get lastfmNotAuthenticated => 'Kimlik doÄŸrulanmadÄ±';

  @override
  String get lastfmSteps =>
      'Kimlik doÄŸrulama adÄ±mlarÄ±:\n1. last.fm Ã¼zerinden hesap aÃ§Ä±n veya giriÅŸ yapÄ±n.\n2. last.fm/api/account/create adresinden bir API anahtarÄ± oluÅŸturun.\n3. API anahtarÄ±nÄ± ve gizli anahtarÄ± aÅŸaÄŸÄ±ya girin.\n4. â€œ1. Yetkilendirmeyi baÅŸlatâ€ dÃ¼ÄŸmesine dokunup tarayÄ±cÄ±da onaylayÄ±n.\n5. â€œ2. Oturum anahtarÄ±nÄ± al ve kaydetâ€ dÃ¼ÄŸmesine dokunun.';

  @override
  String get lastfmApiKey => 'API anahtarÄ±';

  @override
  String get lastfmApiSecret => 'Gizli API anahtarÄ±';

  @override
  String get lastfmStartAuth => '1. Yetkilendirmeyi baÅŸlat';

  @override
  String get lastfmGetSession => '2. Oturum anahtarÄ±nÄ± al ve kaydet';

  @override
  String get lastfmRemoveKeys => 'AnahtarlarÄ± kaldÄ±r';

  @override
  String get lastfmStartAuthFirst =>
      'Ã–nce yetkilendirmeyi baÅŸlatÄ±n, ardÄ±ndan tarayÄ±cÄ±da onaylayÄ±n.';

  @override
  String get localSettingTitle => 'Cihazdaki parÃ§alar';

  @override
  String get localSettingAutoScan => 'BaÅŸlangÄ±Ã§ta otomatik tara';

  @override
  String get localSettingAutoScanSubtitle =>
      'Uygulama baÅŸladÄ±ÄŸÄ±nda cihazdaki yeni parÃ§alarÄ± otomatik tara.';

  @override
  String get localSettingLastScan => 'Son tarama';

  @override
  String get localSettingNeverScanned => 'HiÃ§ taranmadÄ±';

  @override
  String get localSettingScanInProgress => 'Tarama sÃ¼rÃ¼yorâ€¦';

  @override
  String get localSettingScanNowSubtitle => 'TÃ¼m kitaplÄ±ÄŸÄ± ÅŸimdi tara.';

  @override
  String get localSettingNoFolders =>
      'HenÃ¼z klasÃ¶r eklenmedi. Taramak iÃ§in bir klasÃ¶r ekleyin.';

  @override
  String get localSettingAddFolder => 'KlasÃ¶r ekle';

  @override
  String get playerSettingTitle => 'OynatÄ±cÄ± ayarlarÄ±';

  @override
  String get playerSettingStreamingHeader => 'Ã‡evrimiÃ§i ses';

  @override
  String get playerSettingStreamQuality => 'Ã‡evrimiÃ§i ses kalitesi';

  @override
  String get playerSettingStreamQualitySubtitle =>
      'Ã‡evrimiÃ§i oynatmada kullanÄ±lan ses bit hÄ±zÄ±.';

  @override
  String get playerSettingQualityLow => 'DÃ¼ÅŸÃ¼k';

  @override
  String get playerSettingQualityMedium => 'Orta';

  @override
  String get playerSettingQualityHigh => 'YÃ¼ksek';

  @override
  String get playerSettingPlaybackHeader => 'Oynatma';

  @override
  String get playerSettingAutoPlay => 'Otomatik oynatma';

  @override
  String get playerSettingAutoPlaySubtitle =>
      'SÄ±ra bittiÄŸinde benzer ÅŸarkÄ±lar ekle.';

  @override
  String get playerSettingAutoFallback => 'Alternatif kaynakla Ã§al';

  @override
  String get playerSettingAutoFallbackSubtitle =>
      'Eklenti eksikse veya ses akÄ±ÅŸÄ± saÄŸlamazsa yalnÄ±zca oynatma iÃ§in uyumlu bir Ã§Ã¶zÃ¼mleyici dene.';

  @override
  String get playerSettingCrossfade => 'ParÃ§alar arasÄ± geÃ§iÅŸ';

  @override
  String get playerSettingCrossfadeOff => 'KapalÄ±';

  @override
  String get playerSettingCrossfadeInstant => 'ParÃ§alar arasÄ± anÄ±nda geÃ§iÅŸ';

  @override
  String playerSettingCrossfadeBlend(int seconds) {
    return 'ParÃ§alar arasÄ±nda $seconds sn geÃ§iÅŸ';
  }

  @override
  String get playerSettingEqualizer => 'EkolayzÄ±r';

  @override
  String get playerSettingEqualizerActive => 'Etkin';

  @override
  String playerSettingEqualizerActivePreset(String preset) {
    return 'Etkin â€” $preset';
  }

  @override
  String get playerSettingEqualizerSubtitle =>
      'FFmpeg ile 10 bantlÄ± parametrik ekolayzÄ±r.';

  @override
  String get pluginDefaultsTitle => 'VarsayÄ±lan eklentiler';

  @override
  String get pluginDefaultsDiscoverHeader => 'KeÅŸfet kaynaÄŸÄ±';

  @override
  String get pluginDefaultsNoResolver =>
      'Etkin iÃ§erik Ã§Ã¶zÃ¼mleyici yok. KeÅŸfet kaynaÄŸÄ± seÃ§mek iÃ§in bir eklentiyi etkinleÅŸtirin.';

  @override
  String get pluginDefaultsAutomaticSubtitle =>
      'KullanÄ±labilir ilk iÃ§erik Ã§Ã¶zÃ¼mleyiciyi kullan.';

  @override
  String get pluginDefaultsPriorityHeader => 'Ã‡Ã¶zÃ¼mleyici Ã¶nceliÄŸi';

  @override
  String get pluginDefaultsNoPriority =>
      'Etkin iÃ§erik Ã§Ã¶zÃ¼mleyici yok. Eklentiler etkinleÅŸtirildiÄŸinde burada sÄ±ralayabilirsiniz.';

  @override
  String get pluginDefaultsPriorityDesc =>
      'SÄ±ralamak iÃ§in sÃ¼rÃ¼kleyin. Listelerdeki veya iÃ§e aktarÄ±lan parÃ§alar iÃ§in Ã§alÄ±nabilir eÅŸleÅŸme aranÄ±rken Ã¶nceliÄŸi yÃ¼ksek Ã§Ã¶zÃ¼mleyiciler Ã¶nce denenir.';

  @override
  String get pluginDefaultsLyricsHeader => 'ÅžarkÄ± sÃ¶zÃ¼ Ã¶nceliÄŸi';

  @override
  String get pluginDefaultsLyricsNone => 'Etkin ÅŸarkÄ± sÃ¶zÃ¼ saÄŸlayÄ±cÄ±sÄ± yok.';

  @override
  String get pluginDefaultsLyricsDesc =>
      'ÅžarkÄ± sÃ¶zÃ¼ saÄŸlayÄ±cÄ±larÄ±nÄ± sÃ¼rÃ¼kleyerek sÄ±ralayÄ±n. Ä°lk saÄŸlayÄ±cÄ± Ã¶nce denenir.';

  @override
  String get pluginDefaultsSuggestionsHeader => 'Arama Ã¶nerileri';

  @override
  String get pluginDefaultsSuggestionsNone => 'Etkin Ã¶neri saÄŸlayÄ±cÄ±sÄ± yok.';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlyTitle => 'Yok';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlySubtitle =>
      'YalnÄ±zca arama geÃ§miÅŸini kullan.';

  @override
  String get storageSettingTitle => 'Depolama';

  @override
  String get storageClearHistoryEvery => 'GeÃ§miÅŸi temizleme aralÄ±ÄŸÄ±';

  @override
  String get storageClearHistorySubtitle =>
      'SeÃ§ilen sÃ¼re sonunda dinleme geÃ§miÅŸini temizle.';

  @override
  String storageDays(int count) {
    return '$count gÃ¼n';
  }

  @override
  String storageBackupCreatedAt(String path) {
    return 'Yedek kaydedildi: $path';
  }

  @override
  String storageBackupShareFailed(String error) {
    return 'Yedek paylaÅŸÄ±lamadÄ±: $error';
  }

  @override
  String get storageRestoreBackup => 'YedeÄŸi geri yÃ¼kle';

  @override
  String get storageRestoreBackupSubtitle =>
      'AyarlarÄ±nÄ±zÄ± ve verilerinizi bir yedek dosyasÄ±ndan geri yÃ¼kleyin.';

  @override
  String get storageAutoBackup => 'Otomatik yedekleme';

  @override
  String get storageAutoLyrics => 'ÅžarkÄ± sÃ¶zlerini otomatik kaydet';

  @override
  String get storageAutoLyricsSubtitle =>
      'ÅžarkÄ± Ã§alarken sÃ¶zlerini otomatik kaydet.';

  @override
  String get storageResetApp => 'Viberrr\'yi sÄ±fÄ±rla';

  @override
  String get storageResetConfirmTitle => 'SÄ±fÄ±rlamayÄ± onayla';

  @override
  String get storageResetButton => 'SÄ±fÄ±rla';

  @override
  String get storageRestoreOptionsTitle => 'Geri yÃ¼kleme seÃ§enekleri';

  @override
  String get storageRestoreContinue => 'Devam';

  @override
  String get storageRestoreConfirmTitle => 'Geri yÃ¼klemeyi onayla';

  @override
  String get storageRestoreYes => 'Evet, geri yÃ¼kle';

  @override
  String get storageRestoring =>
      'SeÃ§ilen veriler geri yÃ¼kleniyorâ€¦\nÄ°ÅŸlem tamamlanana kadar bekleyin.';

  @override
  String get storageRestoreFailedTitle => 'Geri yÃ¼kleme baÅŸarÄ±sÄ±z';

  @override
  String get updateSettingTitle => 'GÃ¼ncellemeler';

  @override
  String get updateCheckForUpdates => 'GÃ¼ncellemeleri denetle';

  @override
  String get updateCheckSubtitle =>
      'Yeni bir Viberrr sÃ¼rÃ¼mÃ¼ olup olmadÄ±ÄŸÄ±nÄ± denetleyin.';

  @override
  String get updateAutoNotify => 'GÃ¼ncellemeleri bildir';

  @override
  String get updateAutoNotifySubtitle =>
      'Uygulama aÃ§Ä±ldÄ±ÄŸÄ±nda yeni gÃ¼ncellemelerden haberdar ol.';

  @override
  String get updateCheckTitle => 'GÃ¼ncellemeleri denetle';

  @override
  String get updateUpToDate => 'Viberrr gÃ¼ncel';

  @override
  String get updateViewPreRelease => 'En son Ã¶n sÃ¼rÃ¼mÃ¼ gÃ¶rÃ¼ntÃ¼le';

  @override
  String updateCurrentVersion(String curr, String build) {
    return 'GeÃ§erli sÃ¼rÃ¼m: $curr + $build';
  }

  @override
  String get updateNewVersionAvailable => 'Yeni bir Viberrr sÃ¼rÃ¼mÃ¼ mevcut';

  @override
  String updateVersion(String ver, String build) {
    return 'SÃ¼rÃ¼m: $ver+$build';
  }

  @override
  String get updateDownloadNow => 'Åžimdi indir';

  @override
  String get updateChecking => 'GÃ¼ncellemeler denetleniyorâ€¦';

  @override
  String get timerTitle => 'Uyku zamanlayÄ±cÄ±sÄ±';

  @override
  String get timerInterludeMessage => 'Oynatma ÅŸu sÃ¼re sonra duracak:';

  @override
  String get timerHours => 'Saat';

  @override
  String get timerMinutes => 'Dakika';

  @override
  String get timerSeconds => 'Saniye';

  @override
  String get timerStop => 'ZamanlayÄ±cÄ±yÄ± durdur';

  @override
  String get timerFinishedMessage => 'Uyku zamanlayÄ±cÄ±sÄ± oynatmayÄ± durdurdu.';

  @override
  String get timerGotIt => 'Tamam';

  @override
  String get timerSetTimeError => 'LÃ¼tfen bir sÃ¼re belirleyin';

  @override
  String get timerStart => 'ZamanlayÄ±cÄ±yÄ± baÅŸlat';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get recentsTitle => 'GeÃ§miÅŸ';

  @override
  String playlistByCreator(String creator) {
    return 'HazÄ±rlayan: $creator';
  }

  @override
  String get playlistYou => 'Siz';

  @override
  String get pluginManagerTitle => 'Eklentiler';

  @override
  String get pluginManagerEmpty =>
      'YÃ¼klÃ¼ eklenti yok.\n.bex dosyasÄ± eklemek iÃ§in + dÃ¼ÄŸmesine dokunun.';

  @override
  String get pluginManagerFilterAll => 'TÃ¼mÃ¼';

  @override
  String get pluginManagerFilterContent => 'Ä°Ã§erik Ã§Ã¶zÃ¼mleyiciler';

  @override
  String get pluginManagerFilterCharts => 'Liste saÄŸlayÄ±cÄ±larÄ±';

  @override
  String get pluginManagerFilterLyrics => 'ÅžarkÄ± sÃ¶zÃ¼ saÄŸlayÄ±cÄ±larÄ±';

  @override
  String get pluginManagerFilterSuggestions => 'Ã–neri saÄŸlayÄ±cÄ±larÄ±';

  @override
  String get pluginManagerFilterImporters => 'Ä°Ã§erik iÃ§e aktarÄ±cÄ±larÄ±';

  @override
  String get pluginManagerTooltipRefresh => 'Yenile';

  @override
  String get pluginManagerTooltipInstall => 'Eklenti yÃ¼kle';

  @override
  String get pluginManagerNoMatch => 'Bu filtreyle eÅŸleÅŸen eklenti yok';

  @override
  String pluginManagerPickFailed(String error) {
    return 'Dosya seÃ§ilemedi: $error';
  }

  @override
  String get pluginManagerInstalling => 'Eklenti yÃ¼kleniyorâ€¦';

  @override
  String get pluginManagerTypeContentResolver => 'Ä°Ã§erik Ã§Ã¶zÃ¼mleyici';

  @override
  String get pluginManagerTypeChartProvider => 'Liste saÄŸlayÄ±cÄ±sÄ±';

  @override
  String get pluginManagerTypeLyricsProvider => 'ÅžarkÄ± sÃ¶zÃ¼ saÄŸlayÄ±cÄ±sÄ±';

  @override
  String get pluginManagerTypeSuggestionProvider => 'Arama Ã¶nerileri';

  @override
  String get pluginManagerTypeContentImporter => 'Ä°Ã§erik iÃ§e aktarÄ±cÄ±sÄ±';

  @override
  String get pluginManagerDeleteTitle => 'Eklenti silinsin mi?';

  @override
  String pluginManagerDeleteMessage(String name) {
    return 'â€œ$nameâ€ silinsin mi? Eklenti dosyalarÄ± kalÄ±cÄ± olarak silinecek.';
  }

  @override
  String get pluginManagerDeleteAction => 'Sil';

  @override
  String get pluginManagerCancel => 'Ä°ptal';

  @override
  String get pluginManagerEnablePlugin => 'Eklentiyi etkinleÅŸtir';

  @override
  String get pluginManagerUnloadPlugin => 'Eklentiyi devre dÄ±ÅŸÄ± bÄ±rak';

  @override
  String get pluginManagerDeleting => 'Siliniyorâ€¦';

  @override
  String get pluginManagerApiKeysTitle => 'API anahtarlarÄ±';

  @override
  String get pluginManagerApiKeysSaved => 'API anahtarlarÄ± kaydedildi';

  @override
  String get pluginManagerSave => 'Kaydet';

  @override
  String get pluginManagerDetailVersion => 'SÃ¼rÃ¼m';

  @override
  String get pluginManagerDetailType => 'TÃ¼r';

  @override
  String get pluginManagerDetailPublisher => 'YayÄ±ncÄ±';

  @override
  String get pluginManagerDetailLastUpdated => 'Son gÃ¼ncelleme';

  @override
  String get pluginManagerDetailCreated => 'OluÅŸturulma';

  @override
  String get pluginManagerDetailHomepage => 'Web sitesi';

  @override
  String get pluginManagerDeleteStorageTitle => 'Eklenti verileri silinsin mi?';

  @override
  String pluginManagerDeleteStorageMessage(String name) {
    return 'â€œ$nameâ€ iÃ§in kaydedilen API anahtarlarÄ± ve ayarlar da silinsin mi?';
  }

  @override
  String get pluginManagerDeleteStorageKeep => 'Verileri koru';

  @override
  String get pluginManagerDeleteStorageRemove => 'Verileri sil';

  @override
  String get segmentsSheetTitle => 'BÃ¶lÃ¼mler';

  @override
  String get segmentsSheetEmpty => 'KullanÄ±labilir bÃ¶lÃ¼m yok';

  @override
  String get segmentsSheetUntitled => 'AdsÄ±z bÃ¶lÃ¼m';

  @override
  String get smartReplaceTitle => 'EÅŸleÅŸen parÃ§ayla deÄŸiÅŸtir';

  @override
  String smartReplaceSubtitle(String title) {
    return 'â€œ$titleâ€ iÃ§in Ã§alÄ±nabilir bir alternatif seÃ§in ve kayÄ±tlÄ± Ã§alma listelerindeki baÄŸlantÄ±larÄ±nÄ± gÃ¼ncelleyin.';
  }

  @override
  String get smartReplaceClose => 'Kapat';

  @override
  String get smartReplaceNoMatch => 'Alternatif bulunamadÄ±';

  @override
  String get smartReplaceNoMatchSubtitle =>
      'Etkin Ã§Ã¶zÃ¼mleyici eklentileri yeterince yakÄ±n bir eÅŸleÅŸme bulamadÄ±.';

  @override
  String get smartReplaceBestMatch => 'En yakÄ±n eÅŸleÅŸme';

  @override
  String get smartReplaceSearchFailed => 'Arama baÅŸarÄ±sÄ±z';

  @override
  String smartReplaceApplyFailed(String error) {
    return 'ParÃ§a deÄŸiÅŸtirilemedi: $error';
  }

  @override
  String smartReplaceApplied(String queue) {
    return 'ParÃ§a deÄŸiÅŸtirildi$queue.';
  }

  @override
  String get smartReplaceQueueUpdated => ' ve sÄ±ra gÃ¼ncellendi';

  @override
  String get playerUnknownQueue => 'Bilinmiyor';

  @override
  String playerLiked(String title) {
    return '$title favorilere eklendi';
  }

  @override
  String playerUnliked(String title) {
    return '$title favorilerden kaldÄ±rÄ±ldÄ±';
  }

  @override
  String get offlineNoDownloads => 'Ä°ndirilen parÃ§a yok';

  @override
  String get offlineTitle => 'Ã‡evrimdÄ±ÅŸÄ±';

  @override
  String get offlineSearchHint => 'ÅžarkÄ±larÄ±nÄ±zda araâ€¦';

  @override
  String get offlineRefreshTooltip => 'Ä°ndirilenleri yenile';

  @override
  String get offlineCloseSearch => 'AramayÄ± kapat';

  @override
  String get offlineSearchTooltip => 'Ara';

  @override
  String get offlineOpenFailed =>
      'Bu Ã§evrimdÄ±ÅŸÄ± parÃ§a aÃ§Ä±lamadÄ±. Ä°ndirilenleri yenilemeyi deneyin.';

  @override
  String get offlinePlayFailed =>
      'Bu Ã§evrimdÄ±ÅŸÄ± ÅŸarkÄ± Ã§alÄ±namadÄ±. LÃ¼tfen yeniden deneyin.';

  @override
  String albumViewTrackCount(int count) {
    return '$count parÃ§a';
  }

  @override
  String get albumViewLoadFailed => 'AlbÃ¼m yÃ¼klenemedi';

  @override
  String get aboutCraftingSubtitle => 'MÃ¼zik iÃ§in geliÅŸtirildi.';

  @override
  String get aboutFollowGitHub => 'GitHub\'da takip et';

  @override
  String get aboutSendInquiry => 'Ä°ÅŸ iÃ§in iletiÅŸime geÃ§';

  @override
  String get aboutCreativeHighlights => 'GÃ¼ncellemeler ve projeler';

  @override
  String get aboutTipQuote =>
      'Viberrr\'yi beÄŸeniyor musunuz? GeliÅŸtirmeye destek olabilirsiniz.';

  @override
  String get aboutTipButton => 'Destek ol';

  @override
  String get aboutTipDesc =>
      'KatkÄ±nÄ±z Viberrr\'nin geliÅŸtirilmesine yardÄ±mcÄ± olur.';

  @override
  String get aboutGitHub => 'GitHub';

  @override
  String get songInfoSectionDetails => 'ÅžarkÄ± bilgileri';

  @override
  String get songInfoSectionTechnical => 'Teknik bilgiler';

  @override
  String get songInfoSectionActions => 'Ä°ÅŸlemler';

  @override
  String get songInfoLabelTitle => 'BaÅŸlÄ±k';

  @override
  String get songInfoLabelArtist => 'SanatÃ§Ä±';

  @override
  String get songInfoLabelAlbum => 'AlbÃ¼m';

  @override
  String get songInfoLabelDuration => 'SÃ¼re';

  @override
  String get songInfoLabelSource => 'Kaynak';

  @override
  String get songInfoLabelMediaId => 'Medya kimliÄŸi';

  @override
  String get songInfoLabelPluginId => 'Eklenti kimliÄŸi';

  @override
  String get songInfoCopyId => 'KimliÄŸi kopyala';

  @override
  String get songInfoCopyLink => 'BaÄŸlantÄ±yÄ± kopyala';

  @override
  String get songInfoOpenBrowser => 'TarayÄ±cÄ±da aÃ§';

  @override
  String get songInfoIdCopied => 'Medya kimliÄŸi kopyalandÄ±';

  @override
  String get songInfoLinkCopied => 'BaÄŸlantÄ± kopyalandÄ±';

  @override
  String get songInfoNoLink => 'KullanÄ±labilir baÄŸlantÄ± yok';

  @override
  String get songInfoOpenFailed => 'BaÄŸlantÄ± aÃ§Ä±lamadÄ±';

  @override
  String get songInfoUpdateMetadata => 'ParÃ§a bilgilerini gÃ¼ncelle';

  @override
  String get songInfoMetadataUpdated => 'ParÃ§a bilgileri gÃ¼ncellendi';

  @override
  String get songInfoMetadataUpdateFailed => 'ParÃ§a bilgileri gÃ¼ncellenemedi';

  @override
  String get songInfoMetadataUnavailable =>
      'Bu kaynak iÃ§in parÃ§a bilgileri gÃ¼ncellenemiyor';

  @override
  String get songInfoSearchTitle => 'Bu ÅŸarkÄ±yÄ± Viberrr\'de ara';

  @override
  String get songInfoSearchArtist => 'Bu sanatÃ§Ä±yÄ± Viberrr\'de ara';

  @override
  String get songInfoSearchAlbum => 'Bu albÃ¼mÃ¼ Viberrr\'de ara';

  @override
  String get eqTitle => 'EkolayzÄ±r';

  @override
  String get chartNoItems => 'Bu listede Ã¶ÄŸe yok';

  @override
  String get chartLoadFailed => 'Liste yÃ¼klenemedi';

  @override
  String get chartPlay => 'Ã‡al';

  @override
  String get chartResolving => 'EÅŸleÅŸme aranÄ±yor';

  @override
  String get chartReady => 'HazÄ±r';

  @override
  String get chartAddToPlaylist => 'Ã‡alma listesine ekle';

  @override
  String get chartNoResolver =>
      'Etkin iÃ§erik Ã§Ã¶zÃ¼mleyici yok. Ã‡almak iÃ§in bir eklenti yÃ¼kleyin.';

  @override
  String get chartResolveFailed => 'EÅŸleÅŸme bulunamadÄ±. Aramaya geÃ§iliyorâ€¦';

  @override
  String get chartNoResolverAdd => 'Etkin iÃ§erik Ã§Ã¶zÃ¼mleyici yok.';

  @override
  String get chartNoMatch => 'EÅŸleÅŸme bulunamadÄ±. Elle aramayÄ± deneyin.';

  @override
  String get chartStatPeak => 'En yÃ¼ksek sÄ±ra';

  @override
  String get chartStatWeeks => 'Hafta';

  @override
  String get chartStatChange => 'DeÄŸiÅŸim';

  @override
  String menuSharePreparing(String title) {
    return '$title paylaÅŸÄ±m iÃ§in hazÄ±rlanÄ±yor.';
  }

  @override
  String get menuOpenLinkFailed => 'BaÄŸlantÄ± aÃ§Ä±lamadÄ±';

  @override
  String get localMusicFolders => 'MÃ¼zik klasÃ¶rleri';

  @override
  String get localMusicRemoveFolder => 'KlasÃ¶rÃ¼ kaldÄ±r';

  @override
  String get localMusicCloseSearch => 'AramayÄ± kapat';

  @override
  String get localMusicOpenSearch => 'Ara';

  @override
  String get localMusicNoMusicFound => 'Cihazda mÃ¼zik bulunamadÄ±';

  @override
  String get localMusicNoSearchResults =>
      'AramanÄ±zla eÅŸleÅŸen parÃ§a bulunamadÄ±.';

  @override
  String localMusicTrackCount(int count) {
    return '$count parÃ§a';
  }

  @override
  String get importSongsTitle => 'ÅžarkÄ± iÃ§e aktar';

  @override
  String get importNoPluginsLoaded =>
      'Etkin iÃ§erik iÃ§e aktarÄ±cÄ±sÄ± yok.\nDiÄŸer hizmetlerden Ã§alma listesi almak iÃ§in bir iÃ§e aktarma eklentisi yÃ¼kleyin.';

  @override
  String get importViberrrFiles => 'Viberrr dosyalarÄ±nÄ± iÃ§e aktar';

  @override
  String get importM3UFiles => 'M3U Ã§alma listesini iÃ§e aktar';

  @override
  String get importM3UNameDialogTitle => 'Ã‡alma listesi adÄ±';

  @override
  String get importM3UNameHint => 'Bu Ã§alma listesi iÃ§in bir ad girin';

  @override
  String get importM3UNoTracks => 'M3U dosyasÄ±nda geÃ§erli parÃ§a bulunamadÄ±.';

  @override
  String get importNoteTitle => 'Bilgi';

  @override
  String get importNoteMessage =>
      'YalnÄ±zca Viberrr\'nin oluÅŸturduÄŸu dosyalar iÃ§e aktarÄ±labilir.\nBaÅŸka bir kaynaktan alÄ±nan dosyalar Ã§alÄ±ÅŸmaz. Yine de devam edilsin mi?';

  @override
  String get importTitle => 'Ä°Ã§e aktar';

  @override
  String get importCheckingUrl => 'BaÄŸlantÄ± denetleniyorâ€¦';

  @override
  String get importFetchingTracks => 'ParÃ§alar alÄ±nÄ±yorâ€¦';

  @override
  String get importSavingToLibrary => 'KitaplÄ±ÄŸa kaydediliyorâ€¦';

  @override
  String get importPasteUrlHint =>
      'Ä°Ã§e aktarmak iÃ§in Ã§alma listesi veya albÃ¼m baÄŸlantÄ±sÄ± yapÄ±ÅŸtÄ±rÄ±n';

  @override
  String get importAction => 'Ä°Ã§e aktar';

  @override
  String importTrackCount(int count) {
    return '$count parÃ§a';
  }

  @override
  String importResolvingProgress(int done, int total) {
    return 'ParÃ§alar eÅŸleÅŸtiriliyor: $done / $total';
  }

  @override
  String importSaveTracks(int count) {
    return '$count parÃ§ayÄ± kaydet';
  }

  @override
  String importTracksSaved(int count) {
    return '$count parÃ§a kaydedildi';
  }

  @override
  String get importDone => 'TamamlandÄ±';

  @override
  String get importMore => 'BaÅŸka iÃ§erik aktar';

  @override
  String get importUnknownError => 'Bilinmeyen hata';

  @override
  String get importTryAgain => 'Yeniden dene';

  @override
  String get importSkipTrack => 'Bu parÃ§ayÄ± atla';

  @override
  String get importMatchOptions => 'EÅŸleÅŸme seÃ§enekleri';

  @override
  String get importSkipped => 'AtlandÄ±';

  @override
  String get importReorderTip =>
      'SÄ±ralamayÄ± deÄŸiÅŸtirmek iÃ§in bir Ã§alma listesine basÄ±lÄ± tutun';

  @override
  String get importErrorCannotHandleUrl =>
      'Bu eklenti verilen baÄŸlantÄ±yÄ± desteklemiyor.';

  @override
  String get importErrorUnexpectedResponse =>
      'Eklentiden beklenmeyen yanÄ±t alÄ±ndÄ±.';

  @override
  String importErrorFailedToCheck(String error) {
    return 'BaÄŸlantÄ± denetlenemedi: $error';
  }

  @override
  String importErrorFailedToFetchInfo(String error) {
    return 'Koleksiyon bilgileri alÄ±namadÄ±: $error';
  }

  @override
  String importErrorFailedToFetchTracks(String error) {
    return 'ParÃ§alar alÄ±namadÄ±: $error';
  }

  @override
  String importErrorFailedToSave(String error) {
    return 'Ã‡alma listesi kaydedilemedi: $error';
  }

  @override
  String get playlistPinToTop => 'En Ã¼ste sabitle';

  @override
  String get playlistUnpin => 'Sabitlemeyi kaldÄ±r';

  @override
  String get snackbarInvalidFileFormat => 'GeÃ§ersiz dosya biÃ§imi';

  @override
  String get snackbarProcessingFile => 'Dosya iÅŸleniyorâ€¦';

  @override
  String get pluginManagerTabInstalled => 'YÃ¼klÃ¼';

  @override
  String get pluginManagerTabStore => 'Eklenti maÄŸazasÄ±';

  @override
  String get pluginManagerSelectPackage => 'Eklenti paketi seÃ§in (.bex)';

  @override
  String get pluginManagerOutdatedManifest =>
      'Eklenti eski bir bildirim biÃ§imi kullanÄ±yor. BazÄ± Ã¶zellikler Ã§alÄ±ÅŸmayabilir. GÃ¼ncellemeyi deneyin.';

  @override
  String get pluginManagerStatusActive => 'Etkin';

  @override
  String get pluginManagerStatusInactive => 'Devre dÄ±ÅŸÄ±';

  @override
  String get pluginRepositoryAddTitle => 'Depo ekle';

  @override
  String get pluginRepositoryAddSubtitle =>
      'GeÃ§erli bir eklenti deposunun JSON dosyasÄ± baÄŸlantÄ±sÄ±nÄ± girin.';

  @override
  String get pluginRepositoryAddAction => 'Depo ekle';

  @override
  String get pluginRepositoryTitle => 'Eklenti depolarÄ±';

  @override
  String get pluginRepositorySubtitle =>
      'Eklentilere gÃ¶z atmak iÃ§in bir JSON kaynaÄŸÄ± ekleyin.';

  @override
  String get pluginRepositoryEmpty => 'HenÃ¼z depo eklenmedi.';

  @override
  String get pluginRepositoryUnknownUpdate => 'GÃ¼ncelleme bilgisi yok';

  @override
  String get pluginRepositoryNoDescription => 'AÃ§Ä±klama belirtilmemiÅŸ.';

  @override
  String get pluginRepositoryUrlCopied => 'Depo baÄŸlantÄ±sÄ± panoya kopyalandÄ±';

  @override
  String pluginRepositoryPluginsCount(int count) {
    return '$count eklenti';
  }

  @override
  String pluginRepositoryUpdatedOn(String date) {
    return 'GÃ¼ncelleme: $date';
  }

  @override
  String pluginRepositoryAvailableCount(int count) {
    return '$count eklenti kullanÄ±labilir';
  }

  @override
  String get pluginRepositoryOutdatedManifest =>
      'Eski bildirim biÃ§imi. BazÄ± Ã¶zellikler Ã§alÄ±ÅŸmayabilir.';

  @override
  String get pluginRepositoryUnknownPublisher => 'Bilinmeyen yayÄ±ncÄ±';

  @override
  String get pluginRepositoryActionRetry => 'Yeniden dene';

  @override
  String get pluginRepositoryActionOutdated => 'Eski sÃ¼rÃ¼m';

  @override
  String get pluginRepositoryActionInstalled => 'YÃ¼klÃ¼';

  @override
  String get pluginRepositoryActionInstall => 'YÃ¼kle';

  @override
  String get pluginRepositoryActionUnavailable => 'KullanÄ±lamÄ±yor';

  @override
  String get pluginRepositoryInstallFailed => 'YÃ¼kleme baÅŸarÄ±sÄ±z.';

  @override
  String pluginRepositoryDownloadFailed(String name) {
    return '$name indirilemedi.';
  }

  @override
  String get pluginRepositoryErrorLoad => 'Depolar yÃ¼klenemedi.';

  @override
  String get pluginRepositoryErrorInvalid =>
      'Depo baÄŸlantÄ±sÄ± veya dosyasÄ± geÃ§ersiz.';

  @override
  String get pluginRepositoryErrorRemove => 'Depo kaldÄ±rÄ±lamadÄ±.';

  @override
  String smartReplaceAppliedPlaylistsSummary(int count, String queue) {
    return '$count Ã§alma listesinde deÄŸiÅŸtirildi$queue.';
  }

  @override
  String get lyricsSearchFieldLabel => 'ÅžarkÄ± sÃ¶zÃ¼ araâ€¦';

  @override
  String get lyricsSearchEmptyPrompt =>
      'ÅžarkÄ± sÃ¶zÃ¼ bulmak iÃ§in ÅŸarkÄ± veya sanatÃ§Ä± adÄ± yazÄ±n.';

  @override
  String lyricsSearchNoResults(String query) {
    return 'â€œ$queryâ€ iÃ§in ÅŸarkÄ± sÃ¶zÃ¼ bulunamadÄ±';
  }

  @override
  String get lyricsSearchApplied => 'ÅžarkÄ± sÃ¶zleri uygulandÄ±';

  @override
  String get lyricsSearchFetchFailed => 'ÅžarkÄ± sÃ¶zleri alÄ±namadÄ±';

  @override
  String get lyricsSearchPreview => 'Ã–nizleme';

  @override
  String get lyricsSearchPreviewTooltip => 'ÅžarkÄ± sÃ¶zlerini Ã¶nizle';

  @override
  String get lyricsSearchSynced => 'EÅŸzamanlÄ±';

  @override
  String get lyricsSearchPreviewLoadFailed => 'ÅžarkÄ± sÃ¶zleri yÃ¼klenemedi.';

  @override
  String get lyricsSearchApplyAction => 'ÅžarkÄ± sÃ¶zlerini uygula';

  @override
  String get lyricsSettingsSearchTitle => 'BaÅŸka ÅŸarkÄ± sÃ¶zÃ¼ ara';

  @override
  String get lyricsSettingsSearchSubtitle => 'Ä°nternette farklÄ± sÃ¼rÃ¼mler bulun';

  @override
  String get lyricsSettingsSyncTitle => 'ZamanlamayÄ± ayarla';

  @override
  String get lyricsSettingsSyncSubtitle =>
      'Erken veya geÃ§ gÃ¶rÃ¼nen ÅŸarkÄ± sÃ¶zlerini dÃ¼zeltin';

  @override
  String get lyricsSettingsSaveTitle => 'Ã‡evrimdÄ±ÅŸÄ± kaydet';

  @override
  String get lyricsSettingsSaveSubtitle =>
      'Bu ÅŸarkÄ± sÃ¶zlerini cihazÄ±nÄ±za kaydedin';

  @override
  String get lyricsSettingsDeleteTitle => 'KayÄ±tlÄ± ÅŸarkÄ± sÃ¶zlerini sil';

  @override
  String get lyricsSettingsDeleteSubtitle =>
      'Ã‡evrimdÄ±ÅŸÄ± ÅŸarkÄ± sÃ¶zÃ¼ verilerini kaldÄ±rÄ±n';

  @override
  String get lyricsSyncTapToReset => 'SÄ±fÄ±rlamak iÃ§in dokunun';

  @override
  String get upNextTitle => 'SÄ±radakiler';

  @override
  String upNextItemsInQueue(int count) {
    return 'SÄ±rada $count Ã¶ÄŸe';
  }

  @override
  String get tooltipCopyToClipboard => 'Panoya kopyala';

  @override
  String get snackbarCopiedToClipboard => 'Panoya kopyalandÄ±';

  @override
  String get tooltipSongInfo => 'ÅžarkÄ± bilgileri';

  @override
  String get snackbarCannotDeletePlayingSong => 'Ã‡alÄ±nan ÅŸarkÄ± silinemez';

  @override
  String get playerLoopOff => 'KapalÄ±';

  @override
  String get playerLoopOne => 'Birini tekrarla';

  @override
  String get playerLoopAll => 'TÃ¼mÃ¼nÃ¼ tekrarla';

  @override
  String get snackbarOpeningAlbumPage => 'Orijinal albÃ¼m sayfasÄ± aÃ§Ä±lÄ±yor.';

  @override
  String updateAvailableBody(String ver, String build) {
    return 'Yeni bir Viberrr sÃ¼rÃ¼mÃ¼ mevcut.\n\nSÃ¼rÃ¼m: $ver+$build';
  }

  @override
  String pluginSnackbarInstalled(String id) {
    return 'â€œ$idâ€ eklentisi yÃ¼klendi';
  }

  @override
  String pluginSnackbarDeleted(String id) {
    return 'â€œ$idâ€ eklentisi silindi';
  }

  @override
  String get pluginBootstrapTitle => 'Viberrr hazÄ±rlanÄ±yor';

  @override
  String pluginBootstrapProgress(int percent) {
    return 'Yeni eklenti altyapÄ±sÄ± hazÄ±rlanÄ±yorâ€¦ %$percent';
  }

  @override
  String get pluginBootstrapHint => 'Bu iÅŸlem yalnÄ±zca bir kez yapÄ±lÄ±r.';

  @override
  String get backupSave => 'YedeÄŸi JSON olarak kaydet';

  @override
  String get backupShare => 'JSON yedeÄŸini paylaÅŸ';

  @override
  String get backupPortableDetails =>
      'Ã‡alma listeleri, favoriler, kayÄ±tlÄ± koleksiyonlar, geÃ§miÅŸler ve taÅŸÄ±nabilir tercihleri iÃ§erir. Ses dosyalarÄ±, hesaplar ve cihaz klasÃ¶rleri dahil deÄŸildir.';

  @override
  String get backupHistories => 'Dinleme ve arama geÃ§miÅŸleri';

  @override
  String get backupPreferences => 'TaÅŸÄ±nabilir tercihler';

  @override
  String get backupNewCopy => 'Yeni Ã§alma listeleri olarak iÃ§e aktar';

  @override
  String get backupMerge => 'Mevcut verilerle birleÅŸtir';

  @override
  String get backupReplace => 'SeÃ§ilen bÃ¶lÃ¼mleri deÄŸiÅŸtir';

  @override
  String get backupMergeDetails =>
      'Mevcut parÃ§alar, parÃ§a bilgileri ve tercihler korunur. Eksik parÃ§alar dosyadaki sÄ±rayla sona eklenir. Favoriler birleÅŸtirilir.';

  @override
  String get backupReplaceWarning =>
      'SeÃ§ilen bÃ¶lÃ¼mler deÄŸiÅŸtirilir. KitaplÄ±k seÃ§ilirse mevcut Ã§alma listeleri ve favoriler de deÄŸiÅŸtirilir. SeÃ§ilmeyen bÃ¶lÃ¼mler ve cihazdaki dosyalar korunur. Ã–nce uygulamaya Ã¶zel bir kurtarma kopyasÄ± oluÅŸturulur.';

  @override
  String get backupAutoDetails =>
      'Uygulamaya Ã¶zel yedi kurtarma kopyasÄ± tutulur. Uygulama aÃ§Ä±ldÄ±ÄŸÄ±nda denetlenir; en fazla 24 saatte bir kopya oluÅŸturulur. Uygulama kaldÄ±rÄ±ldÄ±ÄŸÄ±nda bu kopyalar silinir.';

  @override
  String get backupLocationDetails =>
      'â€œYedeÄŸi kaydetâ€ seÃ§eneÄŸiyle bir konum belirleyin. Uygulamaya Ã¶zel kurtarma kopyalarÄ± uygulamanÄ±n iÃ§inde tutulur.';

  @override
  String get backupResetDetails =>
      'Uygulama bir sonraki aÃ§Ä±lÄ±ÅŸta tÃ¼m veritabanÄ± verilerini sÄ±fÄ±rlar. Ä°ndirilen ses dosyalarÄ± ve yÃ¼klÃ¼ eklenti dosyalarÄ± cihazda kalÄ±r. Ã–nce uygulamaya Ã¶zel bir kurtarma kopyasÄ± oluÅŸturulur.';

  @override
  String get backupResetPending =>
      'SÄ±fÄ±rlama planlandÄ±. Tamamlamak iÃ§in Viberrr\'yi kapatÄ±p yeniden aÃ§Ä±n.';

  @override
  String backupPreviewCounts(int playlists, int tracks) {
    return 'Ã‡alma listeleri: $playlists Â· ParÃ§alar: $tracks';
  }

  @override
  String backupImportResult(
      int playlists, int tracks, int history, int settings) {
    return 'Ä°Ã§e aktarma tamamlandÄ±. OluÅŸturulan Ã§alma listeleri: $playlists; eklenen parÃ§a kayÄ±tlarÄ±: $tracks; eklenen geÃ§miÅŸ kayÄ±tlarÄ±: $history; uygulanan tercihler: $settings.';
  }

  @override
  String get backupRefreshFailed =>
      'Veriler iÃ§e aktarÄ±ldÄ±. TÃ¼m tercihleri yenilemek iÃ§in Viberrr\'yi kapatÄ±p yeniden aÃ§Ä±n.';

  @override
  String get backupRecoveryCopies => 'Kurtarma kopyalarÄ±';

  @override
  String get backupNoRecoveryCopies => 'HenÃ¼z kurtarma kopyasÄ± yok.';

  @override
  String get backupRecoveryAutomatic => 'Otomatik yedek';

  @override
  String get backupRecoveryBeforeImport => 'Ä°Ã§e aktarma Ã¶ncesi';

  @override
  String get backupRecoveryBeforeReset => 'SÄ±fÄ±rlama Ã¶ncesi';

  @override
  String get backupCancelReset => 'SÄ±fÄ±rlamayÄ± iptal et';

  @override
  String get libraryRecoveryTitle => 'Eksik kitaplÄ±ÄŸÄ± kurtar';

  @override
  String get libraryRecoverySubtitle =>
      'Ã–nceki sÃ¼rÃ¼mlerden kalan Ã§alma listelerini ve indirme kayÄ±tlarÄ±nÄ± ara.';

  @override
  String get libraryRecoveryChooseSource =>
      'Taranacak eski veritabanÄ±nÄ± seÃ§in. GeÃ§erli kitaplÄ±ÄŸÄ±nÄ±z ve orijinal dosyalarÄ±nÄ±z korunur.';

  @override
  String get libraryRecoveryNoSources =>
      'KorunmuÅŸ veritabanÄ± bulunamadÄ±. YalnÄ±zca ses dosyalarÄ±yla parÃ§alarÄ±n eskiden hangi Ã§alma listelerinde olduÄŸu kurtarÄ±lamaz.';

  @override
  String libraryRecoverySummary(
      int tracks, int playlists, int downloads, int unavailable) {
    return '$tracks parÃ§a, $playlists Ã§alma listesi ve $downloads indirme kaydÄ± bulundu. Åžu anda $unavailable dosya kullanÄ±lamÄ±yor; kayÄ±tlarÄ± korunacak.';
  }

  @override
  String libraryRecoveryWarnings(int broken) {
    return 'Bu kopyadan kurtarÄ±lamayan bozuk Ã§alma listesi baÅŸvurularÄ±: $broken.';
  }

  @override
  String get libraryRecoveryMergeDetails =>
      'Kurtarma iÅŸlemi eksik parÃ§alarÄ±, Ã§alma listesi Ã¶ÄŸelerini ve indirme kayÄ±tlarÄ±nÄ± ekler. Mevcut Ã§alma listeleri, dosya eÅŸlemeleri ve ayarlar korunur. Ã–nce bir kurtarma kopyasÄ± oluÅŸturulur. BaÅŸka bir eski kopyada kitaplÄ±ÄŸÄ±nÄ±zÄ±n daha fazla iÃ§eriÄŸi varsa iÅŸlemi o kopyayla tekrarlayÄ±n.';

  @override
  String get libraryRecoveryMerge => 'KurtarÄ±lan kitaplÄ±ÄŸÄ± birleÅŸtir';

  @override
  String libraryRecoveryComplete(int entries, int downloads) {
    return 'Kurtarma tamamlandÄ±. Eklenen Ã§alma listesi Ã¶ÄŸeleri: $entries; indirme kayÄ±tlarÄ±: $downloads.';
  }

  @override
  String get backupStartupFailed => 'Viberrr baÅŸlatÄ±lamadÄ±';

  @override
  String get backupStartupFailedDetails =>
      'VeritabanÄ±nÄ±z otomatik onarÄ±lmadan veya deÄŸiÅŸtirilmeden baÅŸlatma durduruldu. UygulamayÄ± kapatÄ±p yeniden deneyin. Bu hatayÄ± bildirirken uygulama verilerini koruyun.';

  @override
  String get lyricsTitle => 'ÅžarkÄ± sÃ¶zleri';

  @override
  String get lyricsEnterFullscreen => 'ÅžarkÄ± sÃ¶zlerini tam ekranda gÃ¶ster';

  @override
  String get lyricsExitFullscreen => 'Tam ekrandan Ã§Ä±k';

  @override
  String get lyricsFollowPlayback => 'OynatmayÄ± takip et';

  @override
  String get lyricsTimingEarlier => 'Daha erken gÃ¶ster';

  @override
  String get lyricsTimingLater => 'Daha geÃ§ gÃ¶ster';

  @override
  String get lyricsTimingSave => 'ZamanlamayÄ± kaydet';

  @override
  String get lyricsSaved => 'ÅžarkÄ± sÃ¶zleri kaydedildi.';

  @override
  String get lyricsSaveFailed =>
      'ÅžarkÄ± sÃ¶zleri kaydedilemedi. Yeniden deneyin.';

  @override
  String get lyricsDeleteFailed =>
      'KayÄ±tlÄ± ÅŸarkÄ± sÃ¶zleri silinemedi. Yeniden deneyin.';

  @override
  String get artistTopSongs => 'PopÃ¼ler ÅŸarkÄ±lar';

  @override
  String get artistLoadFailed => 'SanatÃ§Ä± yÃ¼klenemedi';

  @override
  String get artistNoTopSongs => 'PopÃ¼ler ÅŸarkÄ± bulunamadÄ±';

  @override
  String get artistNoAlbums => 'KullanÄ±labilir albÃ¼m yok';

  @override
  String get snackbarOpeningArtistPage => 'Orijinal sanatÃ§Ä± sayfasÄ± aÃ§Ä±lÄ±yor.';

  @override
  String get snackbarOpeningPlaylistPage =>
      'Orijinal Ã§alma listesi sayfasÄ± aÃ§Ä±lÄ±yor.';

  @override
  String get playlistSaveOrderFailed =>
      'Ã‡alma listesi sÄ±rasÄ± kaydedilemedi. LÃ¼tfen yeniden deneyin.';

  @override
  String get playlistReorderTracksHint =>
      'ParÃ§alarÄ± sÄ±ralamak iÃ§in tutamacÄ± basÄ±lÄ± tutup sÃ¼rÃ¼kleyin';

  @override
  String get playlistTrackCountLabel => 'ParÃ§a sayÄ±sÄ±';

  @override
  String get playlistDescription => 'AÃ§Ä±klama';

  @override
  String get playlistOriginalUrl => 'Orijinal baÄŸlantÄ±';

  @override
  String get searchSearching => 'AranÄ±yorâ€¦';

  @override
  String get searchSuggestions => 'Ã–neriler';

  @override
  String get searchTopResults => 'En iyi sonuÃ§lar';

  @override
  String get changelogEmpty => 'DeÄŸiÅŸiklik bilgisi bulunamadÄ±.';

  @override
  String get changelogTitle => 'Yenilikler';

  @override
  String get changelogLatest => 'En son';

  @override
  String get changelogNext => 'Sonraki sÃ¼rÃ¼m';

  @override
  String changelogVersion(String version) {
    return 'SÃ¼rÃ¼m $version';
  }

  @override
  String get pluginBootstrapIncomplete => 'Kurulum tamamlanmadÄ±';

  @override
  String get pluginBootstrapRetryBody =>
      'BazÄ± eklentiler ÅŸu anda yÃ¼klenemedi. Kurulumu tamamlamak iÃ§in yeniden deneyin.';

  @override
  String get pluginBootstrapInternetTitle => 'Ä°nternet baÄŸlantÄ±sÄ± gerekli';

  @override
  String get pluginBootstrapInternetBody =>
      'Viberrr, Ã¼lkenizi algÄ±lamak ve eklenti altyapÄ±sÄ±nÄ± hazÄ±rlamak iÃ§in ilk kurulumda internet baÄŸlantÄ±sÄ±na ihtiyaÃ§ duyar.';

  @override
  String get buttonExit => 'Ã‡Ä±kÄ±ÅŸ';

  @override
  String get eqSource => 'EkolayzÄ±r kaynaÄŸÄ±';

  @override
  String get eqBuiltin => 'Uygulama ekolayzÄ±rÄ±';

  @override
  String get eqBuiltinSubtitle => '10 bantlÄ± ekolayzÄ±r';

  @override
  String get eqDevice => 'Cihaz ekolayzÄ±rÄ±';

  @override
  String get eqDeviceSubtitle => 'Sistem / Dolby Atmos';

  @override
  String get eqDeviceHint =>
      'Uygulama ekolayzÄ±rÄ± devre dÄ±ÅŸÄ±. Cihaz ekolayzÄ±rÄ±nÄ± cihazÄ±nÄ±zÄ±n ses ayarlarÄ±ndan yapÄ±landÄ±rÄ±n.';

  @override
  String get eqPresets => 'Ã–n ayarlar';

  @override
  String get eqCustomCurve => 'Ã–zel eÄŸri';

  @override
  String get shortcutMuted => 'Ses kapalÄ±';

  @override
  String get shortcutUnmuted => 'Ses aÃ§Ä±k';

  @override
  String get shortcutShuffleOn => 'KarÄ±ÅŸÄ±k Ã§alma aÃ§Ä±k';

  @override
  String get shortcutShuffleOff => 'KarÄ±ÅŸÄ±k Ã§alma kapalÄ±';

  @override
  String get shortcutRepeatOff => 'Tekrarlama kapalÄ±';

  @override
  String get shortcutLiked => 'Favorilere eklendi';

  @override
  String get shortcutUnliked => 'Favorilerden kaldÄ±rÄ±ldÄ±';

  @override
  String downloadFolderSelectFailed(String error) {
    return 'Ä°ndirme klasÃ¶rÃ¼ seÃ§ilemedi: $error';
  }

  @override
  String get aboutVersionUnavailable => 'SÃ¼rÃ¼m bilgisi alÄ±namadÄ±';

  @override
  String get backupNewCopyDetails =>
      'AyrÄ± Ã§alma listeleri oluÅŸturur ve favorileri birleÅŸtirir. Mevcut Ã§alma listeleri korunur. SeÃ§ilen geÃ§miÅŸler ve tercihler de iÃ§e aktarÄ±lÄ±r.';

  @override
  String get changelogCurrent => 'GeÃ§erli';

  @override
  String get backupLibrary =>
      'KitaplÄ±k (Ã§alma listeleri, favoriler ve kayÄ±tlÄ± koleksiyonlar)';

  @override
  String get eqPresetFlat => 'DÃ¼z';

  @override
  String get eqPresetAcoustic => 'Akustik';

  @override
  String get eqPresetBassBoost => 'Bas gÃ¼Ã§lendirme';

  @override
  String get eqPresetBassReducer => 'Bas azaltma';

  @override
  String get eqPresetClassical => 'Klasik';

  @override
  String get eqPresetDance => 'Dans';

  @override
  String get eqPresetDeep => 'Derin';

  @override
  String get eqPresetEDM => 'EDM';

  @override
  String get eqPresetElectronic => 'Elektronik';

  @override
  String get eqPresetHipHop => 'Hip-hop';

  @override
  String get eqPresetJazz => 'Caz';

  @override
  String get eqPresetLatin => 'Latin';

  @override
  String get eqPresetLive => 'CanlÄ±';

  @override
  String get eqPresetLounge => 'Lounge';

  @override
  String get eqPresetMetal => 'Metal';

  @override
  String get eqPresetPiano => 'Piyano';

  @override
  String get eqPresetPop => 'Pop';

  @override
  String get eqPresetRB => 'R&B';

  @override
  String get eqPresetRock => 'Rock';

  @override
  String get eqPresetSmallSpeakers => 'KÃ¼Ã§Ã¼k hoparlÃ¶rler';

  @override
  String get eqPresetSpokenWord => 'KonuÅŸma';

  @override
  String get eqPresetTrebleBoost => 'Tiz gÃ¼Ã§lendirme';

  @override
  String get eqPresetTrebleReducer => 'Tiz azaltma';

  @override
  String get eqPresetVocalBooster => 'Vokal gÃ¼Ã§lendirme';

  @override
  String get eqPresetCustom => 'Ã–zel';

  @override
  String get lastfmStatusSection => 'Scrobble durumu';

  @override
  String get lastfmStatusSynced => 'Her ÅŸey gÃ¼ncel';

  @override
  String get lastfmStatusSending => 'GÃ¶nderiliyorâ€¦';

  @override
  String lastfmStatusQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scrobble bekliyor',
      one: '1 scrobble bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get lastfmStatusRetrying => 'Ã‡evrimdÄ±ÅŸÄ± Â· birazdan tekrar denenecek';

  @override
  String get lastfmStatusAuthPaused => 'DuraklatÄ±ldÄ± Â· tekrar giriÅŸ yapÄ±n';

  @override
  String get lastfmStatusOff => 'Scrobble kapalÄ±';

  @override
  String get lastfmStatQueued => 'Kuyrukta';

  @override
  String get lastfmStatLastSent => 'Son gÃ¶nderim';

  @override
  String get lastfmNever => 'HiÃ§';

  @override
  String get lastfmJustNow => 'Az Ã¶nce';

  @override
  String lastfmMinutesAgo(int n) {
    return '$n dk Ã¶nce';
  }

  @override
  String lastfmHoursAgo(int n) {
    return '$n sa Ã¶nce';
  }

  @override
  String lastfmDaysAgo(int n) {
    return '$n g Ã¶nce';
  }

  @override
  String get lastfmLastTrack => 'Son scrobble';

  @override
  String get lastfmErrorNetwork =>
      'Last.fm\'e ulaÅŸÄ±lamadÄ±. Scrobble\'larÄ±nÄ±z gÃ¼vende ve otomatik olarak gÃ¶nderilecek.';

  @override
  String get lastfmErrorAuth =>
      'Last.fm oturumunuz artÄ±k geÃ§erli deÄŸil. AnahtarlarÄ± kaldÄ±rÄ±p yeniden kimlik doÄŸrulayÄ±n.';

  @override
  String lastfmErrorRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last.fm $count scrobble\'Ä± reddetti ve silindi.',
      one: 'Last.fm 1 scrobble\'Ä± reddetti ve silindi.',
    );
    return '$_temp0';
  }

  @override
  String get lastfmSyncNow => 'Åžimdi senkronize et';

  @override
  String get lastfmClearQueue => 'KuyruÄŸu temizle';

  @override
  String get lastfmQueueCleared => 'Scrobble kuyruÄŸu temizlendi';

  @override
  String get settingsDiscord => 'Discord';

  @override
  String get settingsDiscordSubtitle => 'Rich Presence: ne dinlediÄŸini gÃ¶ster.';

  @override
  String get discordTitle => 'Discord';

  @override
  String get discordEnable => 'Discord\'da gÃ¶ster';

  @override
  String get discordEnableSubtitle =>
      'Ã‡alan ÅŸarkÄ±yÄ± Discord profilinde paylaÅŸ.';

  @override
  String get discordStatusIdle => 'PaylaÅŸmaya hazÄ±r';

  @override
  String get discordStatusConnecting => 'Discord\'a baÄŸlanÄ±yorâ€¦';

  @override
  String discordStatusConnected(String name) {
    return '$name olarak baÄŸlÄ±';
  }

  @override
  String get discordStatusConnectedNoUser => 'Discord\'a baÄŸlÄ±';

  @override
  String get discordStatusNotFound => 'Discord Ã§alÄ±ÅŸmÄ±yor';

  @override
  String get discordStatusError => 'Discord baÄŸlantÄ±yÄ± reddetti';

  @override
  String get discordReconnect => 'Yeniden baÄŸlan';

  @override
  String get discordSectionPreview => 'Ã–nizleme';

  @override
  String get discordSectionCard => 'GÃ¶rÃ¼nÃ¼m';

  @override
  String get discordSectionPrivacy => 'Gizlilik';

  @override
  String get discordPreviewEmpty => 'KartÄ±nÄ± gÃ¶rmek iÃ§in bir ÅŸarkÄ± Ã§al.';

  @override
  String get discordKindListening => 'Viberrr dinliyor';

  @override
  String get discordWhenPaused => 'DuraklatÄ±nca';

  @override
  String get discordPausedKeep => 'GÃ¶stermeye devam et';

  @override
  String get discordPausedHideLater => '5 dakika sonra gizle';

  @override
  String get discordPausedHide => 'Hemen gizle';

  @override
  String get discordShowArtwork => 'AlbÃ¼m kapaÄŸÄ±';

  @override
  String get discordShowArtworkSubtitle => 'Oynat veya duraklat rozetli kapak.';

  @override
  String get discordShowProgress => 'Zaman Ã§ubuÄŸu';

  @override
  String get discordShowProgressSubtitle =>
      'Ä°leri sarmalarÄ± izleyen canlÄ± ilerleme Ã§ubuÄŸu.';

  @override
  String get discordShowLinks => 'TÄ±klanabilir baÄŸlantÄ±lar';

  @override
  String get discordShowLinksSubtitle =>
      'ÅžarkÄ±, sanatÃ§Ä± ve albÃ¼m kendi sayfalarÄ±nÄ± aÃ§ar.';

  @override
  String get discordShareLocal => 'Yerel dosyalarÄ± paylaÅŸ';

  @override
  String get discordShareLocalSubtitle =>
      'Yerel kitaplÄ±ÄŸÄ±ndaki ÅŸarkÄ±larÄ± da yayÄ±nla.';

  @override
  String get discordFooter =>
      'Bu bilgisayarda Discord masaÃ¼stÃ¼ uygulamasÄ± aÃ§Ä±k olmalÄ±. DeÄŸiÅŸiklikler hemen uygulanÄ±r; Discord yaklaÅŸÄ±k 4 saniyede bir gÃ¼ncelleme kabul eder.';

  @override
  String discordStatusRetry(int seconds) {
    return '$seconds sn sonra yeniden denenecek';
  }

  @override
  String get discordStatusIdleDetail => 'MÃ¼zik Ã§alÄ±nca otomatik baÄŸlanÄ±r.';

  @override
  String get discordPausedKeepSubtitle =>
      'Zaman Ã§ubuÄŸu olmadan duraklatma rozeti gÃ¶sterir.';

  @override
  String get discordPausedHideLaterSubtitle =>
      'KÄ±sa duraklamalarda kart kalÄ±r, uzunlarda kalkar.';

  @override
  String get discordPausedHideSubtitle => 'DuraklattÄ±ÄŸÄ±n anda kalkar.';

  @override
  String get discordPreviewCaption =>
      'ArkadaÅŸlarÄ±n seni Discord\'da bÃ¶yle gÃ¶rÃ¼r.';

  @override
  String get discordStatusText => 'Durum metni';

  @override
  String get discordStatusTextSubtitle =>
      'ArkadaÅŸlarÄ±nÄ±n adÄ±nÄ±n yanÄ±nda gÃ¶receÄŸi ÅŸey.';

  @override
  String get discordStatusTextApp => 'Uygulama adÄ±';

  @override
  String get discordStatusTextArtist => 'SanatÃ§Ä±';

  @override
  String get discordStatusTextSong => 'ÅžarkÄ± adÄ±';

  @override
  String get libraryReorderHint => 'SÄ±ralamak iÃ§in sÃ¼rÃ¼kleyin';

  @override
  String get libraryReorderHintPinned =>
      'SÄ±ralamak iÃ§in sÃ¼rÃ¼kleyin. Sabitlenenler Ã¼stte kalÄ±r.';

  @override
  String get tooltipRemoveFromQueue => 'Kuyruktan kaldÄ±r';

  @override
  String get windowMinimize => 'Simge durumuna kÃ¼Ã§Ã¼lt';

  @override
  String get windowMaximize => 'EkranÄ± kapla';

  @override
  String get windowRestore => 'Ã–nceki boyut';

  @override
  String get windowClose => 'Kapat';

  @override
  String get settingsWindow => 'Pencere ve tepsi';

  @override
  String get settingsWindowSubtitle =>
      'Kapat dÃ¼ÄŸmesi, tepsi simgesi ve arka planda Ã§alma';

  @override
  String get windowCloseSection => 'Pencereyi kapattÄ±ÄŸÄ±nÄ±zda';

  @override
  String get windowCloseTray => 'Sistem tepsisinde Ã§almaya devam et';

  @override
  String get windowCloseTrayMac => 'MenÃ¼ Ã§ubuÄŸunda Ã§almaya devam et';

  @override
  String get windowCloseTraySubtitle =>
      'Pencereyi gizler, mÃ¼zik Ã§almaya devam eder. En az kaynaÄŸÄ± kullanÄ±r.';

  @override
  String get windowCloseMinimize => 'Pencereyi simge durumuna kÃ¼Ã§Ã¼lt';

  @override
  String get windowCloseMinimizeSubtitle =>
      'Pencere gÃ¶rev Ã§ubuÄŸuna kÃ¼Ã§Ã¼ltÃ¼lÃ¼r, Ã§almaya devam eder.';

  @override
  String get windowCloseMinimizeSubtitleMac =>
      'Pencere Dock\'a kÃ¼Ã§Ã¼ltÃ¼lÃ¼r, Ã§almaya devam eder.';

  @override
  String get windowCloseQuit => 'Viberrr\'den Ã§Ä±k';

  @override
  String get windowCloseQuitSubtitle =>
      'Ã‡almayÄ± durdurur ve uygulamayÄ± tamamen kapatÄ±r.';

  @override
  String get windowTrayUnavailable =>
      'Sistem tepsisi yok, bu yÃ¼zden kapatÄ±nca pencere kÃ¼Ã§Ã¼ltÃ¼lÃ¼r.';

  @override
  String get windowTrayMenuSection => 'Tepsi menÃ¼sÃ¼';

  @override
  String get windowTrayFootnote =>
      'Viberrr\'ye dÃ¶nmek iÃ§in tepsi simgesine tÄ±klayÄ±n, Ã§alma kontrolleri iÃ§in saÄŸ tÄ±klayÄ±n.';

  @override
  String get windowTrayFootnoteMac =>
      'Ã‡alma kontrolleri veya Viberrr\'ye dÃ¶nmek iÃ§in menÃ¼ Ã§ubuÄŸu simgesine tÄ±klayÄ±n.';

  @override
  String get windowTrayFootnoteLinux =>
      'Ã‡alma kontrolleri iÃ§in tepsi simgesinin menÃ¼sÃ¼nÃ¼ aÃ§Ä±n. GNOME\'da AppIndicator uzantÄ±sÄ± gerekir.';

  @override
  String get trayNothingPlaying => 'Ã‡alan bir ÅŸey yok';

  @override
  String get trayPlay => 'Ã‡al';

  @override
  String get trayPause => 'Duraklat';

  @override
  String get trayNext => 'Sonraki';

  @override
  String get trayPrevious => 'Ã–nceki';

  @override
  String get trayShowWindow => 'Viberrr\'yi gÃ¶ster';

  @override
  String get trayHideWindow => 'Viberrr\'yi gizle';

  @override
  String get trayQuit => 'Viberrr\'den Ã§Ä±k';

  @override
  String get feedKindAnnouncement => 'Haberler';

  @override
  String get feedKindApp => 'Yeni uygulama';

  @override
  String get feedKindForm => 'Kaydol';

  @override
  String get feedKindNotice => 'Ã–nemli';

  @override
  String get feedKindUpdate => 'GÃ¼ncelleme';

  @override
  String feedUpdateTitle(String version) {
    return 'Viberrr $version kullanÄ±labilir';
  }

  @override
  String get feedUpdateBody => 'Yenilikleri gÃ¶r ve indir.';

  @override
  String get feedUpdateAction => 'GÃ¼ncellemeyi gÃ¶r';

  @override
  String get feedOpen => 'AÃ§';

  @override
  String get feedDismiss => 'Kapat';

  @override
  String get feedNew => 'Yeni';

  @override
  String get feedDraft => 'Taslak';

  @override
  String get feedPreview => 'TaslaklarÄ± Ã¶nizle';

  @override
  String get feedEmpty => 'Her ÅŸeyi gÃ¶rdÃ¼n';

  @override
  String get feedEmptySubtitle =>
      'Haberler, yeni uygulamalar ve gÃ¼ncellemeler burada gÃ¶rÃ¼necek.';

  @override
  String get settingsNotifications => 'GÃ¼ncellemeler ve haberler';

  @override
  String get settingsNotificationsSubtitle =>
      'GÃ¼ncelleme uyarÄ±larÄ±, haberler ve duyurular';

  @override
  String get feedSection => 'Haberler ve duyurular';

  @override
  String get feedOnHome => 'Ana sayfada gÃ¶ster';

  @override
  String get feedOnHomeSubtitle =>
      'Haberler ve yeni uygulamalar iÃ§in kÃ¼Ã§Ã¼k bir kart. Ã–nemli bildirimler her zaman gÃ¶rÃ¼nÃ¼r.';
}
