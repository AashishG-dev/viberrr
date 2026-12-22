// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get onboardingTitle => 'Bienvenido a Viberrr';

  @override
  String get onboardingSubtitle => 'Selecciona tu idioma y regiÃ³n.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get navHome => 'Inicio';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navSearch => 'Buscar';

  @override
  String get navLocal => 'En el dispositivo';

  @override
  String get navOffline => 'Sin conexiÃ³n';

  @override
  String get playerEnjoyingFrom => 'Escuchando desde';

  @override
  String get playerPlayWithMix => 'Reproducir con mezcla automÃ¡tica';

  @override
  String get playerPlayNext => 'Reproducir a continuaciÃ³n';

  @override
  String get playerAddToQueue => 'AÃ±adir a la cola';

  @override
  String get playerAddToFavorites => 'AÃ±adir a favoritos';

  @override
  String get playerNoLyricsFound => 'No se encontraron letras';

  @override
  String get playerLyricsNoPlugin =>
      'No hay un proveedor de letras configurado. Ve a Ajustes â†’ Complementos para instalar uno.';

  @override
  String get localMusicTitle => 'En el dispositivo';

  @override
  String get localMusicGrantPermission => 'Conceder permiso';

  @override
  String get localMusicStorageAccessRequired =>
      'Acceso al almacenamiento necesario';

  @override
  String get localMusicStorageAccessDesc =>
      'Permite el acceso para buscar y reproducir los archivos de audio de tu dispositivo.';

  @override
  String get localMusicAddFolder => 'AÃ±adir carpeta de mÃºsica';

  @override
  String get localMusicScanNow => 'Escanear ahora';

  @override
  String localMusicScanFailed(String message) {
    return 'Error al escanear: $message';
  }

  @override
  String get localMusicScanning =>
      'Buscando archivos de audio en el dispositivoâ€¦';

  @override
  String get localMusicShuffle => 'Aleatorio';

  @override
  String get localMusicPlayAll => 'Reproducir todo';

  @override
  String get localMusicSearchHint => 'Buscar mÃºsica local...';

  @override
  String get localMusicRescanDevice => 'Volver a escanear dispositivo';

  @override
  String get buttonCancel => 'Cancelar';

  @override
  String get buttonDelete => 'Eliminar';

  @override
  String get buttonOk => 'Aceptar';

  @override
  String get buttonUpdate => 'Actualizar';

  @override
  String get buttonDownload => 'Descargar';

  @override
  String get buttonLater => 'MÃ¡s tarde';

  @override
  String get buttonInfo => 'InformaciÃ³n';

  @override
  String get buttonMore => 'MÃ¡s';

  @override
  String get dialogDeleteTrack => 'Eliminar pista';

  @override
  String dialogDeleteTrackMessage(String title) {
    return 'Â¿Quieres eliminar Â«$titleÂ» del dispositivo? Esta acciÃ³n no se puede deshacer.';
  }

  @override
  String get dialogDeleteTrackLinkedPlaylists =>
      'Esta pista tambiÃ©n se eliminarÃ¡ de:';

  @override
  String get dialogDontAskAgain => 'No volver a preguntar';

  @override
  String get dialogUpdateAvailable => 'ActualizaciÃ³n disponible';

  @override
  String get dialogUpdateNow => 'Actualizar ahora';

  @override
  String get dialogDownloadPlaylist => 'Descargar lista';

  @override
  String dialogDownloadPlaylistMessage(int count, String title) {
    return 'Â¿Quieres descargar las canciones de Â«$titleÂ»? Total: $count. Se aÃ±adirÃ¡n a la cola de descargas.';
  }

  @override
  String get dialogDownloadAll => 'Descargar todo';

  @override
  String get playlistEdit => 'Editar lista';

  @override
  String get playlistShareFile => 'Compartir archivo';

  @override
  String get playlistExportFile => 'Exportar archivo';

  @override
  String get playlistPlay => 'Reproducir';

  @override
  String get playlistAddToQueue => 'AÃ±adir lista a la cola';

  @override
  String get playlistShare => 'Compartir lista';

  @override
  String get playlistDelete => 'Eliminar lista';

  @override
  String get playlistEmptyState => 'AÃºn no hay canciones';

  @override
  String get playlistAvailableOffline => 'Disponible sin conexiÃ³n';

  @override
  String get playlistShuffle => 'Aleatorio';

  @override
  String get playlistNoMatchSearch => 'Ninguna lista coincide con tu bÃºsqueda';

  @override
  String get playlistCreateNew => 'Crear lista de reproducciÃ³n';

  @override
  String get playlistCreateFirstOne =>
      'AÃºn no tienes listas de reproducciÃ³n. Crea una para empezar.';

  @override
  String get addToPlaylistNoSongSelected => 'No hay canciÃ³n seleccionada';

  @override
  String get createPlaylistDialogBarrierLabel =>
      'Ventana para crear una lista de reproducciÃ³n';

  @override
  String get createPlaylistDialogNameHint => 'MÃºsica de verano';

  @override
  String get createPlaylistDialogCreate => 'Crear';

  @override
  String playlistSongCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canciones',
      one: '1 canciÃ³n',
    );
    return '$_temp0';
  }

  @override
  String playlistRemovedTrack(String title, String playlist) {
    return '$title eliminada de $playlist';
  }

  @override
  String get playlistFailedToLoad => 'Error al cargar la lista';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsPlugins => 'Complementos';

  @override
  String get settingsPluginsSubtitle =>
      'Instala, activa y gestiona complementos.';

  @override
  String get settingsDownloads => 'Descargas';

  @override
  String get settingsDownloadsSubtitle =>
      'Carpeta de descargas, calidad de audio y otras opciones';

  @override
  String get settingsLocalTracks => 'Pistas locales';

  @override
  String get settingsLocalTracksSubtitle =>
      'BÃºsqueda de archivos, carpetas y bÃºsqueda automÃ¡tica';

  @override
  String get settingsPlayer => 'Ajustes del reproductor';

  @override
  String get settingsPlayerSubtitle =>
      'Calidad de audio, reproducciÃ³n automÃ¡tica y otras opciones';

  @override
  String get settingsPluginDefaults => 'Complementos predeterminados';

  @override
  String get settingsPluginDefaultsSubtitle =>
      'Fuente de Descubrir y prioridad de las fuentes de contenido';

  @override
  String get settingsUIElements => 'Interfaz y servicios';

  @override
  String get settingsUIElementsSubtitle =>
      'Ajustes visuales, carrusel automÃ¡tico, etc.';

  @override
  String get settingsLastFM => 'Ajustes de Last.fm';

  @override
  String get settingsLastFMSubtitle =>
      'Claves API y envÃ­o del historial de reproducciÃ³n';

  @override
  String get settingsStorage => 'Almacenamiento';

  @override
  String get settingsStorageSubtitle =>
      'Copias de seguridad, cachÃ©, historial y restauraciÃ³n.';

  @override
  String get settingsLanguageCountry => 'Idioma y regiÃ³n';

  @override
  String get settingsLanguageCountrySubtitle => 'Selecciona tu idioma y paÃ­s.';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsAboutSubtitle =>
      'VersiÃ³n, desarrollador y mÃ¡s informaciÃ³n.';

  @override
  String get settingsScanning => 'BÃºsqueda de archivos';

  @override
  String get settingsMusicFolders => 'Carpetas de mÃºsica';

  @override
  String get settingsQuality => 'Calidad';

  @override
  String get settingsHistory => 'Historial';

  @override
  String get settingsBackupRestore => 'Copia de seguridad y restauraciÃ³n';

  @override
  String get settingsAutomatic => 'AutomÃ¡tico';

  @override
  String get settingsDangerZone => 'Restablecimiento de datos';

  @override
  String get settingsScrobbling => 'EnvÃ­o del historial de reproducciÃ³n';

  @override
  String get settingsAuthentication => 'AutenticaciÃ³n';

  @override
  String get settingsHomeScreen => 'Pantalla de inicio';

  @override
  String get settingsChartVisibility => 'Visibilidad de listas de Ã©xitos';

  @override
  String get dialogAddingToDownloadQueue => 'AÃ±adiendo a la cola de descarga';

  @override
  String get emptyNoInternet => 'Sin conexiÃ³n a internet';

  @override
  String get emptyNoContentPlugin =>
      'No hay fuentes de contenido activas. Activa un complemento en el gestor de complementos.';

  @override
  String get emptyRefreshingSource =>
      'Actualizando la fuente de Descubrirâ€¦ La fuente anterior ya no estÃ¡ disponible.';

  @override
  String get emptyNoTracks => 'No hay pistas disponibles';

  @override
  String get emptyNoResults => 'No se encontraron coincidencias';

  @override
  String snackbarDeletedTrack(String title) {
    return 'Se eliminÃ³ \"$title\"';
  }

  @override
  String snackbarDeleteFailed(String title) {
    return 'Error al eliminar \"$title\"';
  }

  @override
  String get snackbarAddedToNextQueue =>
      'AÃ±adido para reproducir a continuaciÃ³n';

  @override
  String get snackbarAddedToQueue => 'AÃ±adido a la cola';

  @override
  String snackbarAddedToLiked(String title) {
    return '$title aÃ±adido a favoritos';
  }

  @override
  String snackbarNowPlaying(String name) {
    return 'Reproduciendo $name';
  }

  @override
  String snackbarPlaylistAddedToQueue(String name) {
    return 'Se aÃ±adiÃ³ $name a la cola';
  }

  @override
  String get snackbarPlaylistUpdated => 'Lista de reproducciÃ³n actualizada';

  @override
  String get snackbarLinkCopied => 'Enlace copiado';

  @override
  String get snackbarCouldNotOpenLink => 'No se pudo abrir el enlace';

  @override
  String snackbarSongsAddedToQueue(int count) {
    return 'Se aÃ±adieron $count canciones a la cola de descarga';
  }

  @override
  String get searchHintExplore => 'Â¿QuÃ© quieres escuchar?';

  @override
  String get searchHintLibrary => 'Buscar en la biblioteca...';

  @override
  String get searchHintPlaylists => 'Buscar listas...';

  @override
  String get searchStartTyping => 'Empieza a escribir para buscar...';

  @override
  String get searchNoSuggestions => 'No se encontraron sugerencias';

  @override
  String get searchNoResults =>
      'No se encontraron resultados.\nPrueba con otro tÃ©rmino u otra fuente.';

  @override
  String get searchFailed => 'Error en la bÃºsqueda';

  @override
  String get searchDiscover => 'Descubre nueva mÃºsica';

  @override
  String get searchSources => 'Fuentes';

  @override
  String get searchNoPlugins => 'No hay complementos instalados';

  @override
  String get searchTracks => 'Canciones';

  @override
  String get searchAlbums => 'Ãlbumes';

  @override
  String get searchArtists => 'Artistas';

  @override
  String get searchPlaylists => 'Listas';

  @override
  String get exploreDiscover => 'Descubrir';

  @override
  String get exploreRecently => 'Escuchado recientemente';

  @override
  String get exploreLastFmPicks => 'Recomendaciones de Last.fm';

  @override
  String get exploreFailedToLoad => 'Error al cargar las secciones de inicio.';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get libraryEmptyState =>
      'Tu biblioteca estÃ¡ vacÃ­a. AÃ±ade canciones y listas de reproducciÃ³n para empezar.';

  @override
  String libraryIn(String playlistName) {
    return 'en $playlistName';
  }

  @override
  String get menuAddToPlaylist => 'AÃ±adir a lista';

  @override
  String get menuSmartReplace => 'Reemplazo inteligente';

  @override
  String get menuShare => 'Compartir';

  @override
  String get menuAvailableOffline => 'Disponible sin conexiÃ³n';

  @override
  String get menuDownload => 'Descargar';

  @override
  String get menuOpenOriginalLink => 'Abrir enlace original';

  @override
  String get menuDeleteTrack => 'Eliminar';

  @override
  String get tooltipRemoveFromLibrary => 'Quitar de la biblioteca';

  @override
  String get tooltipSaveToLibrary => 'Guardar en la biblioteca';

  @override
  String get tooltipOpenOriginalLink => 'Abrir enlace original';

  @override
  String get tooltipAvailableOffline => 'Disponible sin conexiÃ³n';

  @override
  String get tooltipMoreOptions => 'MÃ¡s opciones';

  @override
  String get appuiTitle => 'Interfaz y servicios';

  @override
  String get appuiAutoSlideCharts => 'Carrusel automÃ¡tico';

  @override
  String get appuiAutoSlideChartsSubtitle =>
      'Deslizar las listas automÃ¡ticamente en el inicio.';

  @override
  String get appuiLastFmPicksSubtitle =>
      'Muestra recomendaciones de Last.fm. Debes iniciar sesiÃ³n y reiniciar la aplicaciÃ³n.';

  @override
  String get appuiNoChartsAvailable =>
      'No hay listas de Ã©xitos disponibles. Activa un complemento de listas de Ã©xitos.';

  @override
  String get appuiLoginToLastFm => 'Inicia sesiÃ³n en Last.fm primero.';

  @override
  String get appuiShowInCarousel => 'Mostrar en el carrusel de inicio.';

  @override
  String get countrySettingTitle => 'PaÃ­s e idioma';

  @override
  String get countrySettingAutoDetect => 'Detectar paÃ­s automÃ¡ticamente';

  @override
  String get countrySettingAutoDetectSubtitle =>
      'Detectar tu paÃ­s al abrir la aplicaciÃ³n.';

  @override
  String get countrySettingCountryLabel => 'PaÃ­s';

  @override
  String get countrySettingLanguageLabel => 'Idioma';

  @override
  String get countrySettingSystemDefault => 'Predeterminado del sistema';

  @override
  String get downloadSettingTitle => 'Descargas';

  @override
  String get downloadSettingQuality => 'Calidad de descarga';

  @override
  String get downloadSettingQualitySubtitle =>
      'Calidad de audio preferida para pistas descargadas.';

  @override
  String get downloadSettingFolder => 'Carpeta de descargas';

  @override
  String get downloadSettingResetFolder => 'Restablecer carpeta';

  @override
  String get downloadSettingResetFolderSubtitle =>
      'Restaurar la ruta de descarga predeterminada.';

  @override
  String get lastfmTitle => 'Last.fm';

  @override
  String get lastfmScrobbleTracks => 'Enviar historial de reproducciÃ³n';

  @override
  String get lastfmScrobbleTracksSubtitle =>
      'Enviar pistas escuchadas a tu perfil de Last.fm.';

  @override
  String get lastfmAuthFirst => 'Primero autentica la API de Last.fm.';

  @override
  String get lastfmAuthenticatedAs => 'Autenticado como';

  @override
  String get lastfmAuthFailed => 'Error de autenticaciÃ³n:';

  @override
  String get lastfmNotAuthenticated => 'No autenticado';

  @override
  String get lastfmSteps =>
      'Pasos para autenticar:\n1. Crea una cuenta o inicia sesiÃ³n en last.fm.\n2. Genera una clave API en last.fm/api/account/create.\n3. Introduce la clave API y la clave secreta abajo.\n4. Toca Â«1. Iniciar autorizaciÃ³nÂ» y confirma en el navegador.\n5. Toca Â«2. Obtener y guardar clave de sesiÃ³nÂ».';

  @override
  String get lastfmApiKey => 'Clave API';

  @override
  String get lastfmApiSecret => 'Clave secreta API';

  @override
  String get lastfmStartAuth => '1. Iniciar autorizaciÃ³n';

  @override
  String get lastfmGetSession => '2. Obtener y guardar clave de sesiÃ³n';

  @override
  String get lastfmRemoveKeys => 'Eliminar claves';

  @override
  String get lastfmStartAuthFirst =>
      'Inicia la autenticaciÃ³n primero, luego aprueba en el navegador.';

  @override
  String get localSettingTitle => 'Pistas locales';

  @override
  String get localSettingAutoScan => 'Escanear al inicio';

  @override
  String get localSettingAutoScanSubtitle =>
      'Escanear mÃºsica local automÃ¡ticamente al abrir la app.';

  @override
  String get localSettingLastScan => 'Ãšltimo escaneo';

  @override
  String get localSettingNeverScanned => 'Nunca';

  @override
  String get localSettingScanInProgress => 'Escaneo en cursoâ€¦';

  @override
  String get localSettingScanNowSubtitle =>
      'Activar un escaneo manual de la biblioteca.';

  @override
  String get localSettingNoFolders =>
      'No hay carpetas. AÃ±ade una para empezar a escanear.';

  @override
  String get localSettingAddFolder => 'AÃ±adir carpeta';

  @override
  String get playerSettingTitle => 'Ajustes del reproductor';

  @override
  String get playerSettingStreamingHeader => 'Audio en lÃ­nea';

  @override
  String get playerSettingStreamQuality => 'Calidad de audio en lÃ­nea';

  @override
  String get playerSettingStreamQualitySubtitle =>
      'Tasa de bits del audio para la reproducciÃ³n en lÃ­nea.';

  @override
  String get playerSettingQualityLow => 'Baja';

  @override
  String get playerSettingQualityMedium => 'Media';

  @override
  String get playerSettingQualityHigh => 'Alta';

  @override
  String get playerSettingPlaybackHeader => 'ReproducciÃ³n';

  @override
  String get playerSettingAutoPlay => 'ReproducciÃ³n automÃ¡tica';

  @override
  String get playerSettingAutoPlaySubtitle =>
      'AÃ±adir canciones similares cuando termine la cola.';

  @override
  String get playerSettingAutoFallback => 'Usar una fuente alternativa';

  @override
  String get playerSettingAutoFallbackSubtitle =>
      'Si un complemento no estÃ¡ disponible o no proporciona audio, prueba una fuente compatible solo para reproducir.';

  @override
  String get playerSettingCrossfade => 'Fundido entre canciones';

  @override
  String get playerSettingCrossfadeOff => 'Desactivado';

  @override
  String get playerSettingCrossfadeInstant => 'Cambio instantÃ¡neo';

  @override
  String playerSettingCrossfadeBlend(int seconds) {
    return 'Fundido de $seconds s entre canciones';
  }

  @override
  String get playerSettingEqualizer => 'Ecualizador';

  @override
  String get playerSettingEqualizerActive => 'Activo';

  @override
  String playerSettingEqualizerActivePreset(String preset) {
    return 'Habilitado â€” Perfil $preset';
  }

  @override
  String get playerSettingEqualizerSubtitle =>
      'Ecualizador paramÃ©trico de 10 bandas (vÃ­a FFmpeg).';

  @override
  String get pluginDefaultsTitle => 'Complementos predeterminados';

  @override
  String get pluginDefaultsDiscoverHeader => 'Fuente de Descubrir';

  @override
  String get pluginDefaultsNoResolver =>
      'No hay fuentes de contenido activas. Activa un complemento para elegir una fuente de Descubrir.';

  @override
  String get pluginDefaultsAutomaticSubtitle =>
      'Usa la primera fuente de contenido disponible.';

  @override
  String get pluginDefaultsPriorityHeader =>
      'Prioridad de las fuentes de contenido';

  @override
  String get pluginDefaultsNoPriority =>
      'No hay fuentes de contenido activas. El orden de prioridad aparecerÃ¡ aquÃ­ cuando se activen los complementos.';

  @override
  String get pluginDefaultsPriorityDesc =>
      'Arrastra para reordenar. Las fuentes con mayor prioridad se prueban primero para encontrar versiones reproducibles de las canciones importadas o de las listas de Ã©xitos.';

  @override
  String get pluginDefaultsLyricsHeader => 'Prioridad de letras';

  @override
  String get pluginDefaultsLyricsNone => 'No hay proveedores de letras.';

  @override
  String get pluginDefaultsLyricsDesc =>
      'Arrastra para reordenar los proveedores de letras. Se prueba primero el que aparece al principio.';

  @override
  String get pluginDefaultsSuggestionsHeader => 'Sugerencias de bÃºsqueda';

  @override
  String get pluginDefaultsSuggestionsNone =>
      'No hay proveedores de sugerencias.';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlyTitle => 'Ninguno';

  @override
  String get pluginDefaultsSuggestionsHistoryOnlySubtitle =>
      'Usar solo el historial de bÃºsqueda.';

  @override
  String get storageSettingTitle => 'Almacenamiento';

  @override
  String get storageClearHistoryEvery => 'Limpiar historial cada';

  @override
  String get storageClearHistorySubtitle =>
      'Borrar el historial tras el periodo elegido.';

  @override
  String storageDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dÃ­as',
      one: '1 dÃ­a',
    );
    return '$_temp0';
  }

  @override
  String storageBackupCreatedAt(String path) {
    return 'Copia creada en $path';
  }

  @override
  String storageBackupShareFailed(String error) {
    return 'Error al compartir copia: $error';
  }

  @override
  String get storageRestoreBackup => 'Restaurar copia';

  @override
  String get storageRestoreBackupSubtitle =>
      'Restaura tus datos desde un archivo de copia de seguridad.';

  @override
  String get storageAutoBackup => 'Copia automÃ¡tica';

  @override
  String get storageAutoLyrics => 'Autoguardado de letras';

  @override
  String get storageAutoLyricsSubtitle =>
      'Guardar letras automÃ¡ticamente al reproducir una canciÃ³n.';

  @override
  String get storageResetApp => 'Restablecer Viberrr';

  @override
  String get storageResetConfirmTitle => 'Confirmar restablecimiento';

  @override
  String get storageResetButton => 'Restablecer';

  @override
  String get storageRestoreOptionsTitle => 'Opciones de restauraciÃ³n';

  @override
  String get storageRestoreContinue => 'Continuar';

  @override
  String get storageRestoreConfirmTitle => 'Confirmar restauraciÃ³n';

  @override
  String get storageRestoreYes => 'SÃ­, restaurar';

  @override
  String get storageRestoring =>
      'Restaurando datos seleccionadosâ€¦\nPor favor, espera.';

  @override
  String get storageRestoreFailedTitle => 'Fallo en la restauraciÃ³n';

  @override
  String get updateSettingTitle => 'Actualizaciones';

  @override
  String get updateCheckForUpdates => 'Buscar actualizaciones';

  @override
  String get updateCheckSubtitle =>
      'Comprobar si hay una versiÃ³n mÃ¡s nueva de Viberrr.';

  @override
  String get updateAutoNotify => 'Notificar actualizaciones';

  @override
  String get updateAutoNotifySubtitle =>
      'Avisar al abrir la app si hay una actualizaciÃ³n disponible.';

  @override
  String get updateCheckTitle => 'BÃºsqueda de actualizaciones';

  @override
  String get updateUpToDate => 'Viberrr estÃ¡ actualizado';

  @override
  String get updateViewPreRelease => 'Ver la Ãºltima versiÃ³n preliminar';

  @override
  String updateCurrentVersion(String curr, String build) {
    return 'VersiÃ³n actual: $curr + $build';
  }

  @override
  String get updateNewVersionAvailable =>
      'Hay una nueva versiÃ³n de Viberrr disponible';

  @override
  String updateVersion(String ver, String build) {
    return 'VersiÃ³n: $ver+$build';
  }

  @override
  String get updateDownloadNow => 'Descargar ahora';

  @override
  String get updateChecking => 'Comprobando disponibilidad de versiones...';

  @override
  String get timerTitle => 'Temporizador de apagado';

  @override
  String get timerInterludeMessage => 'La mÃºsica se detendrÃ¡ enâ€¦';

  @override
  String get timerHours => 'Horas';

  @override
  String get timerMinutes => 'Minutos';

  @override
  String get timerSeconds => 'Segundos';

  @override
  String get timerStop => 'Detener temporizador';

  @override
  String get timerFinishedMessage =>
      'El temporizador ha detenido la reproducciÃ³n.';

  @override
  String get timerGotIt => 'Entendido';

  @override
  String get timerSetTimeError => 'Por favor, elige un tiempo';

  @override
  String get timerStart => 'Iniciar temporizador';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get recentsTitle => 'Historial';

  @override
  String playlistByCreator(String creator) {
    return 'por $creator';
  }

  @override
  String get playlistYou => 'TÃº';

  @override
  String get pluginManagerTitle => 'Complementos';

  @override
  String get pluginManagerEmpty =>
      'No hay complementos instalados.\nToca + para aÃ±adir un archivo .bex.';

  @override
  String get pluginManagerFilterAll => 'Todos';

  @override
  String get pluginManagerFilterContent => 'Fuentes de contenido';

  @override
  String get pluginManagerFilterCharts => 'Proveedores de listas de Ã©xitos';

  @override
  String get pluginManagerFilterLyrics => 'Proveedores de letras';

  @override
  String get pluginManagerFilterSuggestions => 'Proveedores de sugerencias';

  @override
  String get pluginManagerFilterImporters => 'Importadores';

  @override
  String get pluginManagerTooltipRefresh => 'Actualizar';

  @override
  String get pluginManagerTooltipInstall => 'Instalar complemento';

  @override
  String get pluginManagerNoMatch =>
      'NingÃºn complemento coincide con el filtro';

  @override
  String pluginManagerPickFailed(String error) {
    return 'Error al elegir archivo: $error';
  }

  @override
  String get pluginManagerInstalling => 'Instalando complemento...';

  @override
  String get pluginManagerTypeContentResolver => 'Fuente de contenido';

  @override
  String get pluginManagerTypeChartProvider => 'Proveedor de listas de Ã©xitos';

  @override
  String get pluginManagerTypeLyricsProvider => 'Proveedor de letras';

  @override
  String get pluginManagerTypeSuggestionProvider => 'Sugerencias de bÃºsqueda';

  @override
  String get pluginManagerTypeContentImporter => 'Importador';

  @override
  String get pluginManagerDeleteTitle => 'Â¿Eliminar complemento?';

  @override
  String pluginManagerDeleteMessage(String name) {
    return 'Â¿Seguro que quieres eliminar \"$name\"? Se borrarÃ¡n sus archivos.';
  }

  @override
  String get pluginManagerDeleteAction => 'Eliminar';

  @override
  String get pluginManagerCancel => 'Cancelar';

  @override
  String get pluginManagerEnablePlugin => 'Activar complemento';

  @override
  String get pluginManagerUnloadPlugin => 'Desactivar complemento';

  @override
  String get pluginManagerDeleting => 'Eliminando...';

  @override
  String get pluginManagerApiKeysTitle => 'Claves API';

  @override
  String get pluginManagerApiKeysSaved => 'Claves API guardadas';

  @override
  String get pluginManagerSave => 'Guardar';

  @override
  String get pluginManagerDetailVersion => 'VersiÃ³n';

  @override
  String get pluginManagerDetailType => 'Tipo';

  @override
  String get pluginManagerDetailPublisher => 'Editor';

  @override
  String get pluginManagerDetailLastUpdated => 'Ãšltima actualizaciÃ³n';

  @override
  String get pluginManagerDetailCreated => 'Creado el';

  @override
  String get pluginManagerDetailHomepage => 'Sitio web';

  @override
  String get pluginManagerDeleteStorageTitle =>
      'Â¿Borrar datos del complemento?';

  @override
  String pluginManagerDeleteStorageMessage(String name) {
    return 'Â¿Quieres borrar tambiÃ©n las claves API y ajustes de \"$name\"?';
  }

  @override
  String get pluginManagerDeleteStorageKeep => 'Mantener datos';

  @override
  String get pluginManagerDeleteStorageRemove => 'Borrar datos';

  @override
  String get segmentsSheetTitle => 'Segmentos';

  @override
  String get segmentsSheetEmpty => 'No hay segmentos disponibles';

  @override
  String get segmentsSheetUntitled => 'Segmento sin tÃ­tulo';

  @override
  String get smartReplaceTitle => 'Reemplazo inteligente';

  @override
  String smartReplaceSubtitle(String title) {
    return 'Elige una versiÃ³n reproducible de Â«$titleÂ» para actualizar sus referencias en las listas guardadas.';
  }

  @override
  String get smartReplaceClose => 'Cerrar';

  @override
  String get smartReplaceNoMatch => 'No se encontrÃ³ reemplazo';

  @override
  String get smartReplaceNoMatchSubtitle =>
      'Ninguna de las fuentes de contenido activas encontrÃ³ una coincidencia adecuada.';

  @override
  String get smartReplaceBestMatch => 'Mejor coincidencia';

  @override
  String get smartReplaceSearchFailed => 'Fallo en la bÃºsqueda';

  @override
  String smartReplaceApplyFailed(String error) {
    return 'Fallo en el reemplazo: $error';
  }

  @override
  String smartReplaceApplied(String queue) {
    return 'Reemplazo aplicado$queue.';
  }

  @override
  String get smartReplaceQueueUpdated => ' y se actualizÃ³ la cola';

  @override
  String get playerUnknownQueue => 'Desconocido';

  @override
  String playerLiked(String title) {
    return '$title aÃ±adido a favoritos';
  }

  @override
  String playerUnliked(String title) {
    return '$title eliminado de favoritos';
  }

  @override
  String get offlineNoDownloads => 'No hay descargas';

  @override
  String get offlineTitle => 'Sin conexiÃ³n';

  @override
  String get offlineSearchHint => 'Buscar en tus canciones...';

  @override
  String get offlineRefreshTooltip => 'Actualizar descargas';

  @override
  String get offlineCloseSearch => 'Cerrar bÃºsqueda';

  @override
  String get offlineSearchTooltip => 'Buscar';

  @override
  String get offlineOpenFailed =>
      'No se pudo abrir esta pista. Prueba a actualizar las descargas.';

  @override
  String get offlinePlayFailed => 'No se pudo reproducir. IntÃ©ntalo de nuevo.';

  @override
  String albumViewTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String get albumViewLoadFailed => 'Fallo al cargar Ã¡lbum';

  @override
  String get aboutCraftingSubtitle => 'Desarrollado para la mÃºsica.';

  @override
  String get aboutFollowGitHub => 'SÃ­guelo en GitHub';

  @override
  String get aboutSendInquiry => 'Consulta de negocios';

  @override
  String get aboutCreativeHighlights => 'Actualizaciones y contenido creativo';

  @override
  String get aboutTipQuote => 'Â¿Te gusta Viberrr? Puedes apoyar su desarrollo.';

  @override
  String get aboutTipButton => 'Apoyar el proyecto';

  @override
  String get aboutTipDesc => 'Tu aportaciÃ³n ayuda a mejorar Viberrr.';

  @override
  String get aboutGitHub => 'GitHub';

  @override
  String get songInfoSectionDetails => 'Detalles de la canciÃ³n';

  @override
  String get songInfoSectionTechnical => 'InformaciÃ³n tÃ©cnica';

  @override
  String get songInfoSectionActions => 'Acciones';

  @override
  String get songInfoLabelTitle => 'TÃ­tulo';

  @override
  String get songInfoLabelArtist => 'Artista';

  @override
  String get songInfoLabelAlbum => 'Ãlbum';

  @override
  String get songInfoLabelDuration => 'DuraciÃ³n';

  @override
  String get songInfoLabelSource => 'Fuente';

  @override
  String get songInfoLabelMediaId => 'ID de medios';

  @override
  String get songInfoLabelPluginId => 'ID de complemento';

  @override
  String get songInfoCopyId => 'Copiar ID';

  @override
  String get songInfoCopyLink => 'Copiar enlace';

  @override
  String get songInfoOpenBrowser => 'Abrir en navegador';

  @override
  String get songInfoIdCopied => 'ID de medios copiado';

  @override
  String get songInfoLinkCopied => 'Enlace copiado';

  @override
  String get songInfoNoLink => 'No hay enlace disponible';

  @override
  String get songInfoOpenFailed => 'No se pudo abrir el enlace';

  @override
  String get songInfoUpdateMetadata => 'Obtener metadatos actualizados';

  @override
  String get songInfoMetadataUpdated => 'Metadatos actualizados';

  @override
  String get songInfoMetadataUpdateFailed => 'Fallo al actualizar metadatos';

  @override
  String get songInfoMetadataUnavailable =>
      'ActualizaciÃ³n no disponible para esta fuente';

  @override
  String get songInfoSearchTitle => 'Buscar esta canciÃ³n en Viberrr';

  @override
  String get songInfoSearchArtist => 'Buscar este artista en Viberrr';

  @override
  String get songInfoSearchAlbum => 'Buscar este Ã¡lbum en Viberrr';

  @override
  String get eqTitle => 'Ecualizador';

  @override
  String get chartNoItems => 'No hay elementos en esta lista';

  @override
  String get chartLoadFailed => 'Fallo al cargar lista de Ã©xitos';

  @override
  String get chartPlay => 'Reproducir';

  @override
  String get chartResolving => 'Buscando fuente';

  @override
  String get chartReady => 'Listo';

  @override
  String get chartAddToPlaylist => 'AÃ±adir a lista';

  @override
  String get chartNoResolver =>
      'No hay fuentes de contenido activas. Instala un complemento para reproducir.';

  @override
  String get chartResolveFailed => 'No se encontrÃ³ fuente directa. Buscando...';

  @override
  String get chartNoResolverAdd => 'No hay fuentes de contenido activas.';

  @override
  String get chartNoMatch => 'Sin coincidencias. Prueba a buscar manualmente.';

  @override
  String get chartStatPeak => 'Mejor posiciÃ³n';

  @override
  String get chartStatWeeks => 'Semanas';

  @override
  String get chartStatChange => 'Cambio';

  @override
  String menuSharePreparing(String title) {
    return 'Preparando \"$title\" para compartir.';
  }

  @override
  String get menuOpenLinkFailed => 'No se pudo abrir el enlace';

  @override
  String get localMusicFolders => 'Carpetas de mÃºsica';

  @override
  String get localMusicRemoveFolder => 'Quitar carpeta';

  @override
  String get localMusicCloseSearch => 'Cerrar bÃºsqueda';

  @override
  String get localMusicOpenSearch => 'Buscar';

  @override
  String get localMusicNoMusicFound => 'No se encontrÃ³ mÃºsica local';

  @override
  String get localMusicNoSearchResults => 'Sin resultados para tu bÃºsqueda.';

  @override
  String localMusicTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '1 pista',
    );
    return '$_temp0';
  }

  @override
  String get importSongsTitle => 'Importar canciones';

  @override
  String get importNoPluginsLoaded =>
      'No hay complementos importadores cargados.\nInstala uno para importar desde servicios externos.';

  @override
  String get importViberrrFiles => 'Importar archivos Viberrr';

  @override
  String get importM3UFiles => 'Importar lista M3U';

  @override
  String get importM3UNameDialogTitle => 'Nombre de la lista';

  @override
  String get importM3UNameHint => 'Ponle un nombre a esta lista';

  @override
  String get importM3UNoTracks =>
      'No se encontraron pistas vÃ¡lidas en el archivo M3U.';

  @override
  String get importNoteTitle => 'Nota';

  @override
  String get importNoteMessage =>
      'Solo puedes importar archivos creados por Viberrr.\nSi es de otra fuente, no funcionarÃ¡. Â¿Continuar?';

  @override
  String get importTitle => 'Importar';

  @override
  String get importCheckingUrl => 'Comprobando URL...';

  @override
  String get importFetchingTracks => 'Obteniendo pistas...';

  @override
  String get importSavingToLibrary => 'Guardando en la biblioteca...';

  @override
  String get importPasteUrlHint => 'Pega la URL de una lista o Ã¡lbum';

  @override
  String get importAction => 'Importar';

  @override
  String importTrackCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistas',
      one: '$count pista',
    );
    return '$_temp0';
  }

  @override
  String importResolvingProgress(int done, int total) {
    return 'Resolviendo pistas: $done / $total';
  }

  @override
  String importSaveTracks(int count) {
    return 'Guardar $count pistas';
  }

  @override
  String importTracksSaved(int count) {
    return 'Pistas guardadas: $count';
  }

  @override
  String get importDone => 'Hecho';

  @override
  String get importMore => 'Importar mÃ¡s';

  @override
  String get importUnknownError => 'Error desconocido';

  @override
  String get importTryAgain => 'Reintentar';

  @override
  String get importSkipTrack => 'Omitir esta pista';

  @override
  String get importMatchOptions => 'Opciones de coincidencia';

  @override
  String get importSkipped => 'Omitida';

  @override
  String get importReorderTip => 'MantÃ©n presionado para reordenar las listas';

  @override
  String get importErrorCannotHandleUrl =>
      'Este complemento no soporta la URL proporcionada.';

  @override
  String get importErrorUnexpectedResponse =>
      'Respuesta inesperada del complemento.';

  @override
  String importErrorFailedToCheck(String error) {
    return 'Error al comprobar URL: $error';
  }

  @override
  String importErrorFailedToFetchInfo(String error) {
    return 'Error al obtener informaciÃ³n: $error';
  }

  @override
  String importErrorFailedToFetchTracks(String error) {
    return 'Error al obtener pistas: $error';
  }

  @override
  String importErrorFailedToSave(String error) {
    return 'Error al guardar lista: $error';
  }

  @override
  String get playlistPinToTop => 'Fijar arriba';

  @override
  String get playlistUnpin => 'Desfijar';

  @override
  String get snackbarInvalidFileFormat => 'Formato de archivo no vÃ¡lido';

  @override
  String get snackbarProcessingFile => 'Procesando archivo...';

  @override
  String get pluginManagerTabInstalled => 'Instalados';

  @override
  String get pluginManagerTabStore => 'Tienda de complementos';

  @override
  String get pluginManagerSelectPackage => 'Selecciona paquete (.bex)';

  @override
  String get pluginManagerOutdatedManifest =>
      'El complemento usa un manifiesto antiguo. Algunas funciones podrÃ­an fallar.';

  @override
  String get pluginManagerStatusActive => 'Activo';

  @override
  String get pluginManagerStatusInactive => 'Inactivo';

  @override
  String get pluginRepositoryAddTitle => 'AÃ±adir repositorio';

  @override
  String get pluginRepositoryAddSubtitle =>
      'Introduce el enlace de un archivo JSON vÃ¡lido de un repositorio de complementos.';

  @override
  String get pluginRepositoryAddAction => 'AÃ±adir repositorio';

  @override
  String get pluginRepositoryTitle => 'Repositorios de complementos';

  @override
  String get pluginRepositorySubtitle =>
      'AÃ±ade una fuente JSON para explorar complementos disponibles en lÃ­nea.';

  @override
  String get pluginRepositoryEmpty => 'No hay repositorios aÃºn.';

  @override
  String get pluginRepositoryUnknownUpdate =>
      'Sin informaciÃ³n de actualizaciÃ³n';

  @override
  String get pluginRepositoryNoDescription => 'Sin descripciÃ³n.';

  @override
  String get pluginRepositoryUrlCopied => 'URL copiada al portapapeles';

  @override
  String pluginRepositoryPluginsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count complementos',
      one: '1 complemento',
    );
    return '$_temp0';
  }

  @override
  String pluginRepositoryUpdatedOn(String date) {
    return 'Actualizado el $date';
  }

  @override
  String pluginRepositoryAvailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count complementos disponibles',
      one: '1 complemento disponible',
    );
    return '$_temp0';
  }

  @override
  String get pluginRepositoryOutdatedManifest =>
      'Manifiesto antiguo. Riesgo de errores.';

  @override
  String get pluginRepositoryUnknownPublisher => 'Editor desconocido';

  @override
  String get pluginRepositoryActionRetry => 'Reintentar';

  @override
  String get pluginRepositoryActionOutdated => 'Desactualizado';

  @override
  String get pluginRepositoryActionInstalled => 'Instalado';

  @override
  String get pluginRepositoryActionInstall => 'Instalar';

  @override
  String get pluginRepositoryActionUnavailable => 'No disponible';

  @override
  String get pluginRepositoryInstallFailed => 'Fallo en la instalaciÃ³n.';

  @override
  String pluginRepositoryDownloadFailed(String name) {
    return 'Error al descargar $name.';
  }

  @override
  String get pluginRepositoryErrorLoad => 'Fallo al cargar repositorios.';

  @override
  String get pluginRepositoryErrorInvalid =>
      'URL o archivo de repositorio no vÃ¡lido.';

  @override
  String get pluginRepositoryErrorRemove => 'Fallo al eliminar el repositorio.';

  @override
  String smartReplaceAppliedPlaylistsSummary(int count, String queue) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reemplazado en $count listas$queue.',
      one: 'Reemplazado en 1 lista$queue.',
    );
    return '$_temp0';
  }

  @override
  String get lyricsSearchFieldLabel => 'Buscar letras...';

  @override
  String get lyricsSearchEmptyPrompt =>
      'Escribe el nombre de una canciÃ³n o de un artista para encontrar letras.';

  @override
  String lyricsSearchNoResults(String query) {
    return 'Sin letras para \"$query\"';
  }

  @override
  String get lyricsSearchApplied => 'Letra aplicada';

  @override
  String get lyricsSearchFetchFailed => 'Fallo al obtener letras';

  @override
  String get lyricsSearchPreview => 'Vista previa';

  @override
  String get lyricsSearchPreviewTooltip => 'Ver letras';

  @override
  String get lyricsSearchSynced => 'SINCRONIZADA';

  @override
  String get lyricsSearchPreviewLoadFailed => 'Fallo al cargar letras.';

  @override
  String get lyricsSearchApplyAction => 'Aplicar letras';

  @override
  String get lyricsSettingsSearchTitle => 'Buscar otra letra';

  @override
  String get lyricsSettingsSearchSubtitle =>
      'Encuentra otras versiones en lÃ­nea';

  @override
  String get lyricsSettingsSyncTitle => 'Ajustar sincronizaciÃ³n';

  @override
  String get lyricsSettingsSyncSubtitle =>
      'Corrige letras adelantadas o atrasadas';

  @override
  String get lyricsSettingsSaveTitle => 'Guardar sin conexiÃ³n';

  @override
  String get lyricsSettingsSaveSubtitle =>
      'Almacena las letras en tu dispositivo';

  @override
  String get lyricsSettingsDeleteTitle => 'Borrar letras guardadas';

  @override
  String get lyricsSettingsDeleteSubtitle =>
      'Elimina la letra guardada sin conexiÃ³n';

  @override
  String get lyricsSyncTapToReset => 'Toca para restablecer';

  @override
  String get upNextTitle => 'A continuaciÃ³n';

  @override
  String upNextItemsInQueue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos en cola',
      one: '1 elemento en cola',
    );
    return '$_temp0';
  }

  @override
  String get tooltipCopyToClipboard => 'Copiar al portapapeles';

  @override
  String get snackbarCopiedToClipboard => 'Copiado al portapapeles';

  @override
  String get tooltipSongInfo => 'Info de la canciÃ³n';

  @override
  String get snackbarCannotDeletePlayingSong =>
      'No se puede borrar la canciÃ³n que suena';

  @override
  String get playerLoopOff => 'No repetir';

  @override
  String get playerLoopOne => 'Repetir una';

  @override
  String get playerLoopAll => 'Repetir todas';

  @override
  String get snackbarOpeningAlbumPage => 'Abriendo pÃ¡gina original del Ã¡lbum.';

  @override
  String updateAvailableBody(String ver, String build) {
    return 'Hay una nueva versiÃ³n de Viberrr disponible.\n\nVersiÃ³n: $ver+$build';
  }

  @override
  String pluginSnackbarInstalled(String id) {
    return 'Complemento \"$id\" instalado con Ã©xito';
  }

  @override
  String pluginSnackbarDeleted(String id) {
    return 'Complemento \"$id\" eliminado con Ã©xito';
  }

  @override
  String get pluginBootstrapTitle => 'Configurando Viberrr';

  @override
  String pluginBootstrapProgress(int percent) {
    return 'Configurando nuevo motor de complementos... $percent%';
  }

  @override
  String get pluginBootstrapHint => 'Esto solo sucede una vez.';

  @override
  String get backupSave => 'Guardar copia de seguridad como JSON';

  @override
  String get backupShare => 'Compartir copia de seguridad JSON';

  @override
  String get backupPortableDetails =>
      'Incluye listas, favoritos, colecciones guardadas, historiales y preferencias transferibles. No incluye archivos de audio, cuentas ni carpetas del dispositivo.';

  @override
  String get backupHistories => 'Historiales de reproducciÃ³n y bÃºsqueda';

  @override
  String get backupPreferences => 'Preferencias transferibles';

  @override
  String get backupNewCopy => 'Importar como listas nuevas';

  @override
  String get backupMerge => 'Combinar con los datos existentes';

  @override
  String get backupReplace => 'Reemplazar las secciones seleccionadas';

  @override
  String get backupMergeDetails =>
      'Se conservan las pistas, los metadatos y las preferencias existentes. Las pistas que faltan se aÃ±aden en el orden del archivo. Los favoritos se combinan.';

  @override
  String get backupReplaceWarning =>
      'Se reemplazarÃ¡n las secciones seleccionadas, incluidas las listas y los favoritos existentes si seleccionas la biblioteca. Se conservarÃ¡n las secciones no seleccionadas y los archivos del dispositivo. Primero se crearÃ¡ una copia de recuperaciÃ³n privada.';

  @override
  String get backupAutoDetails =>
      'Conserva siete copias de recuperaciÃ³n privadas. Se comprueba al abrir la aplicaciÃ³n, como mÃ¡ximo una vez cada 24 horas. Estas copias se eliminan al desinstalarla.';

  @override
  String get backupLocationDetails =>
      'Elige un destino con Â«Guardar copia de seguridadÂ». Las copias de recuperaciÃ³n privadas se guardan dentro de la aplicaciÃ³n.';

  @override
  String get backupResetDetails =>
      'Restablece todos los datos de la base de datos al iniciar de nuevo la aplicaciÃ³n. Los archivos de audio descargados y los archivos de complementos instalados permanecen en el dispositivo. Primero se crearÃ¡ una copia de recuperaciÃ³n privada.';

  @override
  String get backupResetPending =>
      'Restablecimiento programado. Cierra y vuelve a abrir Viberrr para completarlo.';

  @override
  String backupPreviewCounts(int playlists, int tracks) {
    return 'Listas: $playlists Â· Pistas: $tracks';
  }

  @override
  String backupImportResult(
      int playlists, int tracks, int history, int settings) {
    return 'ImportaciÃ³n completada. Listas creadas: $playlists; entradas de pistas aÃ±adidas: $tracks; registros de historial aÃ±adidos: $history; preferencias aplicadas: $settings.';
  }

  @override
  String get backupRefreshFailed =>
      'Los datos se han importado. Cierra y vuelve a abrir Viberrr para actualizar todas las preferencias.';

  @override
  String get backupRecoveryCopies => 'Copias de recuperaciÃ³n';

  @override
  String get backupNoRecoveryCopies => 'AÃºn no hay copias de recuperaciÃ³n.';

  @override
  String get backupRecoveryAutomatic => 'Copia de seguridad automÃ¡tica';

  @override
  String get backupRecoveryBeforeImport => 'Antes de una importaciÃ³n';

  @override
  String get backupRecoveryBeforeReset => 'Antes de un restablecimiento';

  @override
  String get backupCancelReset => 'Cancelar restablecimiento';

  @override
  String get libraryRecoveryTitle => 'Recuperar biblioteca perdida';

  @override
  String get libraryRecoverySubtitle =>
      'Busca listas y registros de descargas conservados de versiones anteriores.';

  @override
  String get libraryRecoveryChooseSource =>
      'Elige una base de datos conservada para analizarla. Tu biblioteca actual y los archivos originales se conservarÃ¡n.';

  @override
  String get libraryRecoveryNoSources =>
      'No se encontraron bases de datos conservadas. Los archivos de audio por sÃ­ solos no permiten recuperar las listas a las que pertenecÃ­an.';

  @override
  String libraryRecoverySummary(
      int tracks, int playlists, int downloads, int unavailable) {
    return 'Se encontraron $tracks pistas, $playlists listas y $downloads registros de descargas. Archivos no disponibles actualmente: $unavailable; sus registros se conservarÃ¡n.';
  }

  @override
  String libraryRecoveryWarnings(int broken) {
    return 'Referencias de listas daÃ±adas que no se pudieron reconstruir a partir de esta copia: $broken.';
  }

  @override
  String get libraryRecoveryMergeDetails =>
      'La recuperaciÃ³n aÃ±ade las pistas, las entradas de listas y los registros de descargas que faltan. Se conservan las listas, las asociaciones de archivos y los ajustes existentes. Primero se crea una copia de recuperaciÃ³n. Repite el proceso con otra copia conservada si contiene mÃ¡s elementos de tu biblioteca.';

  @override
  String get libraryRecoveryMerge => 'Combinar biblioteca recuperada';

  @override
  String libraryRecoveryComplete(int entries, int downloads) {
    return 'RecuperaciÃ³n completada. Entradas de listas aÃ±adidas: $entries; registros de descargas aÃ±adidos: $downloads.';
  }

  @override
  String get backupStartupFailed => 'Viberrr no pudo iniciarse';

  @override
  String get backupStartupFailedDetails =>
      'El inicio se detuvo sin reparar ni reemplazar automÃ¡ticamente tu base de datos. Cierra la aplicaciÃ³n y vuelve a intentarlo. Conserva los datos de la aplicaciÃ³n al informar de este error.';

  @override
  String get lyricsTitle => 'Letra';

  @override
  String get lyricsEnterFullscreen => 'Letra a pantalla completa';

  @override
  String get lyricsExitFullscreen => 'Salir de pantalla completa';

  @override
  String get lyricsFollowPlayback => 'Seguir la reproducciÃ³n';

  @override
  String get lyricsTimingEarlier => 'Mostrar antes';

  @override
  String get lyricsTimingLater => 'Mostrar despuÃ©s';

  @override
  String get lyricsTimingSave => 'Guardar sincronizaciÃ³n';

  @override
  String get lyricsSaved => 'Letra guardada.';

  @override
  String get lyricsSaveFailed =>
      'No se pudo guardar la letra. IntÃ©ntalo de nuevo.';

  @override
  String get lyricsDeleteFailed =>
      'No se pudo eliminar la letra guardada. IntÃ©ntalo de nuevo.';

  @override
  String get artistTopSongs => 'Canciones populares';

  @override
  String get artistLoadFailed => 'No se pudo cargar el artista';

  @override
  String get artistNoTopSongs => 'No hay canciones populares disponibles';

  @override
  String get artistNoAlbums => 'No hay Ã¡lbumes disponibles';

  @override
  String get snackbarOpeningArtistPage =>
      'Abriendo la pÃ¡gina original del artista.';

  @override
  String get snackbarOpeningPlaylistPage =>
      'Abriendo la pÃ¡gina original de la lista.';

  @override
  String get playlistSaveOrderFailed =>
      'No se pudo guardar el orden de la lista. IntÃ©ntalo de nuevo.';

  @override
  String get playlistReorderTracksHint =>
      'MantÃ©n pulsado el control para reordenar las pistas';

  @override
  String get playlistTrackCountLabel => 'NÃºmero de pistas';

  @override
  String get playlistDescription => 'DescripciÃ³n';

  @override
  String get playlistOriginalUrl => 'URL original';

  @override
  String get searchSearching => 'Buscandoâ€¦';

  @override
  String get searchSuggestions => 'Sugerencias';

  @override
  String get searchTopResults => 'Resultados principales';

  @override
  String get changelogEmpty => 'No hay informaciÃ³n de cambios disponible.';

  @override
  String get changelogTitle => 'Novedades';

  @override
  String get changelogLatest => 'Ãšltima';

  @override
  String get changelogNext => 'PrÃ³xima versiÃ³n';

  @override
  String changelogVersion(String version) {
    return 'VersiÃ³n $version';
  }

  @override
  String get pluginBootstrapIncomplete => 'ConfiguraciÃ³n incompleta';

  @override
  String get pluginBootstrapRetryBody =>
      'No se pudieron instalar algunos complementos. ReintÃ©ntalo para completar la configuraciÃ³n.';

  @override
  String get pluginBootstrapInternetTitle => 'Se requiere conexiÃ³n a internet';

  @override
  String get pluginBootstrapInternetBody =>
      'Viberrr necesita conectarse a internet una vez para detectar tu paÃ­s y configurar el motor de complementos.';

  @override
  String get buttonExit => 'Salir';

  @override
  String get eqSource => 'Origen del ecualizador';

  @override
  String get eqBuiltin => 'Ecualizador de la aplicaciÃ³n';

  @override
  String get eqBuiltinSubtitle => 'Ecualizador de 10 bandas';

  @override
  String get eqDevice => 'Ecualizador del dispositivo';

  @override
  String get eqDeviceSubtitle => 'Sistema / Dolby Atmos';

  @override
  String get eqDeviceHint =>
      'El ecualizador de la aplicaciÃ³n estÃ¡ desactivado. Configura el ecualizador del dispositivo en sus ajustes de sonido.';

  @override
  String get eqPresets => 'Preajustes';

  @override
  String get eqCustomCurve => 'Curva personalizada';

  @override
  String get shortcutMuted => 'Silenciado';

  @override
  String get shortcutUnmuted => 'Sonido activado';

  @override
  String get shortcutShuffleOn => 'ReproducciÃ³n aleatoria activada';

  @override
  String get shortcutShuffleOff => 'ReproducciÃ³n aleatoria desactivada';

  @override
  String get shortcutRepeatOff => 'RepeticiÃ³n desactivada';

  @override
  String get shortcutLiked => 'AÃ±adido a favoritos';

  @override
  String get shortcutUnliked => 'Eliminado de favoritos';

  @override
  String downloadFolderSelectFailed(String error) {
    return 'No se pudo seleccionar la carpeta de descargas: $error';
  }

  @override
  String get aboutVersionUnavailable => 'VersiÃ³n no disponible';

  @override
  String get backupNewCopyDetails =>
      'Crea listas independientes y combina los favoritos. Se conservan las listas existentes. TambiÃ©n se importan los historiales y las preferencias seleccionados.';

  @override
  String get changelogCurrent => 'Actual';

  @override
  String get backupLibrary =>
      'Biblioteca (listas, favoritos y colecciones guardadas)';

  @override
  String get eqPresetFlat => 'Plano';

  @override
  String get eqPresetAcoustic => 'AcÃºstico';

  @override
  String get eqPresetBassBoost => 'Refuerzo de graves';

  @override
  String get eqPresetBassReducer => 'ReducciÃ³n de graves';

  @override
  String get eqPresetClassical => 'ClÃ¡sica';

  @override
  String get eqPresetDance => 'Dance';

  @override
  String get eqPresetDeep => 'Profundo';

  @override
  String get eqPresetEDM => 'EDM';

  @override
  String get eqPresetElectronic => 'ElectrÃ³nica';

  @override
  String get eqPresetHipHop => 'Hip-hop';

  @override
  String get eqPresetJazz => 'Jazz';

  @override
  String get eqPresetLatin => 'Latina';

  @override
  String get eqPresetLive => 'En directo';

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
  String get eqPresetSmallSpeakers => 'Altavoces pequeÃ±os';

  @override
  String get eqPresetSpokenWord => 'Voz hablada';

  @override
  String get eqPresetTrebleBoost => 'Refuerzo de agudos';

  @override
  String get eqPresetTrebleReducer => 'ReducciÃ³n de agudos';

  @override
  String get eqPresetVocalBooster => 'Refuerzo de voz';

  @override
  String get eqPresetCustom => 'Personalizado';

  @override
  String get lastfmStatusSection => 'Estado de scrobbling';

  @override
  String get lastfmStatusSynced => 'Todo al dÃ­a';

  @override
  String get lastfmStatusSending => 'Enviandoâ€¦';

  @override
  String lastfmStatusQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scrobbles en espera',
      one: '1 scrobble en espera',
    );
    return '$_temp0';
  }

  @override
  String get lastfmStatusRetrying => 'Sin conexiÃ³n Â· se reintentarÃ¡ pronto';

  @override
  String get lastfmStatusAuthPaused => 'En pausa Â· inicia sesiÃ³n de nuevo';

  @override
  String get lastfmStatusOff => 'El scrobbling estÃ¡ desactivado';

  @override
  String get lastfmStatQueued => 'En cola';

  @override
  String get lastfmStatLastSent => 'Ãšltimo envÃ­o';

  @override
  String get lastfmNever => 'Nunca';

  @override
  String get lastfmJustNow => 'Ahora mismo';

  @override
  String lastfmMinutesAgo(int n) {
    return 'hace $n min';
  }

  @override
  String lastfmHoursAgo(int n) {
    return 'hace $n h';
  }

  @override
  String lastfmDaysAgo(int n) {
    return 'hace $n d';
  }

  @override
  String get lastfmLastTrack => 'Ãšltimo scrobble';

  @override
  String get lastfmErrorNetwork =>
      'No se pudo contactar con Last.fm. Tus scrobbles estÃ¡n a salvo y se enviarÃ¡n automÃ¡ticamente.';

  @override
  String get lastfmErrorAuth =>
      'Tu sesiÃ³n de Last.fm ya no es vÃ¡lida. Elimina las claves y autentÃ­cate de nuevo.';

  @override
  String lastfmErrorRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last.fm rechazÃ³ $count scrobbles y se descartaron.',
      one: 'Last.fm rechazÃ³ 1 scrobble y se descartÃ³.',
    );
    return '$_temp0';
  }

  @override
  String get lastfmSyncNow => 'Sincronizar ahora';

  @override
  String get lastfmClearQueue => 'Vaciar cola';

  @override
  String get lastfmQueueCleared => 'Cola de scrobbles vaciada';

  @override
  String get settingsDiscord => 'Discord';

  @override
  String get settingsDiscordSubtitle =>
      'Rich Presence: muestra lo que estÃ¡s escuchando.';

  @override
  String get discordTitle => 'Discord';

  @override
  String get discordEnable => 'Mostrar en Discord';

  @override
  String get discordEnableSubtitle =>
      'Comparte la canciÃ³n que suena en tu perfil de Discord.';

  @override
  String get discordStatusIdle => 'Listo para compartir';

  @override
  String get discordStatusConnecting => 'Conectando con Discordâ€¦';

  @override
  String discordStatusConnected(String name) {
    return 'Conectado como $name';
  }

  @override
  String get discordStatusConnectedNoUser => 'Conectado a Discord';

  @override
  String get discordStatusNotFound => 'Discord no se estÃ¡ ejecutando';

  @override
  String get discordStatusError => 'Discord rechazÃ³ la conexiÃ³n';

  @override
  String get discordReconnect => 'Reconectar';

  @override
  String get discordSectionPreview => 'Vista previa';

  @override
  String get discordSectionCard => 'Apariencia';

  @override
  String get discordSectionPrivacy => 'Privacidad';

  @override
  String get discordPreviewEmpty =>
      'Reproduce una canciÃ³n para ver tu tarjeta.';

  @override
  String get discordKindListening => 'Escuchando Viberrr';

  @override
  String get discordWhenPaused => 'En pausa';

  @override
  String get discordPausedKeep => 'Seguir mostrando';

  @override
  String get discordPausedHideLater => 'Ocultar tras 5 minutos';

  @override
  String get discordPausedHide => 'Ocultar al instante';

  @override
  String get discordShowArtwork => 'Portada del Ã¡lbum';

  @override
  String get discordShowArtworkSubtitle =>
      'Portada con un icono de reproducir o pausa.';

  @override
  String get discordShowProgress => 'Barra de tiempo';

  @override
  String get discordShowProgressSubtitle =>
      'Barra de progreso en vivo que sigue los saltos.';

  @override
  String get discordShowLinks => 'Enlaces clicables';

  @override
  String get discordShowLinksSubtitle =>
      'CanciÃ³n, artista y Ã¡lbum abren sus pÃ¡ginas.';

  @override
  String get discordShareLocal => 'Compartir archivos locales';

  @override
  String get discordShareLocalSubtitle =>
      'Publica tambiÃ©n canciones de tu biblioteca local.';

  @override
  String get discordFooter =>
      'Necesita la app de escritorio de Discord abierta en este equipo. Los cambios se aplican al instante; Discord acepta una actualizaciÃ³n cada 4 segundos aprox.';

  @override
  String discordStatusRetry(int seconds) {
    return 'Reintentando en $seconds s';
  }

  @override
  String get discordStatusIdleDetail => 'Se conecta solo cuando suena mÃºsica.';

  @override
  String get discordPausedKeepSubtitle =>
      'Muestra una insignia de pausa sin barra de tiempo.';

  @override
  String get discordPausedHideLaterSubtitle =>
      'Las pausas cortas mantienen la tarjeta; las largas la quitan.';

  @override
  String get discordPausedHideSubtitle => 'Se quita en cuanto pausas.';

  @override
  String get discordPreviewCaption => 'AsÃ­ te ven tus amigos en Discord.';

  @override
  String get discordStatusText => 'Texto de estado';

  @override
  String get discordStatusTextSubtitle =>
      'Lo que tus amigos ven junto a tu nombre.';

  @override
  String get discordStatusTextApp => 'Nombre de la app';

  @override
  String get discordStatusTextArtist => 'Artista';

  @override
  String get discordStatusTextSong => 'TÃ­tulo de la canciÃ³n';

  @override
  String get libraryReorderHint => 'Arrastra para reordenar';

  @override
  String get libraryReorderHintPinned =>
      'Arrastra para reordenar. Los fijados se quedan arriba.';

  @override
  String get tooltipRemoveFromQueue => 'Quitar de la cola';

  @override
  String get windowMinimize => 'Minimizar';

  @override
  String get windowMaximize => 'Maximizar';

  @override
  String get windowRestore => 'Restaurar';

  @override
  String get windowClose => 'Cerrar';

  @override
  String get settingsWindow => 'Ventana y bandeja';

  @override
  String get settingsWindowSubtitle =>
      'BotÃ³n de cerrar, icono de la bandeja y reproducciÃ³n en segundo plano';

  @override
  String get windowCloseSection => 'Al cerrar la ventana';

  @override
  String get windowCloseTray =>
      'Seguir reproduciendo en la bandeja del sistema';

  @override
  String get windowCloseTrayMac => 'Seguir reproduciendo en la barra de menÃºs';

  @override
  String get windowCloseTraySubtitle =>
      'Oculta la ventana y la mÃºsica sigue sonando. Usa la menor cantidad de recursos.';

  @override
  String get windowCloseMinimize => 'Minimizar la ventana';

  @override
  String get windowCloseMinimizeSubtitle =>
      'Sigue reproduciendo con la ventana minimizada en la barra de tareas.';

  @override
  String get windowCloseMinimizeSubtitleMac =>
      'Sigue reproduciendo con la ventana minimizada en el Dock.';

  @override
  String get windowCloseQuit => 'Salir de Viberrr';

  @override
  String get windowCloseQuitSubtitle =>
      'Detiene la reproducciÃ³n y cierra la aplicaciÃ³n por completo.';

  @override
  String get windowTrayUnavailable =>
      'No hay bandeja del sistema disponible, asÃ­ que al cerrar se minimiza la ventana.';

  @override
  String get windowTrayMenuSection => 'MenÃº de la bandeja';

  @override
  String get windowTrayFootnote =>
      'Haz clic en el icono de la bandeja para volver a Viberrr, o clic derecho para los controles de reproducciÃ³n.';

  @override
  String get windowTrayFootnoteMac =>
      'Haz clic en el icono de la barra de menÃºs para los controles o para volver a Viberrr.';

  @override
  String get windowTrayFootnoteLinux =>
      'Abre el menÃº del icono de la bandeja para los controles. En GNOME, los iconos de bandeja necesitan la extensiÃ³n AppIndicator.';

  @override
  String get trayNothingPlaying => 'No se reproduce nada';

  @override
  String get trayPlay => 'Reproducir';

  @override
  String get trayPause => 'Pausar';

  @override
  String get trayNext => 'Siguiente';

  @override
  String get trayPrevious => 'Anterior';

  @override
  String get trayShowWindow => 'Mostrar Viberrr';

  @override
  String get trayHideWindow => 'Ocultar Viberrr';

  @override
  String get trayQuit => 'Salir de Viberrr';

  @override
  String get feedKindAnnouncement => 'Novedades';

  @override
  String get feedKindApp => 'Nueva app';

  @override
  String get feedKindForm => 'RegÃ­strate';

  @override
  String get feedKindNotice => 'Importante';

  @override
  String get feedKindUpdate => 'ActualizaciÃ³n';

  @override
  String feedUpdateTitle(String version) {
    return 'Viberrr $version estÃ¡ disponible';
  }

  @override
  String get feedUpdateBody => 'Mira las novedades y descÃ¡rgala.';

  @override
  String get feedUpdateAction => 'Ver actualizaciÃ³n';

  @override
  String get feedOpen => 'Abrir';

  @override
  String get feedDismiss => 'Descartar';

  @override
  String get feedNew => 'Nuevo';

  @override
  String get feedDraft => 'Borrador';

  @override
  String get feedPreview => 'Ver borradores';

  @override
  String get feedEmpty => 'EstÃ¡s al dÃ­a';

  @override
  String get feedEmptySubtitle =>
      'AquÃ­ aparecerÃ¡n novedades, nuevas apps y actualizaciones.';

  @override
  String get settingsNotifications => 'Actualizaciones y novedades';

  @override
  String get settingsNotificationsSubtitle =>
      'Avisos de actualizaciÃ³n, novedades y anuncios';

  @override
  String get feedSection => 'Novedades y anuncios';

  @override
  String get feedOnHome => 'Mostrar en Inicio';

  @override
  String get feedOnHomeSubtitle =>
      'Una pequeÃ±a tarjeta con novedades y nuevas apps. Los avisos importantes siempre se muestran.';
}
