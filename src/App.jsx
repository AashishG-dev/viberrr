import React, { useState, lazy, Suspense, useEffect } from 'react';
import { BrowserRouter, Routes, Route, useNavigate } from 'react-router-dom';
import { AudioProvider, useAudio } from './context/AudioContext';
import { STATIONS } from './data/stationsData';
import TopHeader from './components/TopHeader';
import AppSidebar from './components/AppSidebar';
import PlayerBar from './components/PlayerBar';
import FloatingMiniPlayer from './components/FloatingMiniPlayer';
import PlaylistModal from './components/PlaylistModal';
import ShortcutsModal from './components/ShortcutsModal';
import SupporterModal from './components/SupporterModal';
import AudioSourceModal from './components/AudioSourceModal';
import AmbientEffectsModal from './components/AmbientEffectsModal';
import AtmosphericOverlay from './components/AtmosphericOverlay';
import GlobalSearchModal from './components/GlobalSearchModal';
import PluginsModal from './components/PluginsModal';
import SettingsModal from './components/SettingsModal';
import NowPlayingModal from './components/NowPlayingModal';
import RightQueueSidebar from './components/RightQueueSidebar';
import Toast from './components/Toast';
import ErrorBoundary from './components/ErrorBoundary';
import SecurityThreatModal from './components/SecurityThreatModal';
import { Loader2 } from 'lucide-react';

// Code-split multi-page routes for peak performance
const HomePage = lazy(() => import('./pages/HomePage'));
const ExplorePage = lazy(() => import('./pages/ExplorePage'));
const PluginsPage = lazy(() => import('./pages/PluginsPage'));
const LibraryPage = lazy(() => import('./pages/LibraryPage'));
const EqualizerPage = lazy(() => import('./pages/EqualizerPage'));
const AboutPage = lazy(() => import('./pages/AboutPage'));
const NotFoundPage = lazy(() => import('./pages/NotFoundPage'));

function AppContent() {
  const [isQueueSidebarOpen, setIsQueueSidebarOpen] = useState(false);
  const {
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
    isLoading,
    togglePlay,
    handleNextTrack,
    handlePrevTrack,
    selectTrack,
    seek,
    changeVolume,
    toggleMute,
    toggleShuffle,
    playDirectTrack,
    onlineCount,
    handleSelectStation,
    handleSelectAudioSource,
    handleShareStation,
    handleToggleFullscreen,
    handleToggleMinimalMode
  } = useAudio();

  // Keyboard Shortcuts Listener
  useEffect(() => {
    const handleKeyDown = (e) => {
      if (['INPUT', 'TEXTAREA'].includes(e.target.tagName)) {
        if (e.key === 'Escape') {
          e.target.blur();
          setIsPlaylistOpen(false);
          setIsShortcutsOpen(false);
          setIsSupportOpen(false);
          setIsAudioSourceOpen(false);
          setIsGlobalSearchOpen(false);
          setIsPluginsOpen(false);
          setIsQueueSidebarOpen(false);
        }
        return;
      }

      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') {
        e.preventDefault();
        setIsGlobalSearchOpen((prev) => !prev);
        return;
      }

      // Number keys 1-6 direct channel hopping
      if (e.key >= '1' && e.key <= '6') {
        const targetIdx = parseInt(e.key, 10) - 1;
        const channelIds = [
          'dhh-drips',
          'phonk-drift',
          'dil-ke-paas-wale-gaane',
          'soft-lofi',
          'speed-up-nightcore',
          'slowed-reverb-3am'
        ];
        const targetId = channelIds[targetIdx];
        if (targetId) {
          const targetStation = STATIONS.find((s) => s.id === targetId);
          if (targetStation) {
            handleSelectStation(targetStation);
            showToast(`Direct Hop: ${targetStation.name}`);
          }
        }
        return;
      }

      switch (e.key.toLowerCase()) {
        case ' ':
          e.preventDefault();
          togglePlay();
          break;
        case '/':
          e.preventDefault();
          setIsGlobalSearchOpen(true);
          break;
        case 'q':
          e.preventDefault();
          setIsQueueSidebarOpen((prev) => !prev);
          break;
        case 's':
          e.preventDefault();
          handleNextTrack();
          showToast('Hopped to Next Track');
          break;
        case 'a':
          e.preventDefault();
          setIsAmbientOpen((prev) => !prev);
          break;
        case 'z':
          e.preventDefault();
          handleToggleMinimalMode();
          break;
        case 'x':
          e.preventDefault();
          handleOpenPip();
          break;
        case 'n':
          e.preventDefault();
          handleNextTrack();
          break;
        case 'p':
          e.preventDefault();
          handlePrevTrack();
          break;
        case 'm':
          e.preventDefault();
          toggleMute();
          showToast(!isMuted ? 'Audio Muted' : 'Audio Unmuted');
          break;
        case 'f':
          e.preventDefault();
          handleToggleFullscreen();
          break;
        case '?':
          e.preventDefault();
          setIsShortcutsOpen(true);
          break;
        case 'escape':
          setIsPlaylistOpen(false);
          setIsShortcutsOpen(false);
          setIsSupportOpen(false);
          setIsAudioSourceOpen(false);
          setIsAmbientOpen(false);
          setIsGlobalSearchOpen(false);
          setIsPluginsOpen(false);
          setIsQueueSidebarOpen(false);
          break;
        default:
          break;
      }
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [
    togglePlay,
    handleSelectStation,
    handleToggleMinimalMode,
    handleOpenPip,
    handleNextTrack,
    handlePrevTrack,
    toggleMute,
    isMuted,
    handleToggleFullscreen,
    showToast
  ]);

  // Standalone Popup Window Mode (?mode=mini)
  if (isMinimalMode) {
    return (
      <main className="w-full h-screen bg-[#07070a] overflow-hidden select-none flex flex-col">
        <FloatingMiniPlayer
          currentTrack={currentTrack}
          isPlaying={isPlaying}
          isLoading={isLoading}
          currentTime={currentTime}
          duration={duration}
          buffered={buffered}
          isShuffled={isShuffled}
          volume={volume}
          isMuted={isMuted}
          currentStation={currentStation}
          onTogglePlay={togglePlay}
          onNextTrack={handleNextTrack}
          onPrevTrack={handlePrevTrack}
          onToggleShuffle={toggleShuffle}
          onSeek={seek}
          onToggleMute={toggleMute}
          onClose={() => window.close()}
        />
      </main>
    );
  }

  return (
    <main
      className={`w-full min-h-screen relative bg-[#09090b] select-none text-zinc-100 flex ${
        isFullscreen ? 'cursor-none' : ''
      }`}
      role="application"
      aria-label="Viberr Music Studio"
    >
      {/* Ambient Visual Layer (only when user enables rain/ambient visuals) */}
      {(isRainVisualEnabled || Object.values(activeEffects || {}).some((v) => v > 0)) && (
        <AtmosphericOverlay
          activeEffects={activeEffects}
          isRainVisualEnabled={isRainVisualEnabled}
        />
      )}

      {/* Left Sidebar Navigation */}
      {!isMinimalMode && (
        <AppSidebar onOpenSearch={() => setIsGlobalSearchOpen(true)} />
      )}

      {/* Main Content Column */}
      <div className="flex-1 min-w-0 flex flex-col min-h-screen">
        {/* Top Utility Header */}
        {!isMinimalMode && (
          <TopHeader
            currentStation={currentStation}
            onSelectStation={handleSelectStation}
            onOpenAudioSource={() => setIsAudioSourceOpen(true)}
            onOpenAmbientFx={() => setIsAmbientOpen(true)}
            onOpenGlobalSearch={() => setIsGlobalSearchOpen(true)}
            onOpenSettings={() => setIsSettingsOpen(true)}
            onToggleQueue={() => setIsQueueSidebarOpen((prev) => !prev)}
            isQueueOpen={isQueueSidebarOpen}
            currentAudioSource={currentAudioSource}
          />
        )}

        {/* Multi-Page Routes */}
        <div className="flex-1 w-full">
          <Suspense
            fallback={
              <div className="min-h-[65vh] flex flex-col items-center justify-center gap-3 text-zinc-400 text-xs">
                <div className="w-10 h-10 rounded-xl bg-white/[0.06] border border-white/[0.1] flex items-center justify-center animate-pulse">
                  <Loader2 className="w-5 h-5 animate-spin text-zinc-200" />
                </div>
                <span className="animate-pulse tracking-wide">Loading studio...</span>
              </div>
            }
          >
            <Routes>
              <Route path="/" element={<HomePage />} />
              <Route path="/index.html" element={<HomePage />} />
              <Route path="/explore" element={<ExplorePage />} />
              <Route path="/plugins" element={<PluginsPage />} />
              <Route path="/library" element={<LibraryPage />} />
              <Route path="/equalizer" element={<EqualizerPage />} />
              <Route path="/about" element={<AboutPage />} />
              <Route path="*" element={<NotFoundPage />} />
            </Routes>
          </Suspense>
        </div>
      </div>

      {/* Persistent Bottom Player Bar */}
      <PlayerBar
        currentTrack={currentTrack}
        isPlaying={isPlaying}
        isLoading={isLoading}
        currentTime={currentTime}
        duration={duration}
        buffered={buffered}
        isShuffled={isShuffled}
        onTogglePlay={togglePlay}
        onNextTrack={handleNextTrack}
        onPrevTrack={handlePrevTrack}
        onToggleShuffle={toggleShuffle}
        onSeek={seek}
        onOpenPlaylist={() => setIsPlaylistOpen(true)}
        onOpenAudioSource={() => setIsAudioSourceOpen(true)}
        onOpenAmbientFx={() => setIsAmbientOpen(true)}
        onShareStation={handleShareStation}
        currentAudioSource={currentAudioSource}
        isMinimalMode={isMinimalMode}
        onToggleMinimalMode={handleToggleMinimalMode}
        onOpenFloatingMiniPlayer={handleOpenPip}
        isPipActive={isPipActive}
        volume={volume}
        isMuted={isMuted}
        onChangeVolume={changeVolume}
        onToggleMute={toggleMute}
      />

      {/* Modals & Dialogs */}
      <PlaylistModal
        isOpen={isPlaylistOpen}
        onClose={() => setIsPlaylistOpen(false)}
        station={currentStation}
        tracks={tracks}
        currentTrack={currentTrack}
        currentTrackIndex={currentTrackIndex}
        isPlaying={isPlaying}
        onSelectTrack={selectTrack}
      />

      <ShortcutsModal
        isOpen={isShortcutsOpen}
        onClose={() => setIsShortcutsOpen(false)}
      />

      <SupporterModal
        isOpen={isSupportOpen}
        onClose={() => setIsSupportOpen(false)}
      />

      <AudioSourceModal
        isOpen={isAudioSourceOpen}
        onClose={() => setIsAudioSourceOpen(false)}
        currentSourceId={currentAudioSource.id}
        onSelectSource={handleSelectAudioSource}
        currentQuality={audioQuality}
        onChangeQuality={(q) => {
          setAudioQuality(q);
          showToast(`Bitrate set to ${q.toUpperCase()}`);
        }}
      />

      <AmbientEffectsModal
        isOpen={isAmbientOpen}
        onClose={() => setIsAmbientOpen(false)}
        activeEffects={activeEffects}
        onToggleEffect={toggleEffect}
        onSetEffectVolume={setEffectVolume}
        isRainVisualEnabled={isRainVisualEnabled}
        onToggleRainVisual={() => setIsRainVisualEnabled((prev) => !prev)}
      />

      <GlobalSearchModal
        isOpen={isGlobalSearchOpen}
        onClose={() => setIsGlobalSearchOpen(false)}
        onPlayTrack={(track) => {
          playDirectTrack(track);
          showToast(`Now Playing: ${track.title}`);
        }}
        onSelectStation={handleSelectStation}
      />

      <PluginsModal
        isOpen={isPluginsOpen}
        onClose={() => setIsPluginsOpen(false)}
      />

      <SettingsModal
        isOpen={isSettingsOpen}
        onClose={() => setIsSettingsOpen(false)}
      />

      <NowPlayingModal
        isOpen={isNowPlayingOpen}
        onClose={() => setIsNowPlayingOpen(false)}
      />

      {/* Right Side Queue & Playlist Slide-out Drawer */}
      <RightQueueSidebar
        isOpen={isQueueSidebarOpen}
        onToggle={() => setIsQueueSidebarOpen((prev) => !prev)}
        onClose={() => setIsQueueSidebarOpen(false)}
      />

      {/* Always-On-Top Document PiP Floating Window Portal */}
      {pipContainer && (
        <FloatingMiniPlayer
          container={pipContainer}
          currentTrack={currentTrack}
          isPlaying={isPlaying}
          isLoading={isLoading}
          currentTime={currentTime}
          duration={duration}
          buffered={buffered}
          isShuffled={isShuffled}
          volume={volume}
          isMuted={isMuted}
          currentStation={currentStation}
          onTogglePlay={togglePlay}
          onNextTrack={handleNextTrack}
          onPrevTrack={handlePrevTrack}
          onToggleShuffle={toggleShuffle}
          onSeek={seek}
          onToggleMute={toggleMute}
          onClose={closePip}
        />
      )}

      {/* Security Threat Interception Modal */}
      <SecurityThreatModal />

      {/* Action Toast Feedback */}
      <Toast
        message={toastMsg}
        isVisible={isToastVisible}
      />
    </main>
  );
}

export default function App() {
  return (
    <ErrorBoundary>
      <BrowserRouter>
        <AudioProvider>
          <AppContent />
        </AudioProvider>
      </BrowserRouter>
    </ErrorBoundary>
  );
}
