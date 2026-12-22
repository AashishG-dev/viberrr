import React, { useRef } from 'react';
import { useNavigate } from 'react-router-dom';
import {
  Play,
  Pause,
  SkipBack,
  SkipForward,
  Volume2,
  VolumeX,
  Shuffle,
  Sliders,
  ListMusic,
  PictureInPicture2,
  Heart,
  Sparkles,
  Download,
  Check
} from 'lucide-react';
import { formatTime } from '../utils/formatters';
import { useAudio } from '../context/AudioContext';

export default function PlayerBar({
  currentTrack,
  isPlaying,
  isLoading,
  currentTime,
  duration,
  buffered = 0,
  isShuffled,
  onTogglePlay,
  onNextTrack,
  onPrevTrack,
  onToggleShuffle,
  onSeek,
  onOpenPlaylist,
  onOpenFloatingMiniPlayer,
  isPipActive = false,
  volume = 0.8,
  isMuted = false,
  onChangeVolume,
  onToggleMute
}) {
  const navigate = useNavigate();
  const {
    isLiked,
    handleToggleLike,
    userQueue,
    spawnRadioFeed,
    isTrackOffline,
    getTrackDownloadState,
    downloadTrackForOffline,
    cancelDownload,
    setIsNowPlayingOpen
  } = useAudio();
  const liked = isLiked(currentTrack?.id || currentTrack?.title);
  const downloaded = isTrackOffline(currentTrack?.id);
  const downloadState = getTrackDownloadState?.(currentTrack?.id);

  const scrubBarRef = useRef(null);
  const safeDuration = duration > 0 ? duration : 100;
  const progressPercent = Math.min(100, Math.max(0, (currentTime / safeDuration) * 100));
  const bufferedPercent = Math.min(100, Math.max(0, (buffered <= 1 ? buffered * 100 : (buffered / safeDuration) * 100)));

  const handleScrubClick = (e) => {
    if (!scrubBarRef.current || duration <= 0) return;
    const rect = scrubBarRef.current.getBoundingClientRect();
    const pos = Math.max(0, Math.min(1, (e.clientX - rect.left) / rect.width));
    onSeek(pos * duration);
  };

  const handleVolumeClick = (e) => {
    if (!onChangeVolume) return;
    const rect = e.currentTarget.getBoundingClientRect();
    const clickX = e.clientX - rect.left;
    const newVol = Math.max(0, Math.min(1, clickX / rect.width));
    onChangeVolume(newVol);
  };

  const currentVol = isMuted ? 0 : (volume !== undefined ? volume : 0.8);

  return (
    <aside className="fixed bottom-[calc(3.5rem+env(safe-area-inset-bottom,0px))] left-0 right-0 md:bottom-4 md:left-64 lg:left-68 md:right-6 md:max-w-[780px] md:mx-auto z-40 bg-[#0d0d11]/92 backdrop-blur-2xl border-t md:border border-white/[0.1] md:rounded-2xl md:shadow-[0_16px_48px_rgba(0,0,0,0.75)] select-none">
      {/* Top Edge-to-Edge Seek Bar on Mobile */}
      <div
        onClick={handleScrubClick}
        className="md:hidden absolute top-0 left-0 right-0 h-[3px] bg-white/10 cursor-pointer"
        title="Seek Position"
      >
        <div
          className="h-full bg-white transition-all"
          style={{ width: `${progressPercent}%` }}
        />
      </div>

      <div className="w-full px-2.5 sm:px-5 h-[72px] md:h-[74px] flex items-center justify-between gap-2 sm:gap-3 md:gap-4">
        {/* Left: Track Info (Tap to open Fullscreen Bloomee-style Player) */}
        <div
          onClick={() => currentTrack && setIsNowPlayingOpen?.(true)}
          className="flex items-center gap-2 sm:gap-2.5 min-w-0 flex-1 md:flex-initial md:w-44 lg:w-56 cursor-pointer group"
          title="Open Now Playing"
        >
          <div className="w-9 h-9 lg:w-11 lg:h-11 rounded-lg bg-zinc-900 border border-white/[0.08] flex-shrink-0 overflow-hidden">
            <img
              src={currentTrack?.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
              alt={currentTrack?.title || 'Track Artwork'}
              className="w-full h-full object-cover group-hover:scale-105 transition-transform"
              onError={(e) => {
                e.target.src = 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80';
              }}
            />
          </div>

          <div className="flex flex-col min-w-0 flex-1">
            <span className="text-sm font-medium text-zinc-100 truncate leading-snug">
              {currentTrack?.title || 'Select a track'}
            </span>
            <span className="text-xs text-zinc-400 truncate">
              {currentTrack?.artist || 'Viberr'}
            </span>
          </div>

          {currentTrack && (
            <div
              onClick={(e) => e.stopPropagation()}
              className="flex items-center gap-0.5 flex-shrink-0"
            >
              <button
                onClick={() => handleToggleLike(currentTrack)}
                className={`p-1.5 rounded-lg transition-colors cursor-pointer ${
                  liked
                    ? 'text-rose-400 hover:text-rose-300'
                    : 'text-zinc-500 hover:text-zinc-200'
                }`}
                title={liked ? 'Remove from Vault' : 'Save to Vault'}
                aria-label={liked ? 'Liked' : 'Like'}
              >
                <Heart className={`w-4 h-4 ${liked ? 'fill-current' : ''}`} />
              </button>
              {!currentTrack.isLive && (
                <button
                  onClick={() =>
                    downloadState?.status === 'downloading'
                      ? cancelDownload(currentTrack.id)
                      : downloadTrackForOffline(currentTrack)
                  }
                  className={`relative p-1.5 rounded-lg transition-colors cursor-pointer ${
                    downloadState?.status === 'downloading'
                      ? 'text-cyan-400 hover:text-rose-400'
                      : downloaded
                        ? 'text-emerald-400'
                        : 'text-zinc-500 hover:text-zinc-200'
                  }`}
                  title={
                    downloadState?.status === 'downloading'
                      ? `Downloading ${downloadState.progress}% (Click to cancel)`
                      : downloaded
                        ? 'Saved Offline'
                        : 'Download for Offline'
                  }
                  aria-label="Download for Offline"
                >
                  {downloadState?.status === 'downloading' ? (
                    <span className="flex items-center gap-1 text-[10px] font-mono font-semibold">
                      <span className="w-2.5 h-2.5 rounded-full border-2 border-cyan-400 border-t-transparent animate-spin" />
                      <span>{downloadState.progress}%</span>
                    </span>
                  ) : downloaded ? (
                    <Check className="w-4 h-4" />
                  ) : (
                    <Download className="w-4 h-4" />
                  )}
                </button>
              )}
            </div>
          )}
        </div>

        {/* Center: Transport Controls + Seekbar (Desktop) */}
        <div className="hidden md:flex flex-1 max-w-xl flex-col items-center gap-1.5">
          <div className="flex items-center gap-5">
            <button
              onClick={onToggleShuffle}
              className={`transition-colors cursor-pointer p-1 ${
                isShuffled ? 'text-emerald-400' : 'text-zinc-500 hover:text-zinc-200'
              }`}
              title={isShuffled ? 'Shuffle On' : 'Shuffle Off'}
              aria-label="Toggle Shuffle"
            >
              <Shuffle className="w-3.5 h-3.5" />
            </button>

            <button
              onClick={onPrevTrack}
              className="text-zinc-400 hover:text-white transition-colors cursor-pointer p-1"
              title="Previous (P)"
              aria-label="Previous Track"
            >
              <SkipBack className="w-4 h-4 fill-current" />
            </button>

            <button
              onClick={onTogglePlay}
              className="w-9 h-9 rounded-full bg-white hover:bg-zinc-200 text-black flex items-center justify-center transition-transform active:scale-95 cursor-pointer relative"
              title={isPlaying ? 'Pause (Space)' : 'Play (Space)'}
              aria-label={isPlaying ? 'Pause' : 'Play'}
            >
              {isPlaying ? (
                <Pause className="w-4 h-4 fill-current" />
              ) : (
                <Play className="w-4 h-4 fill-current ml-0.5" />
              )}
              {isLoading && (
                <span className="absolute -inset-1.5 rounded-full border-2 border-white/50 border-t-transparent animate-spin pointer-events-none" />
              )}
              {isLoading && (
                <span className="absolute -inset-2.5 rounded-full bg-white/15 animate-ping pointer-events-none" />
              )}
            </button>

            <button
              onClick={onNextTrack}
              className="text-zinc-400 hover:text-white transition-colors cursor-pointer p-1"
              title="Next (N)"
              aria-label="Next Track"
            >
              <SkipForward className="w-4 h-4 fill-current" />
            </button>

            <button
              onClick={() => spawnRadioFeed(currentTrack)}
              className="text-zinc-500 hover:text-zinc-200 transition-colors cursor-pointer p-1"
              title="Start Smart Radio from this track"
              aria-label="Start Smart Radio"
            >
              <Sparkles className="w-3.5 h-3.5" />
            </button>
          </div>

          <div className="w-full flex items-center gap-2.5">
            <span className="text-[11px] font-mono text-zinc-500 w-10 text-right tabular-nums">
              {formatTime(currentTime)}
            </span>

            <div
              ref={scrubBarRef}
              onClick={handleScrubClick}
              className="relative flex-1 h-1 bg-white/10 hover:h-1.5 rounded-full cursor-pointer transition-all group flex items-center overflow-hidden"
              title="Seek Position"
            >
              <div
                className="absolute left-0 top-0 bottom-0 bg-white/15 rounded-full"
                style={{ width: `${bufferedPercent}%` }}
              />
              <div
                className="absolute left-0 top-0 bottom-0 bg-white rounded-full transition-all"
                style={{ width: `${progressPercent}%` }}
              />
            </div>

            <span className="text-[11px] font-mono text-zinc-500 w-10 tabular-nums">
              {Number.isFinite(duration) && duration > 0 ? formatTime(duration) : 'LIVE'}
            </span>
          </div>
        </div>

        {/* Mobile Quick Controls */}
        <div className="flex md:hidden items-center gap-1.5 flex-shrink-0">
          <button
            onClick={onPrevTrack}
            className="p-2 text-zinc-400 hover:text-white cursor-pointer"
            aria-label="Previous"
          >
            <SkipBack className="w-4 h-4" />
          </button>
          <button
            onClick={onTogglePlay}
            className="w-9 h-9 rounded-full bg-white text-black flex items-center justify-center cursor-pointer relative"
            aria-label={isPlaying ? 'Pause' : 'Play'}
          >
            {isPlaying ? <Pause className="w-4 h-4 fill-current" /> : <Play className="w-4 h-4 fill-current ml-0.5" />}
            {isLoading && (
              <span className="absolute -inset-1 rounded-full border-2 border-white/40 border-t-white animate-spin pointer-events-none" />
            )}
          </button>
          <button
            onClick={onNextTrack}
            className="p-2 text-zinc-400 hover:text-white cursor-pointer"
            aria-label="Next"
          >
            <SkipForward className="w-4 h-4" />
          </button>
        </div>

        {/* Right: Utilities & Volume */}
        <div className="hidden md:flex items-center justify-end gap-1 md:w-auto lg:w-56 flex-shrink-0">
          <button
            onClick={onOpenPlaylist}
            className="relative p-2 rounded-lg text-zinc-400 hover:text-white hover:bg-white/[0.06] transition-colors cursor-pointer"
            title="Station Tracklist"
            aria-label="Station Tracklist"
          >
            <ListMusic className="w-4 h-4" />
            {userQueue?.length > 0 && (
              <span className="absolute top-1 right-1 w-1.5 h-1.5 rounded-full bg-emerald-400" />
            )}
          </button>

          <button
            onClick={() => navigate('/equalizer')}
            className="p-2 rounded-lg text-zinc-400 hover:text-white hover:bg-white/[0.06] transition-colors cursor-pointer"
            title="Equalizer"
            aria-label="Equalizer"
          >
            <Sliders className="w-4 h-4" />
          </button>

          <button
            onClick={onOpenFloatingMiniPlayer}
            className={`p-2 rounded-lg transition-colors cursor-pointer ${
              isPipActive
                ? 'text-white bg-white/[0.1]'
                : 'text-zinc-400 hover:text-white hover:bg-white/[0.06]'
            }`}
            title="Floating Mini Player (X)"
            aria-label="Floating Mini Player"
          >
            <PictureInPicture2 className="w-4 h-4" />
          </button>

          {/* Volume Slider */}
          <div className="flex items-center gap-2 pl-2">
            <button
              onClick={onToggleMute}
              className="text-zinc-400 hover:text-white transition-colors cursor-pointer"
              title="Mute (M)"
              aria-label={isMuted ? 'Unmute' : 'Mute'}
            >
              {isMuted || currentVol === 0 ? (
                <VolumeX className="w-4 h-4" />
              ) : (
                <Volume2 className="w-4 h-4" />
              )}
            </button>
            <div
              onClick={handleVolumeClick}
              className="hidden lg:block w-20 h-1 bg-white/15 hover:h-1.5 rounded-full cursor-pointer transition-all relative overflow-hidden"
              title={`Volume: ${Math.round(currentVol * 100)}%`}
            >
              <div
                className="h-full bg-zinc-200 rounded-full"
                style={{ width: `${currentVol * 100}%` }}
              />
            </div>
          </div>
        </div>
      </div>
    </aside>
  );
}
