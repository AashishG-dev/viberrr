import React, { createContext, useContext, useState, useEffect, useCallback, useRef, useMemo } from 'react';
import { STATIONS, DEFAULT_STATION_ID, getStationById, getStationBySlug } from '../data/stationsData';
import { useAudioPlayer } from '../hooks/useAudioPlayer';
import { useWakeLock } from '../hooks/useWakeLock';
import { useRealtimePresence } from '../hooks/useRealtimePresence';
import { useAudioVisualizer } from '../hooks/useAudioVisualizer';
import { useFloatingMiniPlayer } from '../hooks/useFloatingMiniPlayer';
import { useSecurityShield } from '../hooks/useSecurityShield';
import { useAmbientSoundscapes } from '../hooks/useAmbientSoundscapes';
import { useStudioEqualizer } from '../hooks/useStudioEqualizer';
import { useAdManager } from '../hooks/useAdManager';
import { useLocalVault } from '../hooks/useLocalVault';
import { streamResolver } from '../services/streaming/StreamResolver';
import {
  loadTasteProfile,
  saveTasteProfile,
  createEmptyTasteProfile,
  recordTasteSignal,
  getDashboardRecommendations
} from '../services/recommendations/RecommendationEngine';
import { offlineStore } from '../services/offline/OfflineStore';
import { nativeBridge } from '../services/native/nativeBridge';
import { AUDIO_SOURCES } from '../components/AudioSourceModal';
import { copyShareLink } from '../utils/formatters';
import AddToPlaylistModal from '../components/AddToPlaylistModal';
import SharedCrateModal from '../components/SharedCrateModal';

const AudioContext = createContext(null);

export function AudioProvider({ children }) {
  // Read initial station from URL or fallback
  const [currentStation, setCurrentStation] = useState(() => {
    const params = new URLSearchParams(typeof window !== 'undefined' ? window.location.search : '');
    const stationParam = params.get('station');
    if (stationParam) {
      return getStationBySlug(stationParam);
    }
    return getStationById(DEFAULT_STATION_ID);
  });

  // Audio Stream Source State
  const [currentAudioSource, setCurrentAudioSource] = useState(AUDIO_SOURCES[0]);
  const [audioQuality, setAudioQuality] = useState('320k');

  // Modal & View States
  const [isPlaylistOpen, setIsPlaylistOpen] = useState(false);
  const [isShortcutsOpen, setIsShortcutsOpen] = useState(false);
  const [isSupportOpen, setIsSupportOpen] = useState(false);
  const [isAudioSourceOpen, setIsAudioSourceOpen] = useState(false);
  const [isAmbientOpen, setIsAmbientOpen] = useState(false);
  const [isGlobalSearchOpen, setIsGlobalSearchOpen] = useState(false);
  const [isPluginsOpen, setIsPluginsOpen] = useState(false);
  const [isOnboardingOpen, setIsOnboardingOpen] = useState(false);
  const [isSettingsOpen, setIsSettingsOpen] = useState(false);
  const [isNowPlayingOpen, setIsNowPlayingOpen] = useState(false);
  const [sleepTimerMinutes, setSleepTimerMinutes] = useState(0);
  const [sleepTimerRemainingSec, setSleepTimerRemainingSec] = useState(0);
  const [isRainVisualEnabled, setIsRainVisualEnabled] = useState(false);
  const [isFullscreen, setIsFullscreen] = useState(false);
  const [isMinimalMode, setIsMinimalMode] = useState(() => {
    if (typeof window === 'undefined') return false;
    const params = new URLSearchParams(window.location.search);
    return params.get('mode') === 'mini' || params.get('mode') === 'popup';
  });
  const [pipContainer, setPipContainer] = useState(null);

  // Ambient Procedural Soundscapes Hook
  const { activeEffects, toggleEffect, setEffectVolume } = useAmbientSoundscapes();

  // Dynamic Smart Ad Lifecycle Manager
  const { isAdVisible, adCycleId, dismissAd } = useAdManager();

  // Toast Notification State
  const [toastMsg, setToastMsg] = useState('');
  const [isToastVisible, setIsToastVisible] = useState(false);
  const toastTimerRef = useRef(null);

  // Floating Mini Player (PiP) Hook
  const { isPipActive, openFloatingMiniPlayer, closePip } = useFloatingMiniPlayer();

  // Audio Playback Hook
  const {
    currentTrack,
    currentTrackIndex,
    tracks,
    isPlaying,
    currentTime,
    duration,
    buffered,
    volume,
    isMuted,
    isShuffled,
    repeatMode,
    isLoading,
    isLiveStream,
    togglePlay,
    play,
    pause,
    handleNextTrack,
    handlePrevTrack,
    selectTrack,
    seek,
    changeVolume,
    toggleMute,
    toggleShuffle,
    cycleRepeatMode,
    setStationTracks,
    setLiveStreamSource,
    playDirectTrack,
    userQueue,
    addToUserQueue,
    playNextInUserQueue,
    removeFromUserQueue,
    clearUserQueue,
    preloadTrack,
    audioElement
  } = useAudioPlayer(currentStation?.songs || []);

  // Client-Side Local Vault, Crates & Personalization Hook (Zero-Auth)
  const {
    nodeId,
    vaultTracks,
    isLiked,
    toggleLike,
    clearVault,
    vaultCount,
    playlists,
    createPlaylist,
    deletePlaylist,
    renamePlaylist,
    addTrackToPlaylist,
    removeTrackFromPlaylist,
    cratesCount,
    history,
    recordHistory,
    clearHistory,
    generateShareUrl,
    decodeShareUrl,
    exportFullArchive,
    importFullArchive
  } = useLocalVault();

  // Add to Playlist modal state
  const [isAddToPlaylistOpen, setIsAddToPlaylistOpen] = useState(false);
  const [trackForPlaylist, setTrackForPlaylist] = useState(null);

  const openAddToPlaylist = useCallback((track) => {
    setTrackForPlaylist(track || currentTrack);
    setIsAddToPlaylistOpen(true);
  }, [currentTrack]);

  // Personalization Taste Profile & Per-Session Refresh Seed
  const [tasteProfile, setTasteProfile] = useState(loadTasteProfile);
  const [recommendationSeed, setRecommendationSeed] = useState(() =>
    Math.floor(Math.random() * 1_000_000_000)
  );

  // Automatic listening history logging & taste profile learning
  useEffect(() => {
    if (isPlaying && currentTrack && currentTrack.title) {
      recordHistory(currentTrack);
      setTasteProfile((prev) => {
        const next = recordTasteSignal(prev, {
          track: currentTrack,
          stationId: currentStation?.id,
          weight: 1.2
        });
        saveTasteProfile(next);
        return next;
      });
    }
  }, [isPlaying, currentTrack, currentStation?.id, recordHistory]);

  const recommendations = useMemo(
    () =>
      getDashboardRecommendations({
        vaultTracks,
        playlists,
        history,
        tasteProfile,
        sessionSeed: recommendationSeed
      }),
    [vaultTracks, playlists, history, tasteProfile, recommendationSeed]
  );

  // Real-time Visualizer Frequency Spectrum Hook
  const { frequencies, audioLevel } = useAudioVisualizer(audioElement, isPlaying);

  // Real-time Active Listeners Counter
  const { onlineCount } = useRealtimePresence(currentStation?.id);

  // Pro Studio 10-Band Parametric Equalizer Hook
  const {
    selectedPreset: eqPreset,
    bandGains: eqBandGains,
    preampGain: eqPreampGain,
    isEqEnabled,
    dspActive,
    selectPreset: handleSelectEqPreset,
    setBandGain: handleSetBandGain,
    setPreampGain: handleSetPreampGain,
    toggleEq: handleToggleEq,
    resetEq: handleResetEq
  } = useStudioEqualizer(audioElement, currentStation);

  // Screen WakeLock Hook
  useWakeLock(isPlaying || isFullscreen);

  // Enterprise Anti-Scraping & Anti-Inspection Security Shield
  useSecurityShield();

  const showToast = useCallback((msg) => {
    if (toastTimerRef.current) clearTimeout(toastTimerRef.current);
    setToastMsg(msg);
    setIsToastVisible(true);
    toastTimerRef.current = setTimeout(() => {
      setIsToastVisible(false);
    }, 2800);
  }, []);

  const refreshRecommendations = useCallback(() => {
    setRecommendationSeed(Math.floor(Math.random() * 1_000_000_000));
    showToast('Refreshed recommendations');
  }, [showToast]);

  const resetTasteProfile = useCallback(() => {
    const empty = createEmptyTasteProfile();
    setTasteProfile(empty);
    saveTasteProfile(empty);
    setRecommendationSeed(Math.floor(Math.random() * 1_000_000_000));
    showToast('Personalization profile reset');
  }, [showToast]);

  // Offline Downloads & Local Audio Files State
  const [offlineTracks, setOfflineTracks] = useState([]);
  const [activeDownloads, setActiveDownloads] = useState(() => offlineStore.getActiveDownloads());

  const reloadOfflineTracks = useCallback(async () => {
    const list = await offlineStore.getAllTracks();
    setOfflineTracks(list);
  }, []);

  useEffect(() => {
    reloadOfflineTracks();
    const unsub = offlineStore.subscribe(reloadOfflineTracks);
    const unsubProg = offlineStore.subscribeProgress((list) => setActiveDownloads(list));
    return () => {
      unsub();
      unsubProg();
    };
  }, [reloadOfflineTracks]);

  const isTrackOffline = useCallback(
    (trackId) => Boolean(trackId && offlineTracks.some((t) => t.id === trackId)),
    [offlineTracks]
  );

  const getTrackDownloadState = useCallback(
    (trackId) => (trackId ? activeDownloads.find((d) => d.id === trackId) || null : null),
    [activeDownloads]
  );

  const cancelDownload = useCallback(
    async (trackId) => {
      await offlineStore.cancelDownload(trackId);
      showToast('Download dismissed');
    },
    [showToast]
  );

  const retryDownload = useCallback(
    async (trackId) => {
      const res = await offlineStore.retryDownload(trackId);
      if (!res?.ok && !res?.cancelled && res?.reason) {
        showToast(res.reason);
      }
      return Boolean(res?.ok);
    },
    [showToast]
  );

  const downloadTrackForOffline = useCallback(
    async (track) => {
      if (!track) return false;
      showToast(`Starting download: "${track.title}"`);
      const resolved = track.url ? track : await streamResolver.resolvePlayableTrack(track);
      if (!resolved?.url) {
        showToast('Direct audio stream unavailable for offline download');
        return false;
      }
      const res = await offlineStore.downloadTrack({ ...track, url: resolved.url });
      if (res.ok) {
        if (!res.native && !res.alreadyDownloading) {
          showToast(`Saved "${track.title}" offline`);
          nativeBridge.notifyEvent('Offline Ready', `${track.title} saved for offline listening`);
        }
        return true;
      }
      if (!res.cancelled) {
        showToast(res.reason || 'Offline download failed');
      }
      return false;
    },
    [showToast]
  );

  const importLocalAudioFiles = useCallback(
    async (fileList, folderName = 'Local Files') => {
      const added = await offlineStore.importLocalFiles(fileList, folderName);
      if (added.length > 0) {
        showToast(`Imported ${added.length} local audio file${added.length > 1 ? 's' : ''}`);
      } else {
        showToast('No supported audio files found');
      }
      return added;
    },
    [showToast]
  );

  const deleteOfflineTrack = useCallback(
    async (trackId) => {
      await offlineStore.deleteTrack(trackId);
      showToast('Removed from Offline Library');
    },
    [showToast]
  );

  const clearOfflineLibrary = useCallback(async () => {
    await offlineStore.clearAll();
    showToast('Offline storage cleared');
  }, [showToast]);

  // Sync playback state to Android Native Foreground Service & MediaSession
  // Only re-sync full notification on metadata/playState/loading/duration changes;
  // use lightweight updatePlaybackPosition for seek/drift sync so controls stay lag-free.
  const latestPosRef = useRef(0);
  const lastSyncedPosRef = useRef(-10);
  latestPosRef.current = currentTime;

  useEffect(() => {
    lastSyncedPosRef.current = latestPosRef.current;
    nativeBridge.updatePlaybackState({
      title: currentTrack?.title,
      artist: currentTrack?.artist,
      station: currentStation?.name,
      thumbnail: currentTrack?.thumbnail,
      isPlaying,
      isLoading,
      duration,
      position: latestPosRef.current
    });
  }, [currentTrack?.id, currentTrack?.title, currentTrack?.artist, currentTrack?.thumbnail, currentStation?.name, isPlaying, isLoading, duration]);

  useEffect(() => {
    if (!nativeBridge.isAndroidApp()) return;
    if (Math.abs(currentTime - lastSyncedPosRef.current) >= 4) {
      lastSyncedPosRef.current = currentTime;
      nativeBridge.updatePlaybackPosition({
        isPlaying,
        isLoading,
        duration,
        position: currentTime
      });
    }
  }, [currentTime, isPlaying, isLoading, duration]);

  // Register Android Native Notification -> JS Action Bridge
  useEffect(() => {
    if (typeof window === 'undefined') return;
    window.__viberrNativeAction = (action, value) => {
      if (action === 'play') play();
      else if (action === 'pause') pause();
      else if (action === 'toggle') togglePlay();
      else if (action === 'next') handleNextTrack();
      else if (action === 'prev') handlePrevTrack();
      else if (action === 'seek' && typeof value === 'number') seek(value);
    };
    window.__viberrOfflineUpdated = () => {
      offlineStore.notify();
    };
    return () => {
      delete window.__viberrNativeAction;
      delete window.__viberrOfflineUpdated;
    };
  }, [play, pause, togglePlay, handleNextTrack, handlePrevTrack, seek]);

  const handleToggleLike = useCallback((track) => {
    const target = track || currentTrack;
    if (!target) return;
    const nowLiked = toggleLike(target);
    if (nowLiked) {
      setTasteProfile((prev) => {
        const next = recordTasteSignal(prev, {
          track: target,
          stationId: target.stationId || currentStation?.id,
          weight: 3
        });
        saveTasteProfile(next);
        return next;
      });
    }
    showToast(nowLiked ? `Saved "${target.title}" to My Vault` : `Removed "${target.title}" from My Vault`);
    return nowLiked;
  }, [currentTrack, currentStation?.id, toggleLike, showToast]);

  const handlePlayNext = useCallback((track) => {
    if (!track) return;
    playNextInUserQueue(track);
    showToast(`"${track.title}" set to Play Next`);
  }, [playNextInUserQueue, showToast]);

  const handleAddToQueue = useCallback((track) => {
    if (!track) return;
    addToUserQueue(track);
    showToast(`Added "${track.title}" to Up Next`);
  }, [addToUserQueue, showToast]);

  const spawnRadioFeed = useCallback(async (track) => {
    const seedTrack = track || currentTrack;
    if (!seedTrack) {
      showToast('Select a track to spawn radio feed');
      return;
    }
    showToast(`Generating Smart Radio for "${seedTrack.title}"...`);
    try {
      const related = await streamResolver.getRelatedTracks(seedTrack, history);
      if (related && related.length > 0) {
        const radioTracks = [seedTrack, ...related.filter((t) => t.id !== seedTrack.id)];
        setStationTracks(radioTracks, true);
        showToast(`Radio active: ${related.length} tracks queued`);
      } else {
        showToast('Radio generator found no immediate matches');
      }
    } catch (e) {
      showToast('Radio generation offline');
    }
  }, [currentTrack, history, showToast, setStationTracks]);

  const handleToggleMinimalMode = useCallback(() => {
    setIsMinimalMode((prev) => {
      const next = !prev;
      showToast(next ? 'Zen Minimal Mode Active' : 'Full Studio View Restored');
      return next;
    });
  }, [showToast]);

  // Handle Opening Always-On-Top Floating Mini Player (PiP)
  const handleOpenPip = useCallback(async () => {
    if (isPipActive) {
      closePip();
      setPipContainer(null);
      showToast('Floating Player Closed');
      return;
    }

    const root = await openFloatingMiniPlayer({
      currentTrack,
      currentStation,
      isPlaying
    });
    if (root) {
      setPipContainer(root);
      showToast('Always-On-Top Floating Player Active');
    } else {
      showToast('Mini Player Opened');
    }
  }, [isPipActive, closePip, openFloatingMiniPlayer, currentTrack, currentStation, isPlaying, showToast]);

  // Handle station switching
  const handleSelectStation = useCallback((newStation) => {
    setCurrentStation(newStation);
    setCurrentAudioSource(AUDIO_SOURCES[0]);
    const songs = newStation.songs || [];
    const randomIdx = songs.length > 1 ? Math.floor(Math.random() * songs.length) : 0;
    setStationTracks(songs, true, randomIdx);
    showToast(`Tuned into ${newStation.name}`);
  }, [setStationTracks, showToast]);

  // Handle Audio Source Switching
  const handleSelectAudioSource = useCallback((source) => {
    setCurrentAudioSource(source);
    if (source.id === 'viberr-cdn') {
      const songs = currentStation.songs || [];
      const randomIdx = songs.length > 1 ? Math.floor(Math.random() * songs.length) : 0;
      setStationTracks(songs, true, randomIdx);
      showToast(`Playing ${currentStation.name}`);
    } else {
      setLiveStreamSource(source);
      showToast(`Tuned into ${source.name}`);
    }
  }, [currentStation, setStationTracks, setLiveStreamSource, showToast]);

  // Handle Station Sharing
  const handleShareStation = useCallback(async () => {
    const success = await copyShareLink(currentStation.slug);
    if (success) {
      showToast('Viberr link copied to clipboard');
    }
  }, [currentStation, showToast]);

  // Fullscreen Screensaver Handler
  const setSleepTimer = useCallback(
    (minutes) => {
      const m = Number(minutes) || 0;
      setSleepTimerMinutes(m);
      setSleepTimerRemainingSec(m > 0 ? m * 60 : 0);
      showToast(m > 0 ? `Sleep timer set for ${m} min` : 'Sleep timer turned off');
    },
    [showToast]
  );

  useEffect(() => {
    if (sleepTimerRemainingSec <= 0) return;
    const timer = setInterval(() => {
      setSleepTimerRemainingSec((prev) => {
        if (prev <= 1) {
          pause();
          setSleepTimerMinutes(0);
          showToast('Sleep timer ended — playback paused');
          nativeBridge.notifyEvent('Sleep Timer', 'Playback paused');
          return 0;
        }
        return prev - 1;
      });
    }, 1000);
    return () => clearInterval(timer);
  }, [sleepTimerRemainingSec, pause, showToast]);

  const handleToggleFullscreen = useCallback(() => {
    if (!document.fullscreenElement) {
      document.documentElement.requestFullscreen().then(() => {
        setIsFullscreen(true);
      }).catch(() => {
        setIsFullscreen(true);
      });
    } else {
      if (document.exitFullscreen) {
        document.exitFullscreen().then(() => {
          setIsFullscreen(false);
        }).catch(() => {
          setIsFullscreen(false);
        });
      }
    }
  }, []);

  const value = useMemo(() => ({
    currentStation,
    currentAudioSource,
    audioQuality,
    setAudioQuality,
    isPlaylistOpen,
    setIsPlaylistOpen,
    isShortcutsOpen,
    setIsShortcutsOpen,
    isSupportOpen,
    setIsSupportOpen,
    isAudioSourceOpen,
    setIsAudioSourceOpen,
    isAmbientOpen,
    setIsAmbientOpen,
    isGlobalSearchOpen,
    setIsGlobalSearchOpen,
    isPluginsOpen,
    setIsPluginsOpen,
    isOnboardingOpen,
    setIsOnboardingOpen,
    isSettingsOpen,
    setIsSettingsOpen,
    isNowPlayingOpen,
    setIsNowPlayingOpen,
    sleepTimerMinutes,
    sleepTimerRemainingSec,
    setSleepTimer,
    isRainVisualEnabled,
    setIsRainVisualEnabled,
    isFullscreen,
    isMinimalMode,
    pipContainer,
    setPipContainer,
    activeEffects,
    toggleEffect,
    setEffectVolume,
    isAdVisible,
    adCycleId,
    dismissAd,
    toastMsg,
    isToastVisible,
    showToast,
    isPipActive,
    handleOpenPip,
    closePip,
    currentTrack,
    currentTrackIndex,
    tracks,
    isPlaying,
    currentTime,
    duration,
    buffered,
    volume,
    isMuted,
    isShuffled,
    repeatMode,
    isLoading,
    isLiveStream,
    togglePlay,
    handleNextTrack,
    handlePrevTrack,
    selectTrack,
    seek,
    changeVolume,
    toggleMute,
    toggleShuffle,
    cycleRepeatMode,
    setStationTracks,
    setLiveStreamSource,
    playDirectTrack,
    userQueue,
    addToUserQueue,
    playNextInUserQueue,
    removeFromUserQueue,
    clearUserQueue,
    handlePlayNext,
    handleAddToQueue,
    preloadTrack,
    recommendations,
    refreshRecommendations,
    resetTasteProfile,
    offlineTracks,
    activeDownloads,
    isTrackOffline,
    getTrackDownloadState,
    downloadTrackForOffline,
    cancelDownload,
    retryDownload,
    importLocalAudioFiles,
    deleteOfflineTrack,
    clearOfflineLibrary,
    vaultTracks,
    isLiked,
    toggleLike,
    handleToggleLike,
    clearVault,
    exportVault: exportFullArchive,
    importVault: importFullArchive,
    vaultCount,
    nodeId,
    playlists,
    createPlaylist,
    deletePlaylist,
    renamePlaylist,
    addTrackToPlaylist,
    removeTrackFromPlaylist,
    cratesCount,
    history,
    recordHistory,
    clearHistory,
    generateShareUrl,
    decodeShareUrl,
    exportFullArchive,
    importFullArchive,
    openAddToPlaylist,
    spawnRadioFeed,
    frequencies,
    audioLevel,
    onlineCount,
    eqPreset,
    eqBandGains,
    eqPreampGain,
    isEqEnabled,
    dspActive,
    handleSelectEqPreset,
    handleSetBandGain,
    handleSetPreampGain,
    handleToggleEq,
    handleResetEq,
    handleSelectStation,
    handleSelectAudioSource,
    handleShareStation,
    handleToggleFullscreen,
    handleToggleMinimalMode
  }), [
    currentStation,
    currentAudioSource,
    audioQuality,
    isPlaylistOpen,
    isShortcutsOpen,
    isSupportOpen,
    isAudioSourceOpen,
    isAmbientOpen,
    isGlobalSearchOpen,
    isPluginsOpen,
    isOnboardingOpen,
    isSettingsOpen,
    isNowPlayingOpen,
    sleepTimerMinutes,
    sleepTimerRemainingSec,
    setSleepTimer,
    isRainVisualEnabled,
    isFullscreen,
    isMinimalMode,
    pipContainer,
    activeEffects,
    toggleEffect,
    setEffectVolume,
    isAdVisible,
    adCycleId,
    dismissAd,
    toastMsg,
    isToastVisible,
    showToast,
    isPipActive,
    handleOpenPip,
    closePip,
    currentTrack,
    currentTrackIndex,
    tracks,
    isPlaying,
    currentTime,
    duration,
    buffered,
    volume,
    isMuted,
    isShuffled,
    repeatMode,
    isLoading,
    isLiveStream,
    togglePlay,
    play,
    pause,
    handleNextTrack,
    handlePrevTrack,
    selectTrack,
    seek,
    changeVolume,
    toggleMute,
    toggleShuffle,
    cycleRepeatMode,
    setStationTracks,
    setLiveStreamSource,
    playDirectTrack,
    userQueue,
    addToUserQueue,
    playNextInUserQueue,
    removeFromUserQueue,
    clearUserQueue,
    handlePlayNext,
    handleAddToQueue,
    preloadTrack,
    recommendations,
    refreshRecommendations,
    resetTasteProfile,
    offlineTracks,
    activeDownloads,
    isTrackOffline,
    getTrackDownloadState,
    downloadTrackForOffline,
    cancelDownload,
    retryDownload,
    importLocalAudioFiles,
    deleteOfflineTrack,
    clearOfflineLibrary,
    vaultTracks,
    isLiked,
    toggleLike,
    handleToggleLike,
    clearVault,
    vaultCount,
    nodeId,
    playlists,
    createPlaylist,
    deletePlaylist,
    renamePlaylist,
    addTrackToPlaylist,
    removeTrackFromPlaylist,
    cratesCount,
    history,
    recordHistory,
    clearHistory,
    generateShareUrl,
    decodeShareUrl,
    exportFullArchive,
    importFullArchive,
    openAddToPlaylist,
    spawnRadioFeed,
    frequencies,
    audioLevel,
    onlineCount,
    eqPreset,
    eqBandGains,
    eqPreampGain,
    isEqEnabled,
    dspActive,
    handleSelectEqPreset,
    handleSetBandGain,
    handleSetPreampGain,
    handleToggleEq,
    handleResetEq,
    handleSelectStation,
    handleSelectAudioSource,
    handleShareStation,
    handleToggleFullscreen,
    handleToggleMinimalMode
  ]);

  return (
    <AudioContext.Provider value={value}>
      {children}
      <AddToPlaylistModal
        isOpen={isAddToPlaylistOpen}
        onClose={() => setIsAddToPlaylistOpen(false)}
        track={trackForPlaylist}
      />
      <SharedCrateModal />
    </AudioContext.Provider>
  );
}

export function useAudio() {
  const context = useContext(AudioContext);
  if (!context) {
    throw new Error('useAudio must be used within an AudioProvider');
  }
  return context;
}
