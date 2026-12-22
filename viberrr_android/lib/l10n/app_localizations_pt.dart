// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get onboardingTitle => 'Boas-vindas ao Viberrr';

  @override
  String get onboardingSubtitle => 'Escolha seu idioma e sua regiÃ£o.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get navHome => 'InÃ­cio';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navSearch => 'Buscar';

  @override
  String get navLocal => 'No dispositivo';

  @override
  String get navOffline => 'Offline';

  @override
  String get playerEnjoyingFrom => 'Reproduzindo de';

  @override
  String get playerPlayWithMix => 'Reproduzir com mix automÃ¡tico';

  @override
  String get playerPlayNext => 'Reproduzir a seguir';

  @override
  String get playerAddToQueue => 'Adicionar Ã  fila';

  @override
  String get playerAddToFavorites => 'Adicionar aos favoritos';

  @override
  String get playerNoLyricsFound => 'Nenhuma letra encontrada';

  @override
  String get playerLyricsNoPlugin =>
      'Nenhum provedor de letras configurado. Acesse ConfiguraÃ§Ãµes â†’ Plugins para instalar um.';

  @override
  String get localMusicTitle => 'No dispositivo';

  @override
  String get localMusicGrantPermission => 'Permitir acesso';

  @override
  String get localMusicStorageAccessRequired =>
      'Acesso ao armazenamento necessÃ¡rio';

  @override
  String get localMusicStorageAccessDesc =>
      'Permita o acesso para buscar e reproduzir os arquivos de Ã¡udio do seu dispositivo.';

  @override
  String get localMusicAddFolder => 'Adicionar pasta de mÃºsicas';

  @override
  String get localMusicScanNow => 'Buscar agora';

  @override
  String localMusicScanFailed(String message) {
    return 'Falha na busca: $message';
  }

  @override
  String get localMusicScanning => 'Buscando arquivos de Ã¡udio no dispositivoâ€¦';

  @override
  String get localMusicShuffle => 'AleatÃ³rio';

  @override
  String get localMusicPlayAll => 'Reproduzir tudo';

  @override
  String get localMusicSearchHint => 'Buscar mÃºsicas no dispositivoâ€¦';

  @override
  String get localMusicRescanDevice => 'Buscar novamente no dispositivo';

  @override
  String get buttonCancel => 'Cancelar';

  @override
  String get buttonDelete => 'Excluir';

  @override
  String get buttonOk => 'OK';

  @override
  String get buttonUpdate => 'Atualizar';

  @override
  String get buttonDownload => 'Baixar';

  @override
  String get buttonLater => 'Mais tarde';

  @override
  String get buttonInfo => 'InformaÃ§Ãµes';

  @override
  String get buttonMore => 'Mais';

  @override
  String get dialogDeleteTrack => 'Excluir faixa';

  @override
  String dialogDeleteTrackMessage(String title) {
    return 'Excluir â€œ$titleâ€ do dispositivo? Essa aÃ§Ã£o nÃ£o pode ser desfeita.';
  }

  @override
  String get dialogDeleteTrackLinkedPlaylists =>
      'Essa faixa tambÃ©m serÃ¡ removida de:';

  @override
  String get dialogDontAskAgain => 'NÃ£o perguntar novamente';

  @override
  String get dialogUpdateAvailable => 'AtualizaÃ§Ã£o disponÃ­vel';

  @override
  String get dialogUpdateNow => 'Atualizar agora';

  @override
  String get dialogDownloadPlaylist => 'Baixar playlist';

  @override
  String dialogDownloadPlaylistMessage(int count, String title) {
    return 'Baixar as mÃºsicas de â€œ$titleâ€? Total: $count. Elas serÃ£o adicionadas Ã  fila de downloads.';
  }

  @override
  String get dialogDownloadAll => 'Baixar tudo';

  @override
  String get playlistEdit => 'Editar playlist';

  @override
  String get playlistShareFile => 'Compartilhar arquivo';

  @override
  String get playlistExportFile => 'Exportar arquivo';

  @override
  String get playlistPlay => 'Reproduzir';

  @override
  String get playlistAddToQueue => 'Adicionar playlist Ã  fila';

  @override
  String get playlistShare => 'Compartilhar playlist';

  @override
  String get playlistDelete => 'Excluir playlist';

  @override
  String get playlistEmptyState => 'Nenhuma mÃºsica ainda';

  @override
  String get playlistAvailableOffline => 'DisponÃ­vel offline';

  @override
  String get playlistShuffle => 'AleatÃ³rio';

  @override
  String get playlistNoMatchSearch => 'Nenhuma playlist corresponde Ã  busca';

  @override
  String get playlistCreateNew => 'Criar playlist';

  @override
  String get playlistCreateFirstOne =>
      'VocÃª ainda nÃ£o tem playlists. Crie uma para comeÃ§ar.';

  @override
  String get addToPlaylistNoSongSelected => 'Nenhuma mÃºsica selecionada';

  @override
  String get createPlaylistDialogBarrierLabel =>
      'Janela de criaÃ§Ã£o de playlist';

  @override
  String get createPlaylistDialogNameHint => 'MÃºsicas de verÃ£o';

  @override
  String get createPlaylistDialogCreate => 'Criar';

  @override
  String playlistSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mÃºsicas',
      one: '$count mÃºsica',
    );
    return '$_temp0';
  }

  @override
  String playlistRemovedTrack(String title, String playlist) {
    return '$title removida de $playlist';
  }

  @override
  String get playlistFailedToLoad => 'NÃ£o foi possÃ­vel carregar a playlist';

  @override
  String get settingsTitle => 'ConfiguraÃ§Ãµes';

  @override
  String get settingsPlugins => 'Plugins';

  @override
  String get settingsPluginsSubtitle => 'Instale, ative e gerencie plugins.';

  @override
  String get settingsDownloads => 'Downloads';

  @override
  String get settingsDownloadsSubtitle =>
      'Pasta de downloads, qualidade de Ã¡udio e outras opÃ§Ãµes';

  @override
  String get settingsLocalTracks => 'Faixas do dispositivo';

  @override
  String get settingsLocalTracksSubtitle =>
      'Busca de mÃºsicas, pastas e busca automÃ¡tica';

  @override
  String get settingsPlayer => 'ConfiguraÃ§Ãµes de reproduÃ§Ã£o';

  @override
  String get settingsPlayerSubtitle =>
      'Qualidade de Ã¡udio, reproduÃ§Ã£o automÃ¡tica e outras opÃ§Ãµes';

  @override
  String get settingsPluginDefaults => 'Plugins padrÃ£o';

  @override
  String get settingsPluginDefaultsSubtitle =>
      'Fonte de Descobrir e prioridade dos resolvedores';

  @override
  String get settingsUIElements => 'Interface e serviÃ§os';

  @override
  String get settingsUIElementsSubtitle =>
      'Rolagem automÃ¡tica e ajustes da interface';

  @override
  String get settingsLastFM => 'ConfiguraÃ§Ãµes do Last.fm';

  @override
  String get settingsLastFMSubtitle =>
      'Chaves de API e envio do histÃ³rico de reproduÃ§Ã£o';

  @override
  String get settingsStorage => 'Armazenamento';

  @override
  String get settingsStorageSubtitle =>
      'Backup, cache, histÃ³rico e restauraÃ§Ã£o';

  @override
  String get settingsLanguageCountry => 'Idioma e paÃ­s';

  @override
  String get settingsLanguageCountrySubtitle =>
      'Escolha seu idioma e seu paÃ­s.';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsAboutSubtitle =>
      'InformaÃ§Ãµes sobre o aplicativo, a versÃ£o e o desenvolvedor';

  @override
  String get settingsScanning => 'Busca de arquivos';

  @override
  String get settingsMusicFolders => 'Pastas de mÃºsicas';

  @override
  String get settingsQuality => 'Qualidade';

  @override
  String get settingsHistory => 'HistÃ³rico';

  @override
  String get settingsBackupRestore => 'Backup e restauraÃ§Ã£o';

  @override
  String get settingsAutomatic => 'AutomÃ¡tico';

  @override
  String get settingsDangerZone => 'RedefiniÃ§Ã£o de dados';

  @override
  String get settingsScrobbling => 'Envio do histÃ³rico de reproduÃ§Ã£o';

  @override
  String get settingsAuthentication => 'AutenticaÃ§Ã£o';

  @override
  String get settingsHomeScreen => 'Tela inicial';

  @override
  String get settingsChartVisibility => 'Visibilidade das paradas';

  @override
  String get dialogAddingToDownloadQueue => 'Adicionando Ã  fila de downloads';

  @override
  String get emptyNoInternet => 'Sem conexÃ£o com a internet';

  @override
  String get emptyNoContentPlugin =>
      'Nenhum resolvedor de conteÃºdo ativo. Ative um no gerenciador de plugins.';

  @override
  String get emptyRefreshingSource =>
      'Atualizando a fonte de Descobrirâ€¦ A fonte anterior nÃ£o estÃ¡ mais disponÃ­vel.';

  @override
  String get emptyNoTracks => 'Nenhuma faixa disponÃ­vel';

  @override
  String get emptyNoResults => 'Nenhuma correspondÃªncia encontrada';

  @override
  String snackbarDeletedTrack(String title) {
    return 'â€œ$titleâ€ excluÃ­da';
  }

  @override
  String snackbarDeleteFailed(String title) {
    return 'NÃ£o foi possÃ­vel excluir â€œ$titleâ€';
  }

  @override
  String get snackbarAddedToNextQueue => 'Adicionada para reproduzir a seguir';

  @override
  String get snackbarAddedToQueue => 'Adicionada Ã  fila';

  @override
  String snackbarAddedToLiked(String title) {
    return '$title adicionada aos favoritos';
  }

  @override
  String snackbarNowPlaying(String name) {
    return 'Reproduzindo $name';
  }

  @override
  String snackbarPlaylistAddedToQueue(String name) {
    return '$name adicionada Ã  fila';
  }

  @override
  String get snackbarPlaylistUpdated => 'Playlist atualizada';

  @override
  String get snackbarLinkCopied => 'Link copiado';

  @override
  String get snackbarCouldNotOpenLink => 'NÃ£o foi possÃ­vel abrir o link';

  @override
  String snackbarSongsAddedToQueue(int count) {
    return 'MÃºsicas adicionadas Ã  fila de downloads: $count';
  }

  @override
  String get searchHintExplore => 'O que vocÃª quer ouvir?';

  @override
  String get searchHintLibrary => 'Buscar na bibliotecaâ€¦';

  @override
  String get searchHintPlaylists => 'Buscar playlistsâ€¦';

  @override
  String get searchStartTyping => 'Digite para buscar';

  @override
  String get searchNoSuggestions => 'Nenhuma sugestÃ£o encontrada';

  @override
  String get searchNoResults =>
      'Nenhum resultado encontrado.\nTente outro termo ou outra fonte.';

  @override
  String get searchFailed => 'Falha na busca';

  @override
  String get searchDiscover => 'Descubra novas mÃºsicas';

  @override
  String get searchSources => 'Fontes';

  @override
  String get searchNoPlugins => 'Nenhum plugin instalado';

  @override
  String get searchTracks => 'Faixas';

  @override
  String get searchAlbums => 'Ãlbuns';

  @override
  String get searchArtists => 'Artistas';

  @override
  String get searchPlaylists => 'Playlists';

  @override
  String get exploreDiscover => 'Descobrir';

  @override
  String get exploreRecently => 'Ouvidas recentemente';

  @override
  String get exploreLastFmPicks => 'SugestÃµes do Last.fm';

  @override
  String get exploreFailedToLoad =>
      'NÃ£o foi possÃ­vel carregar as seÃ§Ãµes da tela inicial.';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get libraryEmptyState =>
      'Sua biblioteca estÃ¡ vazia. Adicione mÃºsicas e playlists para comeÃ§ar.';

  @override
  String libraryIn(String playlistName) {
    return 'em $playlistName';
  }

  @override
  String get menuAddToPlaylist => 'Adicionar Ã  playlist';

  @override
  String get menuSmartReplace => 'Substituir por uma faixa equivalente';

  @override
  String get menuShare => 'Compartilhar';

  @override
  String get menuAvailableOffline => 'DisponÃ­vel offline';

  @override
  String get menuDownload => 'Baixar';

  @override
  String get menuOpenOriginalLink => 'Abrir link original';

  @override
  String get menuDeleteTrack => 'Excluir';

  @override
  String get tooltipRemoveFromLibrary => 'Remover da biblioteca';

  @override
  String get tooltipSaveToLibrary => 'Salvar na biblioteca';

  @override
  String get tooltipOpenOriginalLink => 'Abrir link original';

  @override
  String get tooltipAvailableOffline => 'DisponÃ­vel offline';

  @override
  String get tooltipMoreOptions => 'Mais opÃ§Ãµes';

  @override
  String get appuiTitle => 'Interface e serviÃ§os';

  @override
  String get appuiAutoSlideCharts => 'AvanÃ§ar paradas automaticamente';

  @override
  String get appuiAutoSlideChartsSubtitle =>
      'Avance automaticamente as paradas da tela inicial.';

  @override
  String get appuiLastFmPicksSubtitle =>
      'Mostre sugestÃµes do Last.fm. Ã‰ necessÃ¡rio entrar na conta e reiniciar o aplicativo.';

  @override
  String get appuiNoChartsAvailable =>
      'Nenhuma parada disponÃ­vel. Ative um plugin provedor de paradas.';

  @override
  String get appuiLoginToLastFm => 'Entre na sua conta do Last.fm primeiro.';

  @override
  String get appuiShowInCarousel => 'Mostrar no carrossel da tela inicial.';

  @override
  String get countrySettingTitle => 'PaÃ­s e idioma';

  @override
  String get countrySettingAutoDetect => 'Detectar paÃ­s automaticamente';

  @override
  String get countrySettingAutoDetectSubtitle =>
      'Detecte seu paÃ­s automaticamente ao abrir o aplicativo.';

  @override
  String get countrySettingCountryLabel => 'PaÃ­s';

  @override
  String get countrySettingLanguageLabel => 'Idioma';

  @override
  String get countrySettingSystemDefault => 'PadrÃ£o do sistema';

  @override
  String get downloadSettingTitle => 'Downloads';

  @override
  String get downloadSettingQuality => 'Qualidade dos downloads';

  @override
  String get downloadSettingQualitySubtitle =>
      'Qualidade de Ã¡udio preferida para todas as faixas baixadas.';

  @override
  String get downloadSettingFolder => 'Pasta de downloads';

  @override
  String get downloadSettingResetFolder =>
      'Restaurar pasta de downloads padrÃ£o';

  @override
  String get downloadSettingResetFolderSubtitle =>
      'Restaure o local padrÃ£o dos downloads.';

  @override
  String get lastfmTitle => 'Last.fm';

  @override
  String get lastfmScrobbleTracks => 'Enviar histÃ³rico de reproduÃ§Ã£o';

  @override
  String get lastfmScrobbleTracksSubtitle =>
      'Envie as faixas reproduzidas para seu perfil do Last.fm.';

  @override
  String get lastfmAuthFirst => 'Autorize o acesso Ã  API do Last.fm primeiro.';

  @override
  String get lastfmAuthenticatedAs => 'Conectado como';

  @override
  String get lastfmAuthFailed => 'Falha na autenticaÃ§Ã£o:';

  @override
  String get lastfmNotAuthenticated => 'NÃ£o autenticado';

  @override
  String get lastfmSteps =>
      'Como autenticar:\n1. Crie uma conta ou entre em last.fm.\n2. Gere uma chave de API em last.fm/api/account/create.\n3. Insira a chave de API e a chave secreta abaixo.\n4. Toque em â€œ1. Iniciar autorizaÃ§Ã£oâ€ e autorize no navegador.\n5. Toque em â€œ2. Obter e salvar chave de sessÃ£oâ€.';

  @override
  String get lastfmApiKey => 'Chave de API';

  @override
  String get lastfmApiSecret => 'Chave secreta da API';

  @override
  String get lastfmStartAuth => '1. Iniciar autorizaÃ§Ã£o';

  @override
  String get lastfmGetSession => '2. Obter e salvar chave de sessÃ£o';

  @override
  String get lastfmRemoveKeys => 'Remover chaves';

  @override
  String get lastfmStartAuthFirst =>
      'Inicie a autorizaÃ§Ã£o primeiro e confirme no navegador.';

  @override
  String get localSettingTitle => 'Faixas do dispositivo';

  @override
  String get localSettingAutoScan => 'Buscar arquivos ao iniciar';

  @override
  String get localSettingAutoScanSubtitle =>
      'Busque novas faixas no dispositivo ao iniciar o aplicativo.';

  @override
  String get localSettingLastScan => 'Ãšltima busca';

  @override
  String get localSettingNeverScanned => 'Nunca';

  @override
  String get localSettingScanInProgress => 'Busca em andamentoâ€¦';

  @override
  String get localSettingScanNowSubtitle =>
      'Inicie uma busca completa na biblioteca.';

  @override
  String get localSettingNoFolders =>
      'Nenhuma pasta adicionada. Adicione uma para buscar mÃºsicas.';

  @override
  String get localSettingAddFolder => 'Adicionar pasta';

  @override
  String get playerSettingTitle => 'ConfiguraÃ§Ãµes de reproduÃ§Ã£o';

  @override
  String get playerSettingStreamingHeader => 'Ãudio online';

  @override
  String get playerSettingStreamQuality => 'Qualidade do Ã¡udio online';

  @override
  String get playerSettingStreamQualitySubtitle =>
      'Taxa de bits do Ã¡udio para reproduÃ§Ã£o online.';

  @override
  String get playerSettingQualityLow => 'Baixa';

  @override
  String get playerSettingQualityMedium => 'MÃ©dia';

  @override
  String get playerSettingQualityHigh => 'Alta';

  @override
  String get playerSettingPlaybackHeader => 'ReproduÃ§Ã£o';

  @override
  String get playerSettingAutoPlay => 'ReproduÃ§Ã£o automÃ¡tica';

  @override
  String get playerSettingAutoPlaySubtitle =>
      'Adicione mÃºsicas semelhantes quando a fila terminar.';

  @override
  String get playerSettingAutoFallback => 'Usar fonte alternativa';

  @override
  String get playerSettingAutoFallbackSubtitle =>
      'Se um plugin estiver ausente ou nÃ£o fornecer Ã¡udio, tente um resolvedor compatÃ­vel apenas para reproduzir.';

  @override
  String get playerSettingCrossfade => 'TransiÃ§Ã£o entre faixas';

  @override
  String get playerSettingCrossfadeOff => 'Desativada';

  @override
  String get playerSettingCrossfadeInstant => 'As faixas mudam sem transiÃ§Ã£o';

  @override
  String playerSettingCrossfadeBlend(int seconds) {
    return 'TransiÃ§Ã£o de $seconds s entre faixas';
  }

  @override
  String get playerSettingEqualizer => 'Equalizador';

  @override
  String get playerSettingEqualizerActive => 'Ativo';

  @override
  String playerSettingEqualizerActivePreset(String preset) {
    return 'Ativo â€” $preset';
  }

  @override
  String get playerSettingEqualizerSubtitle =>
      'Equalizador paramÃ©trico de 10 bandas via FFmpeg.';

  @override
  String get pluginDefaultsTitle => 'Plugins padrÃ£o';

  @override
  String get pluginDefaultsDiscoverHeader => 'Fonte de Descobrir';

  @override
  String get pluginDefaultsNoResolver =>
      'Nenhum resolvedor de conteÃºdo ativo. Ative um plugin para escolher a fonte de Descobrir.';

  @override
  String get pluginDefaultsAutomaticSubtitle =>
      'Use o primeiro resolvedor de conteÃºdo disponÃ­vel.';

  @override
  String get pluginDefaultsPriorityHeader => 'Prioridade dos resolvedores';

  @override
  String get pluginDefaultsNoPriority =>
      'Nenhum resolvedor de conteÃºdo ativo. A ordem de prioridade aparecerÃ¡ aqui quando houver plugins ativos.';

  @override
  String get pluginDefaultsPriorityDesc =>
      'Arraste para reordenar. Os resolvedores com maior prioridade sÃ£o usados primeiro para encontrar versÃµes reproduzÃ­veis das faixas das paradas ou importadas.';

  @override
  String get pluginDefaultsLyricsHeader => 'Prioridade das letras';

  @override
  String get pluginDefaultsLyricsNone => 'Nenhum provedor de letras ativo.';

  @override
  String get pluginDefaultsLyricsDesc =>
      'Arraste para reordenar os provedores de letras. O primeiro da lista Ã© consultado primeiro.';

  @override
  String get pluginDefaultsSuggestionsHeader => 'SugestÃµes de busca';

  @override
  String get pluginDefaultsSuggestionsNone =>
      'Nenhum provedor de sugestÃµes ativo.';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlyTitle => 'Nenhum';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlySubtitle =>
      'Use apenas o histÃ³rico de busca.';

  @override
  String get storageSettingTitle => 'Armazenamento';

  @override
  String get storageClearHistoryEvery => 'Limpar histÃ³rico a cada';

  @override
  String get storageClearHistorySubtitle =>
      'Limpe o histÃ³rico de reproduÃ§Ã£o apÃ³s o perÃ­odo escolhido.';

  @override
  String storageDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String storageBackupCreatedAt(String path) {
    return 'Backup salvo em $path';
  }

  @override
  String storageBackupShareFailed(String error) {
    return 'NÃ£o foi possÃ­vel compartilhar o backup: $error';
  }

  @override
  String get storageRestoreBackup => 'Restaurar backup';

  @override
  String get storageRestoreBackupSubtitle =>
      'Restaure suas configuraÃ§Ãµes e seus dados de um arquivo de backup.';

  @override
  String get storageAutoBackup => 'Backup automÃ¡tico';

  @override
  String get storageAutoLyrics => 'Salvar letras automaticamente';

  @override
  String get storageAutoLyricsSubtitle =>
      'Salve as letras automaticamente durante a reproduÃ§Ã£o.';

  @override
  String get storageResetApp => 'Redefinir Viberrr';

  @override
  String get storageResetConfirmTitle => 'Confirmar redefiniÃ§Ã£o';

  @override
  String get storageResetButton => 'Redefinir';

  @override
  String get storageRestoreOptionsTitle => 'OpÃ§Ãµes de restauraÃ§Ã£o';

  @override
  String get storageRestoreContinue => 'Continuar';

  @override
  String get storageRestoreConfirmTitle => 'Confirmar restauraÃ§Ã£o';

  @override
  String get storageRestoreYes => 'Sim, restaurar';

  @override
  String get storageRestoring =>
      'Restaurando os dados selecionadosâ€¦\nAguarde atÃ© a conclusÃ£o.';

  @override
  String get storageRestoreFailedTitle => 'Falha na restauraÃ§Ã£o';

  @override
  String get updateSettingTitle => 'AtualizaÃ§Ãµes';

  @override
  String get updateCheckForUpdates => 'Verificar atualizaÃ§Ãµes';

  @override
  String get updateCheckSubtitle =>
      'Verifique se hÃ¡ uma nova versÃ£o do Viberrr.';

  @override
  String get updateAutoNotify => 'Notificar atualizaÃ§Ãµes';

  @override
  String get updateAutoNotifySubtitle =>
      'Receba avisos sobre novas atualizaÃ§Ãµes ao iniciar o aplicativo.';

  @override
  String get updateCheckTitle => 'Verificar atualizaÃ§Ãµes';

  @override
  String get updateUpToDate => 'O Viberrr estÃ¡ atualizado';

  @override
  String get updateViewPreRelease =>
      'Ver versÃ£o de prÃ©-lanÃ§amento mais recente';

  @override
  String updateCurrentVersion(String curr, String build) {
    return 'VersÃ£o atual: $curr + $build';
  }

  @override
  String get updateNewVersionAvailable =>
      'Uma nova versÃ£o do Viberrr estÃ¡ disponÃ­vel';

  @override
  String updateVersion(String ver, String build) {
    return 'VersÃ£o: $ver+$build';
  }

  @override
  String get updateDownloadNow => 'Baixar agora';

  @override
  String get updateChecking => 'Verificando atualizaÃ§Ãµesâ€¦';

  @override
  String get timerTitle => 'Temporizador de sono';

  @override
  String get timerInterludeMessage => 'A reproduÃ§Ã£o serÃ¡ interrompida em:';

  @override
  String get timerHours => 'Horas';

  @override
  String get timerMinutes => 'Minutos';

  @override
  String get timerSeconds => 'Segundos';

  @override
  String get timerStop => 'Parar temporizador';

  @override
  String get timerFinishedMessage =>
      'O temporizador de sono interrompeu a reproduÃ§Ã£o.';

  @override
  String get timerGotIt => 'Entendi';

  @override
  String get timerSetTimeError => 'Defina uma duraÃ§Ã£o';

  @override
  String get timerStart => 'Iniciar temporizador';

  @override
  String get notificationsTitle => 'NotificaÃ§Ãµes';

  @override
  String get recentsTitle => 'HistÃ³rico';

  @override
  String playlistByCreator(String creator) {
    return 'por $creator';
  }

  @override
  String get playlistYou => 'VocÃª';

  @override
  String get pluginManagerTitle => 'Plugins';

  @override
  String get pluginManagerEmpty =>
      'Nenhum plugin instalado.\nToque em + para adicionar um arquivo .bex.';

  @override
  String get pluginManagerFilterAll => 'Todos';

  @override
  String get pluginManagerFilterContent => 'Resolvedores de conteÃºdo';

  @override
  String get pluginManagerFilterCharts => 'Provedores de paradas';

  @override
  String get pluginManagerFilterLyrics => 'Provedores de letras';

  @override
  String get pluginManagerFilterSuggestions => 'Provedores de sugestÃµes';

  @override
  String get pluginManagerFilterImporters => 'Importadores de conteÃºdo';

  @override
  String get pluginManagerTooltipRefresh => 'Atualizar';

  @override
  String get pluginManagerTooltipInstall => 'Instalar plugin';

  @override
  String get pluginManagerNoMatch => 'Nenhum plugin corresponde a este filtro';

  @override
  String pluginManagerPickFailed(String error) {
    return 'NÃ£o foi possÃ­vel selecionar o arquivo: $error';
  }

  @override
  String get pluginManagerInstalling => 'Instalando pluginâ€¦';

  @override
  String get pluginManagerTypeContentResolver => 'Resolvedor de conteÃºdo';

  @override
  String get pluginManagerTypeChartProvider => 'Provedor de paradas';

  @override
  String get pluginManagerTypeLyricsProvider => 'Provedor de letras';

  @override
  String get pluginManagerTypeSuggestionProvider => 'SugestÃµes de busca';

  @override
  String get pluginManagerTypeContentImporter => 'Importador de conteÃºdo';

  @override
  String get pluginManagerDeleteTitle => 'Excluir plugin?';

  @override
  String pluginManagerDeleteMessage(String name) {
    return 'Excluir â€œ$nameâ€? Os arquivos do plugin serÃ£o removidos permanentemente.';
  }

  @override
  String get pluginManagerDeleteAction => 'Excluir';

  @override
  String get pluginManagerCancel => 'Cancelar';

  @override
  String get pluginManagerEnablePlugin => 'Ativar plugin';

  @override
  String get pluginManagerUnloadPlugin => 'Desativar plugin';

  @override
  String get pluginManagerDeleting => 'Excluindoâ€¦';

  @override
  String get pluginManagerApiKeysTitle => 'Chaves de API';

  @override
  String get pluginManagerApiKeysSaved => 'Chaves de API salvas';

  @override
  String get pluginManagerSave => 'Salvar';

  @override
  String get pluginManagerDetailVersion => 'VersÃ£o';

  @override
  String get pluginManagerDetailType => 'Tipo';

  @override
  String get pluginManagerDetailPublisher => 'Publicador';

  @override
  String get pluginManagerDetailLastUpdated => 'Ãšltima atualizaÃ§Ã£o';

  @override
  String get pluginManagerDetailCreated => 'CriaÃ§Ã£o';

  @override
  String get pluginManagerDetailHomepage => 'Site';

  @override
  String get pluginManagerDeleteStorageTitle => 'Excluir dados do plugin?';

  @override
  String pluginManagerDeleteStorageMessage(String name) {
    return 'Remover tambÃ©m as chaves de API e as configuraÃ§Ãµes salvas de â€œ$nameâ€?';
  }

  @override
  String get pluginManagerDeleteStorageKeep => 'Manter dados';

  @override
  String get pluginManagerDeleteStorageRemove => 'Excluir dados';

  @override
  String get segmentsSheetTitle => 'Trechos';

  @override
  String get segmentsSheetEmpty => 'Nenhum trecho disponÃ­vel';

  @override
  String get segmentsSheetUntitled => 'Trecho sem tÃ­tulo';

  @override
  String get smartReplaceTitle => 'Substituir por uma faixa equivalente';

  @override
  String smartReplaceSubtitle(String title) {
    return 'Escolha uma versÃ£o reproduzÃ­vel de â€œ$titleâ€ para atualizar as referÃªncias nas playlists salvas.';
  }

  @override
  String get smartReplaceClose => 'Fechar';

  @override
  String get smartReplaceNoMatch => 'Nenhuma substituiÃ§Ã£o encontrada';

  @override
  String get smartReplaceNoMatchSubtitle =>
      'Os plugins resolvedores ativos nÃ£o encontraram uma correspondÃªncia adequada.';

  @override
  String get smartReplaceBestMatch => 'Melhor correspondÃªncia';

  @override
  String get smartReplaceSearchFailed => 'Falha na busca';

  @override
  String smartReplaceApplyFailed(String error) {
    return 'NÃ£o foi possÃ­vel substituir a faixa: $error';
  }

  @override
  String smartReplaceApplied(String queue) {
    return 'Faixa substituÃ­da$queue.';
  }

  @override
  String get smartReplaceQueueUpdated => ' e fila atualizada';

  @override
  String get playerUnknownQueue => 'Desconhecido';

  @override
  String playerLiked(String title) {
    return '$title adicionada aos favoritos';
  }

  @override
  String playerUnliked(String title) {
    return '$title removida dos favoritos';
  }

  @override
  String get offlineNoDownloads => 'Nenhum download';

  @override
  String get offlineTitle => 'Offline';

  @override
  String get offlineSearchHint => 'Buscar nas suas mÃºsicasâ€¦';

  @override
  String get offlineRefreshTooltip => 'Atualizar downloads';

  @override
  String get offlineCloseSearch => 'Fechar busca';

  @override
  String get offlineSearchTooltip => 'Buscar';

  @override
  String get offlineOpenFailed =>
      'NÃ£o foi possÃ­vel abrir esta faixa offline. Tente atualizar os downloads.';

  @override
  String get offlinePlayFailed =>
      'NÃ£o foi possÃ­vel reproduzir esta mÃºsica offline. Tente novamente.';

  @override
  String albumViewTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faixas',
      one: '$count faixa',
    );
    return '$_temp0';
  }

  @override
  String get albumViewLoadFailed => 'NÃ£o foi possÃ­vel carregar o Ã¡lbum';

  @override
  String get aboutCraftingSubtitle => 'Desenvolvido para a mÃºsica.';

  @override
  String get aboutFollowGitHub => 'Seguir no GitHub';

  @override
  String get aboutSendInquiry => 'Enviar contato comercial';

  @override
  String get aboutCreativeHighlights => 'AtualizaÃ§Ãµes e projetos';

  @override
  String get aboutTipQuote =>
      'Gostou do Viberrr? VocÃª pode apoiar o desenvolvimento.';

  @override
  String get aboutTipButton => 'Apoiar o projeto';

  @override
  String get aboutTipDesc => 'Sua contribuiÃ§Ã£o ajuda a melhorar o Viberrr.';

  @override
  String get aboutGitHub => 'GitHub';

  @override
  String get songInfoSectionDetails => 'Detalhes da mÃºsica';

  @override
  String get songInfoSectionTechnical => 'InformaÃ§Ãµes tÃ©cnicas';

  @override
  String get songInfoSectionActions => 'AÃ§Ãµes';

  @override
  String get songInfoLabelTitle => 'TÃ­tulo';

  @override
  String get songInfoLabelArtist => 'Artista';

  @override
  String get songInfoLabelAlbum => 'Ãlbum';

  @override
  String get songInfoLabelDuration => 'DuraÃ§Ã£o';

  @override
  String get songInfoLabelSource => 'Fonte';

  @override
  String get songInfoLabelMediaId => 'ID da mÃ­dia';

  @override
  String get songInfoLabelPluginId => 'ID do plugin';

  @override
  String get songInfoCopyId => 'Copiar ID';

  @override
  String get songInfoCopyLink => 'Copiar link';

  @override
  String get songInfoOpenBrowser => 'Abrir no navegador';

  @override
  String get songInfoIdCopied => 'ID da mÃ­dia copiado';

  @override
  String get songInfoLinkCopied => 'Link copiado';

  @override
  String get songInfoNoLink => 'Nenhum link disponÃ­vel';

  @override
  String get songInfoOpenFailed => 'NÃ£o foi possÃ­vel abrir o link';

  @override
  String get songInfoUpdateMetadata => 'Atualizar metadados';

  @override
  String get songInfoMetadataUpdated => 'Metadados atualizados';

  @override
  String get songInfoMetadataUpdateFailed =>
      'NÃ£o foi possÃ­vel atualizar os metadados';

  @override
  String get songInfoMetadataUnavailable =>
      'A atualizaÃ§Ã£o de metadados nÃ£o estÃ¡ disponÃ­vel para esta fonte';

  @override
  String get songInfoSearchTitle => 'Buscar esta mÃºsica no Viberrr';

  @override
  String get songInfoSearchArtist => 'Buscar este artista no Viberrr';

  @override
  String get songInfoSearchAlbum => 'Buscar este Ã¡lbum no Viberrr';

  @override
  String get eqTitle => 'Equalizador';

  @override
  String get chartNoItems => 'Esta parada estÃ¡ vazia';

  @override
  String get chartLoadFailed => 'NÃ£o foi possÃ­vel carregar a parada';

  @override
  String get chartPlay => 'Reproduzir';

  @override
  String get chartResolving => 'Buscando correspondÃªncia';

  @override
  String get chartReady => 'Pronto';

  @override
  String get chartAddToPlaylist => 'Adicionar Ã  playlist';

  @override
  String get chartNoResolver =>
      'Nenhum resolvedor de conteÃºdo ativo. Instale um plugin para reproduzir.';

  @override
  String get chartResolveFailed =>
      'NÃ£o foi possÃ­vel encontrar uma correspondÃªncia. Abrindo a buscaâ€¦';

  @override
  String get chartNoResolverAdd => 'Nenhum resolvedor de conteÃºdo ativo.';

  @override
  String get chartNoMatch =>
      'Nenhuma correspondÃªncia encontrada. Tente buscar manualmente.';

  @override
  String get chartStatPeak => 'Melhor posiÃ§Ã£o';

  @override
  String get chartStatWeeks => 'Semanas';

  @override
  String get chartStatChange => 'VariaÃ§Ã£o';

  @override
  String menuSharePreparing(String title) {
    return 'Preparando $title para compartilhar.';
  }

  @override
  String get menuOpenLinkFailed => 'NÃ£o foi possÃ­vel abrir o link';

  @override
  String get localMusicFolders => 'Pastas de mÃºsicas';

  @override
  String get localMusicRemoveFolder => 'Remover pasta';

  @override
  String get localMusicCloseSearch => 'Fechar busca';

  @override
  String get localMusicOpenSearch => 'Buscar';

  @override
  String get localMusicNoMusicFound =>
      'Nenhuma mÃºsica encontrada no dispositivo';

  @override
  String get localMusicNoSearchResults => 'Nenhuma faixa corresponde Ã  busca.';

  @override
  String localMusicTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faixas',
      one: '$count faixa',
    );
    return '$_temp0';
  }

  @override
  String get importSongsTitle => 'Importar mÃºsicas';

  @override
  String get importNoPluginsLoaded =>
      'Nenhum plugin importador de conteÃºdo ativo.\nInstale um para importar playlists de outros serviÃ§os.';

  @override
  String get importViberrrFiles => 'Importar arquivos do Viberrr';

  @override
  String get importM3UFiles => 'Importar playlist M3U';

  @override
  String get importM3UNameDialogTitle => 'Nome da playlist';

  @override
  String get importM3UNameHint => 'Digite um nome para esta playlist';

  @override
  String get importM3UNoTracks =>
      'Nenhuma faixa vÃ¡lida encontrada no arquivo M3U.';

  @override
  String get importNoteTitle => 'ObservaÃ§Ã£o';

  @override
  String get importNoteMessage =>
      'SÃ³ Ã© possÃ­vel importar arquivos criados pelo Viberrr.\nArquivos de outras fontes nÃ£o funcionarÃ£o. Continuar mesmo assim?';

  @override
  String get importTitle => 'Importar';

  @override
  String get importCheckingUrl => 'Verificando linkâ€¦';

  @override
  String get importFetchingTracks => 'Buscando faixasâ€¦';

  @override
  String get importSavingToLibrary => 'Salvando na bibliotecaâ€¦';

  @override
  String get importPasteUrlHint =>
      'Cole o link de uma playlist ou de um Ã¡lbum para importar';

  @override
  String get importAction => 'Importar';

  @override
  String importTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count faixas',
      one: '$count faixa',
    );
    return '$_temp0';
  }

  @override
  String importResolvingProgress(int done, int total) {
    return 'Buscando correspondÃªncias: $done / $total';
  }

  @override
  String importSaveTracks(int count) {
    return 'Salvar faixas ($count)';
  }

  @override
  String importTracksSaved(int count) {
    return 'Faixas salvas: $count';
  }

  @override
  String get importDone => 'ConcluÃ­do';

  @override
  String get importMore => 'Importar mais';

  @override
  String get importUnknownError => 'Erro desconhecido';

  @override
  String get importTryAgain => 'Tentar novamente';

  @override
  String get importSkipTrack => 'Pular esta faixa';

  @override
  String get importMatchOptions => 'OpÃ§Ãµes de correspondÃªncia';

  @override
  String get importSkipped => 'Ignorada';

  @override
  String get importReorderTip =>
      'Pressione uma playlist por alguns instantes para reordenar';

  @override
  String get importErrorCannotHandleUrl =>
      'Este plugin nÃ£o Ã© compatÃ­vel com o link informado.';

  @override
  String get importErrorUnexpectedResponse => 'Resposta inesperada do plugin.';

  @override
  String importErrorFailedToCheck(String error) {
    return 'NÃ£o foi possÃ­vel verificar o link: $error';
  }

  @override
  String importErrorFailedToFetchInfo(String error) {
    return 'NÃ£o foi possÃ­vel obter os dados da coleÃ§Ã£o: $error';
  }

  @override
  String importErrorFailedToFetchTracks(String error) {
    return 'NÃ£o foi possÃ­vel obter as faixas: $error';
  }

  @override
  String importErrorFailedToSave(String error) {
    return 'NÃ£o foi possÃ­vel salvar a playlist: $error';
  }

  @override
  String get playlistPinToTop => 'Fixar no topo';

  @override
  String get playlistUnpin => 'Desafixar';

  @override
  String get snackbarInvalidFileFormat => 'Formato de arquivo invÃ¡lido';

  @override
  String get snackbarProcessingFile => 'Processando arquivoâ€¦';

  @override
  String get pluginManagerTabInstalled => 'Instalados';

  @override
  String get pluginManagerTabStore => 'Loja de plugins';

  @override
  String get pluginManagerSelectPackage => 'Selecionar pacote de plugin (.bex)';

  @override
  String get pluginManagerOutdatedManifest =>
      'O plugin usa uma versÃ£o antiga do manifesto. Alguns recursos podem nÃ£o funcionar. Considere atualizÃ¡-lo.';

  @override
  String get pluginManagerStatusActive => 'Ativo';

  @override
  String get pluginManagerStatusInactive => 'Inativo';

  @override
  String get pluginRepositoryAddTitle => 'Adicionar repositÃ³rio';

  @override
  String get pluginRepositoryAddSubtitle =>
      'Insira o link de um arquivo JSON de repositÃ³rio de plugins vÃ¡lido.';

  @override
  String get pluginRepositoryAddAction => 'Adicionar repositÃ³rio';

  @override
  String get pluginRepositoryTitle => 'RepositÃ³rios de plugins';

  @override
  String get pluginRepositorySubtitle =>
      'Adicione uma fonte JSON para explorar plugins disponÃ­veis online.';

  @override
  String get pluginRepositoryEmpty => 'Nenhum repositÃ³rio adicionado.';

  @override
  String get pluginRepositoryUnknownUpdate => 'AtualizaÃ§Ã£o desconhecida';

  @override
  String get pluginRepositoryNoDescription => 'Nenhuma descriÃ§Ã£o disponÃ­vel.';

  @override
  String get pluginRepositoryUrlCopied => 'Link do repositÃ³rio copiado';

  @override
  String pluginRepositoryPluginsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plugins',
      one: '$count plugin',
    );
    return '$_temp0';
  }

  @override
  String pluginRepositoryUpdatedOn(String date) {
    return 'Atualizado em $date';
  }

  @override
  String pluginRepositoryAvailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plugins disponÃ­veis',
      one: '$count plugin disponÃ­vel',
    );
    return '$_temp0';
  }

  @override
  String get pluginRepositoryOutdatedManifest =>
      'Manifesto desatualizado. Alguns recursos podem nÃ£o funcionar.';

  @override
  String get pluginRepositoryUnknownPublisher => 'Publicador desconhecido';

  @override
  String get pluginRepositoryActionRetry => 'Tentar novamente';

  @override
  String get pluginRepositoryActionOutdated => 'Desatualizado';

  @override
  String get pluginRepositoryActionInstalled => 'Instalado';

  @override
  String get pluginRepositoryActionInstall => 'Instalar';

  @override
  String get pluginRepositoryActionUnavailable => 'IndisponÃ­vel';

  @override
  String get pluginRepositoryInstallFailed => 'Falha na instalaÃ§Ã£o.';

  @override
  String pluginRepositoryDownloadFailed(String name) {
    return 'NÃ£o foi possÃ­vel baixar $name.';
  }

  @override
  String get pluginRepositoryErrorLoad =>
      'NÃ£o foi possÃ­vel carregar os repositÃ³rios.';

  @override
  String get pluginRepositoryErrorInvalid =>
      'Link ou arquivo de repositÃ³rio invÃ¡lido.';

  @override
  String get pluginRepositoryErrorRemove =>
      'NÃ£o foi possÃ­vel remover o repositÃ³rio.';

  @override
  String smartReplaceAppliedPlaylistsSummary(int count, String queue) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faixa substituÃ­da em $count playlists$queue.',
      one: 'Faixa substituÃ­da em $count playlist$queue.',
    );
    return '$_temp0';
  }

  @override
  String get lyricsSearchFieldLabel => 'Buscar letrasâ€¦';

  @override
  String get lyricsSearchEmptyPrompt =>
      'Digite o nome de uma mÃºsica ou de um artista para encontrar letras.';

  @override
  String lyricsSearchNoResults(String query) {
    return 'Nenhuma letra encontrada para â€œ$queryâ€';
  }

  @override
  String get lyricsSearchApplied => 'Letra aplicada';

  @override
  String get lyricsSearchFetchFailed => 'NÃ£o foi possÃ­vel obter a letra';

  @override
  String get lyricsSearchPreview => 'PrÃ©via';

  @override
  String get lyricsSearchPreviewTooltip => 'Ver prÃ©via da letra';

  @override
  String get lyricsSearchSynced => 'Sincronizada';

  @override
  String get lyricsSearchPreviewLoadFailed =>
      'NÃ£o foi possÃ­vel carregar a letra.';

  @override
  String get lyricsSearchApplyAction => 'Aplicar letra';

  @override
  String get lyricsSettingsSearchTitle => 'Buscar outra letra';

  @override
  String get lyricsSettingsSearchSubtitle => 'Encontre outras versÃµes online';

  @override
  String get lyricsSettingsSyncTitle => 'Ajustar sincronizaÃ§Ã£o';

  @override
  String get lyricsSettingsSyncSubtitle =>
      'Ajuste letras que aparecem antes ou depois do Ã¡udio';

  @override
  String get lyricsSettingsSaveTitle => 'Salvar offline';

  @override
  String get lyricsSettingsSaveSubtitle => 'Armazene esta letra no dispositivo';

  @override
  String get lyricsSettingsDeleteTitle => 'Excluir letra salva';

  @override
  String get lyricsSettingsDeleteSubtitle =>
      'Remova a letra armazenada offline';

  @override
  String get lyricsSyncTapToReset => 'Toque para redefinir';

  @override
  String get upNextTitle => 'A seguir';

  @override
  String upNextItemsInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens na fila',
      one: '$count item na fila',
    );
    return '$_temp0';
  }

  @override
  String get tooltipCopyToClipboard => 'Copiar';

  @override
  String get snackbarCopiedToClipboard => 'Copiado';

  @override
  String get tooltipSongInfo => 'InformaÃ§Ãµes da mÃºsica';

  @override
  String get snackbarCannotDeletePlayingSong =>
      'NÃ£o Ã© possÃ­vel excluir a mÃºsica em reproduÃ§Ã£o';

  @override
  String get playerLoopOff => 'Desativado';

  @override
  String get playerLoopOne => 'Repetir uma';

  @override
  String get playerLoopAll => 'Repetir tudo';

  @override
  String get snackbarOpeningAlbumPage => 'Abrindo a pÃ¡gina original do Ã¡lbum.';

  @override
  String updateAvailableBody(String ver, String build) {
    return 'Uma nova versÃ£o do Viberrr estÃ¡ disponÃ­vel.\n\nVersÃ£o: $ver+$build';
  }

  @override
  String pluginSnackbarInstalled(String id) {
    return 'Plugin â€œ$idâ€ instalado';
  }

  @override
  String pluginSnackbarDeleted(String id) {
    return 'Plugin â€œ$idâ€ excluÃ­do';
  }

  @override
  String get pluginBootstrapTitle => 'Configurando o Viberrr';

  @override
  String pluginBootstrapProgress(int percent) {
    return 'Configurando o novo mecanismo de pluginsâ€¦ $percent%';
  }

  @override
  String get pluginBootstrapHint => 'Isso sÃ³ precisa ser feito uma vez.';

  @override
  String get backupSave => 'Salvar backup em JSON';

  @override
  String get backupShare => 'Compartilhar backup JSON';

  @override
  String get backupPortableDetails =>
      'Inclui playlists, favoritos, coleÃ§Ãµes salvas, histÃ³ricos e preferÃªncias transferÃ­veis. NÃ£o inclui arquivos de Ã¡udio, contas nem pastas do dispositivo.';

  @override
  String get backupHistories => 'HistÃ³ricos de reproduÃ§Ã£o e busca';

  @override
  String get backupPreferences => 'PreferÃªncias transferÃ­veis';

  @override
  String get backupNewCopy => 'Importar como novas playlists';

  @override
  String get backupMerge => 'Mesclar com os dados existentes';

  @override
  String get backupReplace => 'Substituir seÃ§Ãµes selecionadas';

  @override
  String get backupMergeDetails =>
      'As faixas, os metadados e as preferÃªncias existentes sÃ£o preservados. As faixas ausentes sÃ£o adicionadas ao final, na ordem do arquivo. Os favoritos sÃ£o mesclados.';

  @override
  String get backupReplaceWarning =>
      'As seÃ§Ãµes selecionadas serÃ£o substituÃ­das. Se a biblioteca estiver selecionada, as playlists e os favoritos existentes tambÃ©m serÃ£o substituÃ­dos. As seÃ§Ãµes nÃ£o selecionadas e os arquivos do dispositivo serÃ£o preservados. Uma cÃ³pia de recuperaÃ§Ã£o privada serÃ¡ criada antes da operaÃ§Ã£o.';

  @override
  String get backupAutoDetails =>
      'MantÃ©m sete cÃ³pias de recuperaÃ§Ã£o privadas. A verificaÃ§Ã£o ocorre ao abrir o aplicativo, com no mÃ¡ximo uma cÃ³pia a cada 24 horas. Essas cÃ³pias sÃ£o removidas ao desinstalar o aplicativo.';

  @override
  String get backupLocationDetails =>
      'Escolha um destino ao salvar o backup. As cÃ³pias de recuperaÃ§Ã£o privadas ficam dentro do aplicativo.';

  @override
  String get backupResetDetails =>
      'Redefine todos os dados do banco de dados na prÃ³xima inicializaÃ§Ã£o. Os arquivos de Ã¡udio baixados e os arquivos de plugins instalados permanecem no dispositivo. Uma cÃ³pia de recuperaÃ§Ã£o privada Ã© criada antes da operaÃ§Ã£o.';

  @override
  String get backupResetPending =>
      'RedefiniÃ§Ã£o agendada. Feche e abra o Viberrr novamente para concluir.';

  @override
  String backupPreviewCounts(int playlists, int tracks) {
    return 'Playlists: $playlists Â· Faixas: $tracks';
  }

  @override
  String backupImportResult(
      int playlists, int tracks, int history, int settings) {
    return 'ImportaÃ§Ã£o concluÃ­da. Playlists criadas: $playlists; entradas de faixas adicionadas: $tracks; registros de histÃ³rico adicionados: $history; preferÃªncias aplicadas: $settings.';
  }

  @override
  String get backupRefreshFailed =>
      'Os dados foram importados. Feche e abra o Viberrr novamente para atualizar todas as preferÃªncias.';

  @override
  String get backupRecoveryCopies => 'CÃ³pias de recuperaÃ§Ã£o';

  @override
  String get backupNoRecoveryCopies => 'Nenhuma cÃ³pia de recuperaÃ§Ã£o ainda.';

  @override
  String get backupRecoveryAutomatic => 'Backup automÃ¡tico';

  @override
  String get backupRecoveryBeforeImport => 'Antes de uma importaÃ§Ã£o';

  @override
  String get backupRecoveryBeforeReset => 'Antes de uma redefiniÃ§Ã£o';

  @override
  String get backupCancelReset => 'Cancelar redefiniÃ§Ã£o';

  @override
  String get libraryRecoveryTitle => 'Recuperar biblioteca ausente';

  @override
  String get libraryRecoverySubtitle =>
      'Busque playlists e registros de downloads preservados de versÃµes anteriores.';

  @override
  String get libraryRecoveryChooseSource =>
      'Escolha um banco de dados preservado para analisar. Sua biblioteca atual e os arquivos originais serÃ£o mantidos.';

  @override
  String get libraryRecoveryNoSources =>
      'Nenhum banco de dados preservado foi encontrado. Os arquivos de Ã¡udio, por si sÃ³, nÃ£o permitem recuperar as playlists Ã s quais pertenciam.';

  @override
  String libraryRecoverySummary(
      int tracks, int playlists, int downloads, int unavailable) {
    return 'Foram encontradas $tracks faixas, $playlists playlists e $downloads registros de downloads. Arquivos indisponÃ­veis no momento: $unavailable; seus registros serÃ£o preservados.';
  }

  @override
  String libraryRecoveryWarnings(int broken) {
    return 'ReferÃªncias de playlists danificadas que nÃ£o puderam ser reconstruÃ­das desta cÃ³pia: $broken.';
  }

  @override
  String get libraryRecoveryMergeDetails =>
      'A recuperaÃ§Ã£o adiciona faixas, entradas de playlists e registros de downloads ausentes. As playlists, as associaÃ§Ãµes de arquivos e as configuraÃ§Ãµes existentes sÃ£o preservadas. Uma cÃ³pia de recuperaÃ§Ã£o Ã© criada primeiro. Repita com outra cÃ³pia preservada se ela contiver mais dados da sua biblioteca.';

  @override
  String get libraryRecoveryMerge => 'Mesclar biblioteca recuperada';

  @override
  String libraryRecoveryComplete(int entries, int downloads) {
    return 'RecuperaÃ§Ã£o concluÃ­da. Entradas de playlists adicionadas: $entries; registros de downloads adicionados: $downloads.';
  }

  @override
  String get backupStartupFailed => 'NÃ£o foi possÃ­vel iniciar o Viberrr';

  @override
  String get backupStartupFailedDetails =>
      'A inicializaÃ§Ã£o foi interrompida sem reparar ou substituir seu banco de dados automaticamente. Feche o aplicativo e tente novamente. Preserve os dados do aplicativo ao relatar este erro.';

  @override
  String get lyricsTitle => 'Letra';

  @override
  String get lyricsEnterFullscreen => 'Letra em tela cheia';

  @override
  String get lyricsExitFullscreen => 'Sair da tela cheia';

  @override
  String get lyricsFollowPlayback => 'Acompanhar reproduÃ§Ã£o';

  @override
  String get lyricsTimingEarlier => 'Mostrar antes';

  @override
  String get lyricsTimingLater => 'Mostrar depois';

  @override
  String get lyricsTimingSave => 'Salvar sincronizaÃ§Ã£o';

  @override
  String get lyricsSaved => 'Letra salva.';

  @override
  String get lyricsSaveFailed =>
      'NÃ£o foi possÃ­vel salvar a letra. Tente novamente.';

  @override
  String get lyricsDeleteFailed =>
      'NÃ£o foi possÃ­vel excluir a letra salva. Tente novamente.';

  @override
  String get artistTopSongs => 'MÃºsicas populares';

  @override
  String get artistLoadFailed => 'NÃ£o foi possÃ­vel carregar o artista';

  @override
  String get artistNoTopSongs => 'Nenhuma mÃºsica popular disponÃ­vel';

  @override
  String get artistNoAlbums => 'Nenhum Ã¡lbum disponÃ­vel';

  @override
  String get snackbarOpeningArtistPage =>
      'Abrindo a pÃ¡gina original do artista.';

  @override
  String get snackbarOpeningPlaylistPage =>
      'Abrindo a pÃ¡gina original da playlist.';

  @override
  String get playlistSaveOrderFailed =>
      'NÃ£o foi possÃ­vel salvar a ordem da playlist. Tente novamente.';

  @override
  String get playlistReorderTracksHint =>
      'Segure e arraste a alÃ§a para reordenar as faixas';

  @override
  String get playlistTrackCountLabel => 'NÃºmero de faixas';

  @override
  String get playlistDescription => 'DescriÃ§Ã£o';

  @override
  String get playlistOriginalUrl => 'Link original';

  @override
  String get searchSearching => 'Buscandoâ€¦';

  @override
  String get searchSuggestions => 'SugestÃµes';

  @override
  String get searchTopResults => 'Principais resultados';

  @override
  String get changelogEmpty => 'Nenhuma informaÃ§Ã£o de alteraÃ§Ãµes disponÃ­vel.';

  @override
  String get changelogTitle => 'Novidades';

  @override
  String get changelogLatest => 'Mais recente';

  @override
  String get changelogNext => 'PrÃ³xima versÃ£o';

  @override
  String changelogVersion(String version) {
    return 'VersÃ£o $version';
  }

  @override
  String get pluginBootstrapIncomplete => 'ConfiguraÃ§Ã£o incompleta';

  @override
  String get pluginBootstrapRetryBody =>
      'NÃ£o foi possÃ­vel instalar alguns plugins agora. Tente novamente para concluir a configuraÃ§Ã£o.';

  @override
  String get pluginBootstrapInternetTitle =>
      'ConexÃ£o com a internet necessÃ¡ria';

  @override
  String get pluginBootstrapInternetBody =>
      'O Viberrr precisa de uma conexÃ£o com a internet uma vez para detectar seu paÃ­s e configurar o mecanismo de plugins.';

  @override
  String get buttonExit => 'Sair';

  @override
  String get eqSource => 'Fonte do equalizador';

  @override
  String get eqBuiltin => 'Equalizador do aplicativo';

  @override
  String get eqBuiltinSubtitle => 'Equalizador de 10 bandas';

  @override
  String get eqDevice => 'Equalizador do dispositivo';

  @override
  String get eqDeviceSubtitle => 'Sistema / Dolby Atmos';

  @override
  String get eqDeviceHint =>
      'O equalizador do aplicativo estÃ¡ desativado. Configure o equalizador do dispositivo nas configuraÃ§Ãµes de som do aparelho.';

  @override
  String get eqPresets => 'PredefiniÃ§Ãµes';

  @override
  String get eqCustomCurve => 'Curva personalizada';

  @override
  String get shortcutMuted => 'Sem som';

  @override
  String get shortcutUnmuted => 'Som ativado';

  @override
  String get shortcutShuffleOn => 'AleatÃ³rio ativado';

  @override
  String get shortcutShuffleOff => 'AleatÃ³rio desativado';

  @override
  String get shortcutRepeatOff => 'RepetiÃ§Ã£o desativada';

  @override
  String get shortcutLiked => 'Adicionada aos favoritos';

  @override
  String get shortcutUnliked => 'Removida dos favoritos';

  @override
  String downloadFolderSelectFailed(String error) {
    return 'NÃ£o foi possÃ­vel selecionar a pasta de downloads: $error';
  }

  @override
  String get aboutVersionUnavailable => 'VersÃ£o indisponÃ­vel';

  @override
  String get backupNewCopyDetails =>
      'Cria playlists separadas e mescla os favoritos. As playlists existentes sÃ£o preservadas. Os histÃ³ricos e as preferÃªncias selecionados tambÃ©m sÃ£o importados.';

  @override
  String get changelogCurrent => 'Atual';

  @override
  String get backupLibrary =>
      'Biblioteca (playlists, favoritos e coleÃ§Ãµes salvas)';

  @override
  String get eqPresetFlat => 'Neutro';

  @override
  String get eqPresetAcoustic => 'AcÃºstico';

  @override
  String get eqPresetBassBoost => 'ReforÃ§o de graves';

  @override
  String get eqPresetBassReducer => 'ReduÃ§Ã£o de graves';

  @override
  String get eqPresetClassical => 'ClÃ¡ssica';

  @override
  String get eqPresetDance => 'Dance';

  @override
  String get eqPresetDeep => 'Profundo';

  @override
  String get eqPresetEDM => 'EDM';

  @override
  String get eqPresetElectronic => 'EletrÃ´nica';

  @override
  String get eqPresetHipHop => 'Hip-hop';

  @override
  String get eqPresetJazz => 'Jazz';

  @override
  String get eqPresetLatin => 'Latina';

  @override
  String get eqPresetLive => 'Ao vivo';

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
  String get eqPresetSmallSpeakers => 'Caixas de som pequenas';

  @override
  String get eqPresetSpokenWord => 'Voz falada';

  @override
  String get eqPresetTrebleBoost => 'ReforÃ§o de agudos';

  @override
  String get eqPresetTrebleReducer => 'ReduÃ§Ã£o de agudos';

  @override
  String get eqPresetVocalBooster => 'ReforÃ§o de voz';

  @override
  String get eqPresetCustom => 'Personalizado';

  @override
  String get lastfmStatusSection => 'Estado do scrobbling';

  @override
  String get lastfmStatusSynced => 'Tudo em dia';

  @override
  String get lastfmStatusSending => 'A enviarâ€¦';

  @override
  String lastfmStatusQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scrobbles em espera',
      one: '1 scrobble em espera',
    );
    return '$_temp0';
  }

  @override
  String get lastfmStatusRetrying => 'Sem ligaÃ§Ã£o Â· nova tentativa em breve';

  @override
  String get lastfmStatusAuthPaused => 'Em pausa Â· inicie sessÃ£o novamente';

  @override
  String get lastfmStatusOff => 'O scrobbling estÃ¡ desativado';

  @override
  String get lastfmStatQueued => 'Em fila';

  @override
  String get lastfmStatLastSent => 'Ãšltimo envio';

  @override
  String get lastfmNever => 'Nunca';

  @override
  String get lastfmJustNow => 'Agora mesmo';

  @override
  String lastfmMinutesAgo(int n) {
    return 'hÃ¡ $n min';
  }

  @override
  String lastfmHoursAgo(int n) {
    return 'hÃ¡ $n h';
  }

  @override
  String lastfmDaysAgo(int n) {
    return 'hÃ¡ $n d';
  }

  @override
  String get lastfmLastTrack => 'Ãšltimo scrobble';

  @override
  String get lastfmErrorNetwork =>
      'NÃ£o foi possÃ­vel contactar o Last.fm. Os seus scrobbles estÃ£o seguros e serÃ£o enviados automaticamente.';

  @override
  String get lastfmErrorAuth =>
      'A sua sessÃ£o do Last.fm jÃ¡ nÃ£o Ã© vÃ¡lida. Remova as chaves e autentique-se novamente.';

  @override
  String lastfmErrorRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'O Last.fm rejeitou $count scrobbles e foram descartados.',
      one: 'O Last.fm rejeitou 1 scrobble e foi descartado.',
    );
    return '$_temp0';
  }

  @override
  String get lastfmSyncNow => 'Sincronizar agora';

  @override
  String get lastfmClearQueue => 'Limpar fila';

  @override
  String get lastfmQueueCleared => 'Fila de scrobbles limpa';

  @override
  String get settingsDiscord => 'Discord';

  @override
  String get settingsDiscordSubtitle =>
      'Rich Presence: mostre o que vocÃª estÃ¡ ouvindo.';

  @override
  String get discordTitle => 'Discord';

  @override
  String get discordEnable => 'Mostrar no Discord';

  @override
  String get discordEnableSubtitle =>
      'Compartilhe a mÃºsica atual no seu perfil do Discord.';

  @override
  String get discordStatusIdle => 'Pronto para compartilhar';

  @override
  String get discordStatusConnecting => 'Conectando ao Discordâ€¦';

  @override
  String discordStatusConnected(String name) {
    return 'Conectado como $name';
  }

  @override
  String get discordStatusConnectedNoUser => 'Conectado ao Discord';

  @override
  String get discordStatusNotFound => 'O Discord nÃ£o estÃ¡ aberto';

  @override
  String get discordStatusError => 'O Discord recusou a conexÃ£o';

  @override
  String get discordReconnect => 'Reconectar';

  @override
  String get discordSectionPreview => 'PrÃ©via';

  @override
  String get discordSectionCard => 'AparÃªncia';

  @override
  String get discordSectionPrivacy => 'Privacidade';

  @override
  String get discordPreviewEmpty => 'Toque uma mÃºsica para ver seu cartÃ£o.';

  @override
  String get discordKindListening => 'Ouvindo Viberrr';

  @override
  String get discordWhenPaused => 'Ao pausar';

  @override
  String get discordPausedKeep => 'Continuar mostrando';

  @override
  String get discordPausedHideLater => 'Ocultar apÃ³s 5 minutos';

  @override
  String get discordPausedHide => 'Ocultar na hora';

  @override
  String get discordShowArtwork => 'Capa do Ã¡lbum';

  @override
  String get discordShowArtworkSubtitle => 'Capa com selo de tocar ou pausar.';

  @override
  String get discordShowProgress => 'Barra de tempo';

  @override
  String get discordShowProgressSubtitle =>
      'Barra de progresso ao vivo que acompanha os avanÃ§os.';

  @override
  String get discordShowLinks => 'Links clicÃ¡veis';

  @override
  String get discordShowLinksSubtitle =>
      'MÃºsica, artista e Ã¡lbum abrem suas pÃ¡ginas.';

  @override
  String get discordShareLocal => 'Compartilhar arquivos locais';

  @override
  String get discordShareLocalSubtitle =>
      'TambÃ©m publica mÃºsicas da sua biblioteca local.';

  @override
  String get discordFooter =>
      'O app do Discord para desktop precisa estar aberto neste computador. As mudanÃ§as valem na hora; o Discord aceita cerca de uma atualizaÃ§Ã£o a cada 4 segundos.';

  @override
  String discordStatusRetry(int seconds) {
    return 'Tentando de novo em $seconds s';
  }

  @override
  String get discordStatusIdleDetail =>
      'Conecta sozinho quando a mÃºsica tocar.';

  @override
  String get discordPausedKeepSubtitle =>
      'Mostra um selo de pausa sem a barra de tempo.';

  @override
  String get discordPausedHideLaterSubtitle =>
      'Pausas curtas mantÃªm o cartÃ£o; longas o removem.';

  @override
  String get discordPausedHideSubtitle => 'Some assim que vocÃª pausa.';

  @override
  String get discordPreviewCaption => 'Como seus amigos veem vocÃª no Discord.';

  @override
  String get discordStatusText => 'Texto de status';

  @override
  String get discordStatusTextSubtitle =>
      'O que os amigos veem ao lado do seu nome.';

  @override
  String get discordStatusTextApp => 'Nome do app';

  @override
  String get discordStatusTextArtist => 'Artista';

  @override
  String get discordStatusTextSong => 'TÃ­tulo da mÃºsica';

  @override
  String get libraryReorderHint => 'Arraste para reordenar';

  @override
  String get libraryReorderHintPinned =>
      'Arraste para reordenar. Itens fixados ficam no topo.';

  @override
  String get tooltipRemoveFromQueue => 'Remover da fila';

  @override
  String get windowMinimize => 'Minimizar';

  @override
  String get windowMaximize => 'Maximizar';

  @override
  String get windowRestore => 'Restaurar';

  @override
  String get windowClose => 'Fechar';

  @override
  String get settingsWindow => 'Janela e bandeja';

  @override
  String get settingsWindowSubtitle =>
      'BotÃ£o fechar, Ã­cone da bandeja e reproduÃ§Ã£o em segundo plano';

  @override
  String get windowCloseSection => 'Ao fechar a janela';

  @override
  String get windowCloseTray => 'Continuar tocando na bandeja do sistema';

  @override
  String get windowCloseTrayMac => 'Continuar tocando na barra de menus';

  @override
  String get windowCloseTraySubtitle =>
      'Oculta a janela e a mÃºsica continua. Usa o mÃ­nimo de recursos.';

  @override
  String get windowCloseMinimize => 'Minimizar a janela';

  @override
  String get windowCloseMinimizeSubtitle =>
      'Continua tocando com a janela minimizada na barra de tarefas.';

  @override
  String get windowCloseMinimizeSubtitleMac =>
      'Continua tocando com a janela minimizada no Dock.';

  @override
  String get windowCloseQuit => 'Sair do Viberrr';

  @override
  String get windowCloseQuitSubtitle =>
      'Para a reproduÃ§Ã£o e fecha o app por completo.';

  @override
  String get windowTrayUnavailable =>
      'Nenhuma bandeja do sistema disponÃ­vel, entÃ£o fechar minimiza a janela.';

  @override
  String get windowTrayMenuSection => 'Menu da bandeja';

  @override
  String get windowTrayFootnote =>
      'Clique no Ã­cone da bandeja para voltar ao Viberrr, ou clique com o botÃ£o direito para os controles.';

  @override
  String get windowTrayFootnoteMac =>
      'Clique no Ã­cone da barra de menus para os controles ou para voltar ao Viberrr.';

  @override
  String get windowTrayFootnoteLinux =>
      'Abra o menu do Ã­cone da bandeja para os controles. No GNOME, Ã© preciso a extensÃ£o AppIndicator.';

  @override
  String get trayNothingPlaying => 'Nada tocando';

  @override
  String get trayPlay => 'Tocar';

  @override
  String get trayPause => 'Pausar';

  @override
  String get trayNext => 'PrÃ³xima';

  @override
  String get trayPrevious => 'Anterior';

  @override
  String get trayShowWindow => 'Mostrar Viberrr';

  @override
  String get trayHideWindow => 'Ocultar Viberrr';

  @override
  String get trayQuit => 'Sair do Viberrr';

  @override
  String get feedKindAnnouncement => 'Novidades';

  @override
  String get feedKindApp => 'Novo app';

  @override
  String get feedKindForm => 'Inscreva-se';

  @override
  String get feedKindNotice => 'Importante';

  @override
  String get feedKindUpdate => 'AtualizaÃ§Ã£o';

  @override
  String feedUpdateTitle(String version) {
    return 'Viberrr $version estÃ¡ disponÃ­vel';
  }

  @override
  String get feedUpdateBody => 'Veja as novidades e baixe.';

  @override
  String get feedUpdateAction => 'Ver atualizaÃ§Ã£o';

  @override
  String get feedOpen => 'Abrir';

  @override
  String get feedDismiss => 'Dispensar';

  @override
  String get feedNew => 'Novo';

  @override
  String get feedDraft => 'Rascunho';

  @override
  String get feedPreview => 'Ver rascunhos';

  @override
  String get feedEmpty => 'VocÃª estÃ¡ em dia';

  @override
  String get feedEmptySubtitle =>
      'Novidades, novos apps e atualizaÃ§Ãµes aparecerÃ£o aqui.';

  @override
  String get settingsNotifications => 'AtualizaÃ§Ãµes e novidades';

  @override
  String get settingsNotificationsSubtitle =>
      'Alertas de atualizaÃ§Ã£o, novidades e anÃºncios';

  @override
  String get feedSection => 'Novidades e anÃºncios';

  @override
  String get feedOnHome => 'Mostrar no InÃ­cio';

  @override
  String get feedOnHomeSubtitle =>
      'Um pequeno cartÃ£o para novidades e novos apps. Avisos importantes sempre aparecem.';
}
