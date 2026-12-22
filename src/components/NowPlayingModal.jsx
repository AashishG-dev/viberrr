import React, { useState, useEffect, useMemo, useRef } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import {
  ChevronDown,
  Play,
  Pause,
  SkipBack,
  SkipForward,
  Shuffle,
  Repeat,
  Repeat1,
  Heart,
  Download,
  Check,
  FolderPlus,
  Moon,
  ListMusic,
  Mic2,
  Disc3,
  Sliders,
  Trash2,
  Loader2
} from 'lucide-react';
import { useNavigate } from 'react-router-dom';
import { useAudio } from '../context/AudioContext';
import { formatTime } from '../utils/formatters';
import { fetchTrackLyrics } from '../services/lyrics/LyricsService';

const SLEEP_OPTIONS = [
  { label: 'Off', minutes: 0 },
  { label: '10m', minutes: 10 },
  { label: '15m', minutes: 15 },
  { label: '30m', minutes: 30 },
  { label: '45m', minutes: 45 },
  { label: '60m', minutes: 60 }
];

export default function NowPlayingModal({ isOpen, onClose }) {
  const navigate = useNavigate();
  const {
    currentTrack,
    currentStation,
    isPlaying,
    isLoading,
    currentTime,
    duration,
    isShuffled,
    repeatMode,
    cycleRepeatMode,
    togglePlay,
    handleNextTrack,
    handlePrevTrack,
    seek,
    toggleShuffle,
    isLiked,
    handleToggleLike,
    openAddToPlaylist,
    isTrackOffline,
    getTrackDownloadState,
    downloadTrackForOffline,
    cancelDownload,
    tracks,
    currentTrackIndex,
    userQueue,
    removeFromUserQueue,
    playDirectTrack,
    selectTrack,
    sleepTimerMinutes,
    sleepTimerRemainingSec,
    setSleepTimer
  } = useAudio();

  const [activeView, setActiveView] = useState('player'); // 'player' | 'lyrics' | 'queue'
  const [showTimerMenu, setShowTimerMenu] = useState(false);
  const [lyricsState, setLyricsState] = useState({ loading: false, synced: [], plain: '' });
  const activeLyricRef = useRef(null);

  const liked = isLiked(currentTrack?.id || currentTrack?.title);
  const downloaded = isTrackOffline(currentTrack?.id);
  const downloadState = getTrackDownloadState?.(currentTrack?.id);

  // Fetch lyrics when Lyrics tab is opened or track changes while open
  useEffect(() => {
    if (!isOpen || activeView !== 'lyrics' || !currentTrack?.title) return;
    let cancelled = false;
    setLyricsState({ loading: true, synced: [], plain: '' });
    fetchTrackLyrics(currentTrack).then((res) => {
      if (!cancelled) {
        setLyricsState({ loading: false, synced: res.synced || [], plain: res.plain || '' });
      }
    });
    return () => {
      cancelled = true;
    };
  }, [isOpen, activeView, currentTrack?.id, currentTrack?.title, currentTrack?.artist]);

  const activeLyricIdx = useMemo(() => {
    if (!lyricsState.synced.length) return -1;
    let idx = -1;
    for (let i = 0; i < lyricsState.synced.length; i++) {
      if (lyricsState.synced[i].time <= currentTime + 0.35) {
        idx = i;
      } else {
        break;
      }
    }
    return idx;
  }, [lyricsState.synced, currentTime]);

  useEffect(() => {
    if (activeView === 'lyrics' && activeLyricRef.current) {
      activeLyricRef.current.scrollIntoView({ behavior: 'smooth', block: 'center' });
    }
  }, [activeLyricIdx, activeView]);

  const safeDuration = duration > 0 ? duration : 100;
  const progressPct = Math.min(100, Math.max(0, (currentTime / safeDuration) * 100));
  const artworkUrl =
    currentTrack?.thumbnail ||
    'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=600&q=80';

  const handleSeekBarClick = (e) => {
    if (duration <= 0) return;
    const rect = e.currentTarget.getBoundingClientRect();
    const ratio = Math.max(0, Math.min(1, (e.clientX - rect.left) / rect.width));
    seek(ratio * duration);
  };

  const upcomingStationTracks = (tracks || [])
    .map((t, i) => ({ track: t, index: i }))
    .filter((item) => item.index > currentTrackIndex)
    .slice(0, 20);

  return (
    <AnimatePresence>
      {isOpen && currentTrack && (
        <motion.div
          key="now-playing-modal"
          initial={{ y: '100%', opacity: 0.6 }}
          animate={{ y: 0, opacity: 1 }}
          exit={{ y: '100%', opacity: 0.6 }}
          transition={{ type: 'spring', damping: 30, stiffness: 280 }}
          className="fixed inset-0 z-50 bg-[#09090b] text-zinc-100 flex flex-col overflow-hidden select-none"
        >
      {/* Bloomee-style Ambient Blurred Artwork Background */}
      <div className="absolute inset-0 pointer-events-none overflow-hidden">
        <img
          src={artworkUrl}
          alt=""
          className="w-full h-full object-cover scale-125 blur-3xl opacity-30 transition-all duration-700"
        />
        <div className="absolute inset-0 bg-gradient-to-b from-[#09090b]/70 via-[#09090b]/80 to-[#09090b]" />
      </div>

      {/* Top Header */}
      <div className="relative z-10 flex items-center justify-between px-4 sm:px-6 pt-[max(1rem,env(safe-area-inset-top))] pb-3">
        <button
          onClick={onClose}
          className="p-2 rounded-full bg-white/[0.06] hover:bg-white/[0.12] text-zinc-200 cursor-pointer"
          aria-label="Collapse player"
        >
          <ChevronDown className="w-5 h-5" />
        </button>

        <div className="text-center min-w-0 px-3">
          <div className="text-[10px] uppercase tracking-widest text-zinc-400 font-medium">
            Playing From
          </div>
          <div className="text-xs font-semibold text-white truncate max-w-[200px]">
            {currentStation?.name || 'Viberrr Studio'}
          </div>
        </div>

        <div className="flex items-center gap-1.5 relative">
          <button
            onClick={() => setShowTimerMenu((v) => !v)}
            className={`flex items-center gap-1 px-2.5 py-2 rounded-full text-xs cursor-pointer transition-colors ${
              sleepTimerMinutes > 0
                ? 'bg-cyan-500/20 text-cyan-300 border border-cyan-400/30'
                : 'bg-white/[0.06] hover:bg-white/[0.12] text-zinc-300'
            }`}
            title="Sleep Timer"
          >
            <Moon className="w-4 h-4" />
            {sleepTimerRemainingSec > 0 && (
              <span className="font-mono text-[10px]">
                {Math.ceil(sleepTimerRemainingSec / 60)}m
              </span>
            )}
          </button>

          {showTimerMenu && (
            <div className="absolute right-0 top-11 w-44 p-2 rounded-2xl bg-[#141418] border border-white/[0.1] shadow-2xl z-30 space-y-1">
              <div className="px-2 py-1 text-[10px] uppercase tracking-wider text-zinc-400 font-semibold">
                Sleep Timer
              </div>
              <div className="grid grid-cols-3 gap-1">
                {SLEEP_OPTIONS.map((opt) => (
                  <button
                    key={opt.minutes}
                    onClick={() => {
                      setSleepTimer(opt.minutes);
                      setShowTimerMenu(false);
                    }}
                    className={`py-1.5 rounded-lg text-xs font-medium cursor-pointer ${
                      sleepTimerMinutes === opt.minutes
                        ? 'bg-white text-black'
                        : 'bg-white/[0.05] text-zinc-300 hover:bg-white/[0.1]'
                    }`}
                  >
                    {opt.label}
                  </button>
                ))}
              </div>
            </div>
          )}
        </div>
      </div>

      {/* Mode Switcher: Player | Lyrics | Up Next */}
      <div className="relative z-10 flex items-center justify-center gap-1.5 px-4 pb-2">
        {[
          { id: 'player', label: 'Player', icon: Disc3 },
          { id: 'lyrics', label: 'Lyrics', icon: Mic2 },
          { id: 'queue', label: 'Up Next', icon: ListMusic }
        ].map((tab) => {
          const Icon = tab.icon;
          const active = activeView === tab.id;
          return (
            <button
              key={tab.id}
              onClick={() => setActiveView(tab.id)}
              className={`flex items-center gap-1.5 px-3.5 py-1.5 rounded-full text-xs font-medium cursor-pointer transition-colors ${
                active
                  ? 'bg-white text-black'
                  : 'bg-white/[0.06] text-zinc-300 hover:bg-white/[0.12]'
              }`}
            >
              <Icon className="w-3.5 h-3.5" />
              <span>{tab.label}</span>
            </button>
          );
        })}
      </div>

      {/* Main Body */}
      <div className="relative z-10 flex-1 overflow-y-auto px-5 sm:px-8 pb-[max(1.5rem,env(safe-area-inset-bottom))] flex flex-col justify-between max-w-xl w-full mx-auto">
        {activeView === 'player' && (
          <div className="flex-1 flex flex-col justify-evenly py-2 gap-4">
            {/* Artwork */}
            <div className="flex items-center justify-center py-2">
              <div
                className={`w-64 h-64 sm:w-72 sm:h-72 rounded-2xl overflow-hidden shadow-[0_24px_60px_rgba(0,0,0,0.75)] border border-white/[0.1] bg-zinc-900 transition-transform duration-500 ${
                  isPlaying ? 'scale-100' : 'scale-95 opacity-90'
                }`}
              >
                <img
                  src={artworkUrl}
                  alt={currentTrack.title}
                  className="w-full h-full object-cover"
                />
              </div>
            </div>

            {/* Track Info & Quick Actions */}
            <div className="space-y-4">
              <div className="flex items-start justify-between gap-3">
                <div className="min-w-0 flex-1">
                  <h2 className="font-space text-xl sm:text-2xl font-bold text-white truncate">
                    {currentTrack.title}
                  </h2>
                  <p className="text-sm text-zinc-300 truncate mt-0.5">
                    {currentTrack.artist}
                  </p>
                </div>
                <div className="flex items-center gap-1 flex-shrink-0">
                  <button
                    onClick={() => handleToggleLike(currentTrack)}
                    className={`p-2 rounded-full cursor-pointer ${
                      liked ? 'text-rose-400' : 'text-zinc-400 hover:text-white'
                    }`}
                    title="Like"
                  >
                    <Heart className={`w-5 h-5 ${liked ? 'fill-current' : ''}`} />
                  </button>
                  {!currentTrack.isLive && (
                    <button
                      onClick={() =>
                        downloadState?.status === 'downloading'
                          ? cancelDownload(currentTrack.id)
                          : downloadTrackForOffline(currentTrack)
                      }
                      className={`p-2 rounded-full cursor-pointer ${
                        downloadState?.status === 'downloading'
                          ? 'text-cyan-400'
                          : downloaded
                            ? 'text-emerald-400'
                            : 'text-zinc-400 hover:text-white'
                      }`}
                      title="Download Offline"
                    >
                      {downloadState?.status === 'downloading' ? (
                        <span className="text-xs font-mono font-bold">
                          {downloadState.progress}%
                        </span>
                      ) : downloaded ? (
                        <Check className="w-5 h-5" />
                      ) : (
                        <Download className="w-5 h-5" />
                      )}
                    </button>
                  )}
                  <button
                    onClick={() => openAddToPlaylist(currentTrack)}
                    className="p-2 rounded-full text-zinc-400 hover:text-white cursor-pointer"
                    title="Add to Playlist"
                  >
                    <FolderPlus className="w-5 h-5" />
                  </button>
                  <button
                    onClick={() => {
                      onClose();
                      navigate('/equalizer');
                    }}
                    className="p-2 rounded-full text-zinc-400 hover:text-white cursor-pointer"
                    title="Equalizer"
                  >
                    <Sliders className="w-5 h-5" />
                  </button>
                </div>
              </div>

              {/* Seek Bar */}
              <div className="space-y-1.5">
                <div
                  onClick={handleSeekBarClick}
                  className="w-full h-2 rounded-full bg-white/15 cursor-pointer overflow-hidden"
                >
                  <div
                    className="h-full bg-white rounded-full transition-all duration-150"
                    style={{ width: `${progressPct}%` }}
                  />
                </div>
                <div className="flex items-center justify-between text-[11px] font-mono text-zinc-400 tabular-nums">
                  <span>{formatTime(currentTime)}</span>
                  <span>{formatTime(duration)}</span>
                </div>
              </div>

              {/* Transport Controls */}
              <div className="flex items-center justify-between pt-1">
                <button
                  onClick={toggleShuffle}
                  className={`p-2.5 rounded-full cursor-pointer ${
                    isShuffled ? 'text-emerald-400' : 'text-zinc-400 hover:text-white'
                  }`}
                  title="Shuffle"
                >
                  <Shuffle className="w-5 h-5" />
                </button>

                <button
                  onClick={handlePrevTrack}
                  className="p-3 rounded-full text-zinc-100 hover:bg-white/[0.08] cursor-pointer"
                  title="Previous"
                >
                  <SkipBack className="w-6 h-6 fill-current" />
                </button>

                <button
                  onClick={togglePlay}
                  className="w-16 h-16 rounded-full bg-white text-black hover:bg-zinc-200 flex items-center justify-center shadow-xl cursor-pointer active:scale-95 transition-transform"
                  title={isPlaying ? 'Pause' : 'Play'}
                >
                  {isLoading ? (
                    <Loader2 className="w-7 h-7 animate-spin" />
                  ) : isPlaying ? (
                    <Pause className="w-7 h-7 fill-current" />
                  ) : (
                    <Play className="w-7 h-7 fill-current ml-0.5" />
                  )}
                </button>

                <button
                  onClick={handleNextTrack}
                  className="p-3 rounded-full text-zinc-100 hover:bg-white/[0.08] cursor-pointer"
                  title="Next"
                >
                  <SkipForward className="w-6 h-6 fill-current" />
                </button>

                <button
                  onClick={cycleRepeatMode}
                  className={`p-2.5 rounded-full cursor-pointer ${
                    repeatMode !== 'off' ? 'text-cyan-400' : 'text-zinc-400 hover:text-white'
                  }`}
                  title={`Repeat: ${repeatMode}`}
                >
                  {repeatMode === 'one' ? (
                    <Repeat1 className="w-5 h-5" />
                  ) : (
                    <Repeat className="w-5 h-5" />
                  )}
                </button>
              </div>
            </div>
          </div>
        )}

        {activeView === 'lyrics' && (
          <div className="flex-1 py-4 overflow-y-auto space-y-3">
            {lyricsState.loading ? (
              <div className="h-full flex flex-col items-center justify-center gap-3 text-zinc-400">
                <Loader2 className="w-6 h-6 animate-spin" />
                <span className="text-xs">Searching synced lyrics...</span>
              </div>
            ) : lyricsState.synced.length > 0 ? (
              <div className="space-y-4 py-8 text-center">
                {lyricsState.synced.map((line, i) => {
                  const isActive = i === activeLyricIdx;
                  return (
                    <p
                      key={`${line.time}_${i}`}
                      ref={isActive ? activeLyricRef : null}
                      onClick={() => seek(line.time)}
                      className={`text-base sm:text-lg font-medium transition-all duration-300 cursor-pointer px-3 ${
                        isActive
                          ? 'text-white scale-105 font-semibold'
                          : 'text-zinc-500 hover:text-zinc-300'
                      }`}
                    >
                      {line.text}
                    </p>
                  );
                })}
              </div>
            ) : lyricsState.plain ? (
              <pre className="whitespace-pre-wrap font-sans text-sm sm:text-base text-zinc-300 leading-relaxed text-center py-4">
                {lyricsState.plain}
              </pre>
            ) : (
              <div className="h-full flex flex-col items-center justify-center text-center gap-2 text-zinc-400">
                <Mic2 className="w-8 h-8 text-zinc-600" />
                <p className="text-sm font-medium text-zinc-300">No lyrics found for this track</p>
                <p className="text-xs text-zinc-500">
                  {currentTrack.title} — {currentTrack.artist}
                </p>
              </div>
            )}
          </div>
        )}

        {activeView === 'queue' && (
          <div className="flex-1 py-4 overflow-y-auto space-y-5">
            {userQueue?.length > 0 && (
              <div className="space-y-2">
                <div className="text-[11px] uppercase tracking-wider text-cyan-400 font-semibold">
                  Queued Next ({userQueue.length})
                </div>
                <div className="space-y-1">
                  {userQueue.map((t, idx) => (
                    <div
                      key={`${t.id}_${idx}`}
                      onClick={() => playDirectTrack(t, tracks)}
                      className="flex items-center gap-3 p-2.5 rounded-xl bg-white/[0.05] hover:bg-white/[0.1] cursor-pointer"
                    >
                      <img
                        src={t.thumbnail || artworkUrl}
                        alt=""
                        className="w-10 h-10 rounded-lg object-cover bg-zinc-900"
                      />
                      <div className="min-w-0 flex-1">
                        <div className="text-sm font-medium text-white truncate">{t.title}</div>
                        <div className="text-xs text-zinc-400 truncate">{t.artist}</div>
                      </div>
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          removeFromUserQueue(idx);
                        }}
                        className="p-1.5 text-zinc-400 hover:text-rose-400 cursor-pointer"
                      >
                        <Trash2 className="w-4 h-4" />
                      </button>
                    </div>
                  ))}
                </div>
              </div>
            )}

            <div className="space-y-2">
              <div className="text-[11px] uppercase tracking-wider text-zinc-400 font-semibold">
                Up Next in Station
              </div>
              <div className="space-y-1">
                {upcomingStationTracks.map(({ track: t, index }) => (
                  <div
                    key={`${t.id}_${index}`}
                    onClick={() => selectTrack(index)}
                    className="flex items-center gap-3 p-2.5 rounded-xl bg-white/[0.04] hover:bg-white/[0.08] cursor-pointer"
                  >
                    <img
                      src={t.thumbnail || artworkUrl}
                      alt=""
                      className="w-10 h-10 rounded-lg object-cover bg-zinc-900"
                    />
                    <div className="min-w-0 flex-1">
                      <div className="text-sm font-medium text-zinc-100 truncate">{t.title}</div>
                      <div className="text-xs text-zinc-400 truncate">{t.artist}</div>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>
        )}
      </div>
        </motion.div>
      )}
    </AnimatePresence>
  );
}
