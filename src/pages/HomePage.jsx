import React from 'react';
import { useNavigate } from 'react-router-dom';
import {
  Play,
  Pause,
  Heart,
  Plus,
  Sparkles,
  Radio,
  ArrowRight,
  Clock,
  FolderPlus,
  RefreshCw,
  Download,
  Check
} from 'lucide-react';
import { useAudio } from '../context/AudioContext';
import { formatTime } from '../utils/formatters';

function TrackTile({
  track,
  playlistContext,
  isCurrent,
  isPlaying,
  liked,
  downloaded,
  downloadState,
  onPlay,
  onPreload,
  onToggleLike,
  onPlayNext,
  onAddToPlaylist,
  onDownload,
  onCancelDownload
}) {
  return (
    <div
      onMouseEnter={() => onPreload?.(track)}
      onClick={() => onPlay(track, playlistContext)}
      className={`group rounded-xl p-3 transition-all cursor-pointer border ${
        isCurrent
          ? 'bg-white/[0.08] border-white/20'
          : 'bg-[#111114] hover:bg-[#18181d] border-white/[0.05] hover:border-white/[0.12]'
      }`}
    >
      <div className="relative aspect-square rounded-lg overflow-hidden bg-zinc-900 mb-3">
        <img
          src={track.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=400&q=80'}
          alt={track.title}
          loading="lazy"
          className="w-full h-full object-cover transition-transform duration-300 group-hover:scale-105"
          onError={(e) => {
            e.target.src = 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=400&q=80';
          }}
        />
        <button
          onClick={(e) => {
            e.stopPropagation();
            onPlay(track, playlistContext);
          }}
          className={`absolute bottom-2.5 right-2.5 w-10 h-10 rounded-full bg-white text-black shadow-xl flex items-center justify-center transition-all cursor-pointer ${
            isCurrent
              ? 'opacity-100 translate-y-0'
              : 'opacity-0 translate-y-1.5 group-hover:opacity-100 group-hover:translate-y-0'
          }`}
          aria-label={isCurrent && isPlaying ? 'Pause' : 'Play'}
        >
          {isCurrent && isPlaying ? (
            <Pause className="w-4 h-4 fill-current" />
          ) : (
            <Play className="w-4 h-4 fill-current ml-0.5" />
          )}
        </button>
      </div>

      <div className="min-w-0">
        <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
        <div className="text-xs text-zinc-400 truncate mt-0.5">{track.artist}</div>
        {track.recommendationReason && (
          <div className="text-[11px] text-zinc-500 truncate mt-1">
            {track.recommendationReason}
          </div>
        )}
      </div>

      <div className="flex items-center justify-between mt-2.5 pt-2 border-t border-white/[0.04] opacity-80 sm:opacity-60 group-hover:opacity-100 transition-opacity">
        <span className="text-[10px] font-mono text-zinc-500 tabular-nums">
          {track.duration ? formatTime(track.duration) : '3:30'}
        </span>
        <div className="flex items-center gap-1">
          <button
            onClick={(e) => {
              e.stopPropagation();
              onToggleLike(track);
            }}
            className={`p-1 rounded-md transition-colors cursor-pointer ${
              liked ? 'text-rose-400' : 'text-zinc-500 hover:text-white'
            }`}
            title={liked ? 'Saved in Vault' : 'Save to Vault'}
          >
            <Heart className={`w-3.5 h-3.5 ${liked ? 'fill-current' : ''}`} />
          </button>
          <button
            onClick={(e) => {
              e.stopPropagation();
              onPlayNext(track);
            }}
            className="p-1 rounded-md text-zinc-500 hover:text-white transition-colors cursor-pointer"
            title="Play Next"
          >
            <Plus className="w-3.5 h-3.5" />
          </button>
          <button
            onClick={(e) => {
              e.stopPropagation();
              if (downloadState?.status === 'downloading') {
                onCancelDownload?.(track.id);
              } else {
                onDownload?.(track);
              }
            }}
            className={`p-1 rounded-md transition-colors cursor-pointer ${
              downloadState?.status === 'downloading'
                ? 'text-cyan-400 hover:text-rose-400'
                : downloaded
                  ? 'text-emerald-400'
                  : 'text-zinc-500 hover:text-white'
            }`}
            title={
              downloadState?.status === 'downloading'
                ? `Downloading ${downloadState.progress}% (Click to cancel)`
                : downloaded
                  ? 'Saved Offline'
                  : 'Download Offline'
            }
          >
            {downloadState?.status === 'downloading' ? (
              <span className="text-[10px] font-mono font-semibold">{downloadState.progress}%</span>
            ) : downloaded ? (
              <Check className="w-3.5 h-3.5" />
            ) : (
              <Download className="w-3.5 h-3.5" />
            )}
          </button>
          <button
            onClick={(e) => {
              e.stopPropagation();
              onAddToPlaylist(track);
            }}
            className="p-1 rounded-md text-zinc-500 hover:text-white transition-colors cursor-pointer"
            title="Add to Playlist"
          >
            <FolderPlus className="w-3.5 h-3.5" />
          </button>
        </div>
      </div>
    </div>
  );
}

export default function HomePage() {
  const navigate = useNavigate();
  const {
    currentStation,
    currentTrack,
    isPlaying,
    togglePlay,
    handleSelectStation,
    playDirectTrack,
    preloadTrack,
    recommendations,
    refreshRecommendations,
    history,
    isLiked,
    handleToggleLike,
    handlePlayNext,
    openAddToPlaylist,
    spawnRadioFeed,
    setStationTracks,
    isTrackOffline,
    getTrackDownloadState,
    downloadTrackForOffline,
    cancelDownload
  } = useAudio();

  const {
    timeContext,
    hasPersonalization,
    forYou = [],
    becauseYouTitle,
    becauseYouTracks = [],
    recommendedStations = []
  } = recommendations || {};

  const handlePlayTrack = (track, list) => {
    if (currentTrack?.id === track.id) {
      togglePlay();
      return;
    }
    playDirectTrack(track, list);
  };

  const handlePlayMix = (tracksList) => {
    if (!tracksList || tracksList.length === 0) return;
    setStationTracks(tracksList, false);
    playDirectTrack(tracksList[0], tracksList);
  };

  return (
    <div className="w-full max-w-[1440px] mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-36 space-y-10">
      {/* Greeting & Compact Now Playing Card */}
      <section className="flex flex-col lg:flex-row lg:items-center justify-between gap-6">
        <div className="space-y-1.5">
          <h1 className="font-space text-2xl sm:text-3xl font-semibold tracking-tight text-white">
            {timeContext?.greeting || 'Welcome back'}
          </h1>
          <p className="text-sm text-zinc-400">
            {hasPersonalization
              ? 'Personalized from your listening history and saved vault.'
              : timeContext?.subtitle || 'Pick a station or track to start listening.'}
          </p>
        </div>

        {/* Compact Now-Playing Pill Card */}
        {currentTrack && (
          <div className="flex items-center gap-3.5 p-2.5 pr-3.5 rounded-2xl bg-[#111114] border border-white/[0.08] max-w-md w-full lg:w-auto">
            <img
              src={currentTrack.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
              alt={currentTrack.title}
              className="w-12 h-12 rounded-xl object-cover flex-shrink-0 bg-zinc-900"
              onError={(e) => {
                e.target.src = 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80';
              }}
            />
            <div className="min-w-0 flex-1">
              <div className="text-[11px] font-medium text-emerald-400 flex items-center gap-1.5">
                <span className={`w-1.5 h-1.5 rounded-full bg-emerald-400 ${isPlaying ? 'animate-pulse' : ''}`} />
                <span className="truncate">{currentStation?.name || 'Now Playing'}</span>
              </div>
              <div className="text-sm font-medium text-zinc-100 truncate">
                {currentTrack.title}
              </div>
              <div className="text-xs text-zinc-400 truncate">{currentTrack.artist}</div>
            </div>
            <div className="flex items-center gap-1.5 flex-shrink-0">
              <button
                onClick={() => spawnRadioFeed(currentTrack)}
                className="p-2 rounded-lg text-zinc-400 hover:text-white hover:bg-white/[0.06] transition-colors cursor-pointer"
                title="Start Smart Radio"
                aria-label="Start Smart Radio"
              >
                <Sparkles className="w-4 h-4" />
              </button>
              <button
                onClick={togglePlay}
                className="w-9 h-9 rounded-full bg-white hover:bg-zinc-200 text-black flex items-center justify-center transition-colors cursor-pointer"
                aria-label={isPlaying ? 'Pause' : 'Play'}
              >
                {isPlaying ? (
                  <Pause className="w-4 h-4 fill-current" />
                ) : (
                  <Play className="w-4 h-4 fill-current ml-0.5" />
                )}
              </button>
            </div>
          </div>
        )}
      </section>

      {/* Quick-Pick Stations Grid */}
      <section>
        <div className="grid grid-cols-1 min-[340px]:grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-2.5 sm:gap-3">
          {recommendedStations.map((station) => {
            const isActive = currentStation?.id === station.id;
            const cover = station.songs?.[0]?.thumbnail || station.desktopBgs?.[0];
            return (
              <button
                key={station.id}
                onClick={() => handleSelectStation(station)}
                className={`group flex items-center gap-3 p-2 rounded-xl border text-left transition-all cursor-pointer overflow-hidden ${
                  isActive
                    ? 'bg-white/[0.09] border-white/20'
                    : 'bg-[#111114] hover:bg-[#18181d] border-white/[0.06]'
                }`}
              >
                <div className="w-12 h-12 rounded-lg bg-zinc-900 flex-shrink-0 overflow-hidden flex items-center justify-center">
                  {cover ? (
                    <img src={cover} alt={station.name} className="w-full h-full object-cover" />
                  ) : (
                    <Radio className="w-5 h-5 text-zinc-500" />
                  )}
                </div>
                <div className="min-w-0 flex-1 pr-1">
                  <div className="text-xs sm:text-sm font-medium text-zinc-100 truncate">
                    {station.name}
                  </div>
                  <div className="text-[11px] text-zinc-500 truncate">
                    {station.songs?.length || 0} tracks
                  </div>
                </div>
              </button>
            );
          })}
        </div>
      </section>

      {/* Recently Played Shelf (BloomeeTunes Recents) */}
      {history && history.length > 0 && (
        <section className="space-y-3">
          <div className="flex items-center justify-between">
            <h2 className="font-space text-lg sm:text-xl font-semibold text-white">
              Recently Played
            </h2>
            <button
              onClick={() => navigate('/library')}
              className="text-xs text-zinc-400 hover:text-white transition-colors cursor-pointer"
            >
              See all
            </button>
          </div>
          <div className="flex items-stretch gap-3 overflow-x-auto pb-2 scrollbar-none">
            {history.slice(0, 12).map((item, idx) => {
              const isCurrent = currentTrack?.id === item.id;
              return (
                <button
                  key={`${item.id || item.title}_${idx}`}
                  onMouseEnter={() => preloadTrack(item)}
                  onClick={() => handlePlayTrack(item, history)}
                  className={`flex-shrink-0 w-32 sm:w-36 p-2.5 rounded-xl border text-left transition-all cursor-pointer active:scale-95 ${
                    isCurrent
                      ? 'bg-white/[0.09] border-white/20'
                      : 'bg-[#111114] hover:bg-[#18181d] border-white/[0.06]'
                  }`}
                >
                  <div className="w-full aspect-square rounded-lg bg-zinc-900 overflow-hidden mb-2">
                    <img
                      src={item.thumbnail || '/viberr-icon.svg'}
                      alt={item.title}
                      className="w-full h-full object-cover"
                      loading="lazy"
                    />
                  </div>
                  <div className="text-xs font-medium text-zinc-100 truncate">{item.title}</div>
                  <div className="text-[11px] text-zinc-400 truncate mt-0.5">{item.artist}</div>
                </button>
              );
            })}
          </div>
        </section>
      )}

      {/* Made For You */}
      <section className="space-y-4">
        <div className="flex items-center justify-between">
          <div>
            <h2 className="font-space text-lg sm:text-xl font-semibold text-white">
              Made For You
            </h2>
            <p className="text-xs text-zinc-400 mt-0.5">
              {hasPersonalization
                ? 'Tailored mix based on your favorite artists and stations'
                : 'Curated tracks matched to the time of day'}
            </p>
          </div>
          <div className="flex items-center gap-2">
            <button
              onClick={refreshRecommendations}
              className="flex items-center gap-1.5 px-3 py-1.5 rounded-full bg-[#111114] hover:bg-[#18181d] border border-white/[0.08] text-zinc-300 hover:text-white text-xs font-medium transition-colors cursor-pointer"
              title="Refresh recommendations"
            >
              <RefreshCw className="w-3.5 h-3.5" />
              <span>Refresh</span>
            </button>
            <button
              onClick={() => handlePlayMix(forYou)}
              className="flex items-center gap-1.5 px-3 py-1.5 rounded-full bg-white text-black hover:bg-zinc-200 text-xs font-medium transition-colors cursor-pointer"
            >
              <Play className="w-3.5 h-3.5 fill-current" />
              <span>Play Mix</span>
            </button>
          </div>
        </div>

        <div className="grid grid-cols-1 min-[340px]:grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6 gap-3 sm:gap-4">
          {forYou.map((track) => (
            <TrackTile
              key={track.id}
              track={track}
              playlistContext={forYou}
              isCurrent={currentTrack?.id === track.id}
              isPlaying={isPlaying}
              liked={isLiked(track.id || track.title)}
              downloaded={isTrackOffline(track.id)}
              downloadState={getTrackDownloadState?.(track.id)}
              onPlay={handlePlayTrack}
              onPreload={preloadTrack}
              onToggleLike={handleToggleLike}
              onPlayNext={handlePlayNext}
              onAddToPlaylist={openAddToPlaylist}
              onDownload={downloadTrackForOffline}
              onCancelDownload={cancelDownload}
            />
          ))}
        </div>
      </section>

      {/* Contextual Shelf: Because You Listened To / Time Picks */}
      {becauseYouTracks.length > 0 && (
        <section className="space-y-4">
          <div className="flex items-center justify-between">
            <h2 className="font-space text-lg sm:text-xl font-semibold text-white">
              {becauseYouTitle}
            </h2>
            <button
              onClick={() => navigate('/explore')}
              className="flex items-center gap-1 text-xs text-zinc-400 hover:text-white transition-colors cursor-pointer"
            >
              <span>Explore all</span>
              <ArrowRight className="w-3.5 h-3.5" />
            </button>
          </div>

          <div className="grid grid-cols-1 min-[340px]:grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-3 sm:gap-4">
            {becauseYouTracks.map((track) => (
              <TrackTile
                key={track.id}
                track={track}
                playlistContext={becauseYouTracks}
                isCurrent={currentTrack?.id === track.id}
                isPlaying={isPlaying}
                liked={isLiked(track.id || track.title)}
                onPlay={handlePlayTrack}
                onPreload={preloadTrack}
                onToggleLike={handleToggleLike}
                onPlayNext={handlePlayNext}
                onAddToPlaylist={openAddToPlaylist}
              />
            ))}
          </div>
        </section>
      )}

      {/* Jump Back In (Recent Listening History) */}
      {history && history.length > 0 && (
        <section className="space-y-4">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-2">
              <Clock className="w-4 h-4 text-zinc-400" />
              <h2 className="font-space text-lg sm:text-xl font-semibold text-white">
                Recently Played
              </h2>
            </div>
            <button
              onClick={() => navigate('/library')}
              className="text-xs text-zinc-400 hover:text-white transition-colors cursor-pointer"
            >
              View Library
            </button>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-2.5">
            {history.slice(0, 6).map((track, idx) => {
              const isCurrent = currentTrack?.id === track.id;
              return (
                <div
                  key={`${track.id}_${idx}`}
                  onMouseEnter={() => preloadTrack(track)}
                  onClick={() => handlePlayTrack(track, history)}
                  className={`flex items-center gap-3 p-2.5 rounded-xl border transition-colors cursor-pointer ${
                    isCurrent
                      ? 'bg-white/[0.08] border-white/20'
                      : 'bg-[#111114] hover:bg-[#18181d] border-white/[0.05]'
                  }`}
                >
                  <img
                    src={track.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
                    alt={track.title}
                    className="w-11 h-11 rounded-lg object-cover flex-shrink-0 bg-zinc-900"
                    onError={(e) => {
                      e.target.src = 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80';
                    }}
                  />
                  <div className="min-w-0 flex-1">
                    <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
                    <div className="text-xs text-zinc-400 truncate">{track.artist}</div>
                  </div>
                  <button
                    onClick={(e) => {
                      e.stopPropagation();
                      handleToggleLike(track);
                    }}
                    className={`p-1.5 rounded-lg transition-colors cursor-pointer ${
                      isLiked(track.id || track.title)
                        ? 'text-rose-400'
                        : 'text-zinc-500 hover:text-white'
                    }`}
                    aria-label="Like"
                  >
                    <Heart className={`w-3.5 h-3.5 ${isLiked(track.id || track.title) ? 'fill-current' : ''}`} />
                  </button>
                </div>
              );
            })}
          </div>
        </section>
      )}
    </div>
  );
}
