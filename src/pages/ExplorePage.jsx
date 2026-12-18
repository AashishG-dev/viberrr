import React, { useState, useEffect, useMemo, useCallback } from 'react';
import {
  Search,
  Play,
  Pause,
  RefreshCw,
  Radio,
  Sparkles,
  Heart,
  Plus,
  LayoutGrid,
  List,
  Download,
  Check
} from 'lucide-react';
import { STATIONS } from '../data/stationsData';
import { useAudio } from '../context/AudioContext';
import { trendsService } from '../services/streaming/TrendsService';
import { formatTime } from '../utils/formatters';

const EXPLORE_CATEGORIES = [
  { id: 'all', label: 'Trending' },
  { id: 'vault', label: 'My Vault' },
  { id: 'spotify', label: 'Global Viral' },
  { id: 'youtube', label: 'Music Videos' },
  { id: 'dhh', label: 'Desi Hip-Hop' },
  { id: 'phonk', label: 'Phonk' },
  { id: 'lofi', label: 'Lo-Fi' },
  { id: 'bollywood', label: 'Bollywood' },
  { id: 'carriers', label: 'All Stations' }
];

export default function ExplorePage() {
  const [activeCategory, setActiveCategory] = useState('all');
  const [searchQuery, setSearchQuery] = useState('');
  const [categoryTracks, setCategoryTracks] = useState([]);
  const [isLoading, setIsLoading] = useState(false);
  const [isRefreshing, setIsRefreshing] = useState(false);
  const [viewMode, setViewMode] = useState('grid');

  const {
    currentTrack,
    currentStation,
    isPlaying,
    playDirectTrack,
    preloadTrack,
    handleSelectStation,
    togglePlay,
    showToast,
    vaultTracks,
    isLiked,
    handleToggleLike,
    handlePlayNext,
    vaultCount,
    isTrackOffline,
    downloadTrackForOffline
  } = useAudio();

  const loadCategoryData = useCallback(async (cat, query, force = false) => {
    if (cat === 'carriers' || cat === 'vault') {
      setIsLoading(false);
      setIsRefreshing(false);
      return;
    }

    setIsLoading(true);
    try {
      const list = await trendsService.fetchTrends(cat, query, force);
      setCategoryTracks(list || []);
    } catch (e) {
      console.warn('Failed to load category data:', e);
    } finally {
      setIsLoading(false);
      setIsRefreshing(false);
    }
  }, []);

  useEffect(() => {
    const timer = setTimeout(() => {
      loadCategoryData(activeCategory, searchQuery);
    }, searchQuery ? 350 : 0);
    return () => clearTimeout(timer);
  }, [activeCategory, searchQuery, loadCategoryData]);

  const categories = useMemo(
    () =>
      EXPLORE_CATEGORIES.map((c) =>
        c.id === 'vault' ? { ...c, label: `My Vault (${vaultCount})` } : c
      ),
    [vaultCount]
  );

  const filteredCarriers = useMemo(() => {
    if (activeCategory !== 'carriers') return [];
    if (!searchQuery.trim()) return STATIONS;
    const q = searchQuery.toLowerCase().trim();
    return STATIONS.filter(
      (st) =>
        st.name.toLowerCase().includes(q) ||
        st.tagline?.toLowerCase().includes(q) ||
        st.description?.toLowerCase().includes(q)
    );
  }, [activeCategory, searchQuery]);

  const displayedTracks = useMemo(() => {
    if (activeCategory === 'carriers') return [];
    if (activeCategory === 'vault') {
      if (!searchQuery.trim()) return vaultTracks;
      const q = searchQuery.toLowerCase().trim();
      return vaultTracks.filter(
        (t) =>
          (t.title && t.title.toLowerCase().includes(q)) ||
          (t.artist && t.artist.toLowerCase().includes(q))
      );
    }
    return categoryTracks;
  }, [activeCategory, vaultTracks, searchQuery, categoryTracks]);

  const handleTrackClick = (track) => {
    if (currentTrack?.id === track.id) {
      togglePlay();
      return;
    }
    const hasValidYtId = Boolean(track.videoId && /^[a-zA-Z0-9_-]{11}$/.test(track.videoId));
    const playable = {
      ...track,
      id: track.id || `explore_${Date.now()}`,
      title: track.title,
      artist: track.artist,
      thumbnail: track.thumbnail,
      duration: track.duration || 210,
      url: hasValidYtId ? '' : (track.url || ''),
      videoId: hasValidYtId ? track.videoId : '',
      isYouTubeEngine: hasValidYtId,
      isFullTrack: true
    };
    playDirectTrack(playable, displayedTracks);
  };

  const handleSurfTrack = () => {
    if (activeCategory === 'carriers' && filteredCarriers.length > 0) {
      const randomSt = filteredCarriers[Math.floor(Math.random() * filteredCarriers.length)];
      handleSelectStation(randomSt);
      return;
    }
    if (displayedTracks && displayedTracks.length > 0) {
      const randomTrack = displayedTracks[Math.floor(Math.random() * displayedTracks.length)];
      if (randomTrack) handleTrackClick(randomTrack);
    }
  };

  const handleRefresh = async () => {
    setIsRefreshing(true);
    await loadCategoryData(activeCategory, searchQuery, true);
    showToast?.('Feed refreshed');
  };

  return (
    <div className="w-full max-w-[1440px] mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-36 space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 className="font-space text-2xl sm:text-3xl font-semibold tracking-tight text-white">
            Explore
          </h1>
          <p className="text-sm text-zinc-400 mt-1">
            Browse trending charts, genres, and curated radio stations.
          </p>
        </div>

        <div className="flex items-center gap-2">
          <button
            onClick={handleSurfTrack}
            className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-white/[0.06] hover:bg-white/[0.1] border border-white/[0.08] text-xs font-medium text-zinc-200 transition-colors cursor-pointer"
          >
            <Sparkles className="w-3.5 h-3.5 text-zinc-300" />
            <span>Surprise Me</span>
          </button>

          {activeCategory !== 'carriers' && (
            <div className="flex items-center p-0.5 rounded-lg bg-[#111114] border border-white/[0.08]">
              <button
                onClick={() => setViewMode('grid')}
                className={`p-1.5 rounded-md transition-colors cursor-pointer ${
                  viewMode === 'grid' ? 'bg-white/10 text-white' : 'text-zinc-500 hover:text-zinc-300'
                }`}
                aria-label="Grid view"
              >
                <LayoutGrid className="w-3.5 h-3.5" />
              </button>
              <button
                onClick={() => setViewMode('list')}
                className={`p-1.5 rounded-md transition-colors cursor-pointer ${
                  viewMode === 'list' ? 'bg-white/10 text-white' : 'text-zinc-500 hover:text-zinc-300'
                }`}
                aria-label="List view"
              >
                <List className="w-3.5 h-3.5" />
              </button>
            </div>
          )}

          {activeCategory !== 'carriers' && activeCategory !== 'vault' && (
            <button
              onClick={handleRefresh}
              disabled={isRefreshing}
              className="p-2 rounded-lg bg-white/[0.04] hover:bg-white/[0.08] border border-white/[0.08] text-zinc-400 hover:text-white transition-colors cursor-pointer disabled:opacity-50"
              aria-label="Refresh"
            >
              <RefreshCw className={`w-3.5 h-3.5 ${isRefreshing ? 'animate-spin' : ''}`} />
            </button>
          )}
        </div>
      </div>

      {/* Search & Category Pills */}
      <div className="space-y-4">
        <div className="relative max-w-md">
          <Search className="w-4 h-4 text-zinc-500 absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            placeholder={
              activeCategory === 'carriers'
                ? 'Filter stations...'
                : 'Search within this category or global catalog...'
            }
            className="w-full pl-10 pr-4 py-2 rounded-xl bg-[#111114] border border-white/[0.08] text-sm text-zinc-100 placeholder-zinc-500 focus:outline-none focus:border-white/25"
          />
        </div>

        <div className="flex items-center gap-2 overflow-x-auto pb-1 no-scrollbar">
          {categories.map((cat) => {
            const active = activeCategory === cat.id;
            return (
              <button
                key={cat.id}
                onClick={() => setActiveCategory(cat.id)}
                className={`px-3.5 py-1.5 rounded-full text-xs font-medium whitespace-nowrap transition-colors cursor-pointer ${
                  active
                    ? 'bg-white text-black'
                    : 'bg-[#111114] text-zinc-400 hover:text-white border border-white/[0.07]'
                }`}
              >
                {cat.label}
              </button>
            );
          })}
        </div>
      </div>

      {/* Content Area */}
      {activeCategory === 'carriers' ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4">
          {filteredCarriers.map((st) => {
            const isCurrent = currentStation?.id === st.id;
            const cover = st.songs?.[0]?.thumbnail || st.desktopBgs?.[0];
            return (
              <button
                key={st.id}
                onClick={() => handleSelectStation(st)}
                className={`flex items-center gap-3.5 p-3 rounded-xl border text-left transition-all cursor-pointer ${
                  isCurrent
                    ? 'bg-white/[0.09] border-white/25'
                    : 'bg-[#111114] hover:bg-[#18181d] border-white/[0.06]'
                }`}
              >
                <div className="w-14 h-14 rounded-lg bg-zinc-900 overflow-hidden flex-shrink-0 flex items-center justify-center">
                  {cover ? (
                    <img src={cover} alt={st.name} className="w-full h-full object-cover" />
                  ) : (
                    <Radio className="w-5 h-5 text-zinc-500" />
                  )}
                </div>
                <div className="min-w-0 flex-1">
                  <div className="text-sm font-medium text-zinc-100 truncate">{st.name}</div>
                  <div className="text-xs text-zinc-400 truncate mt-0.5">
                    {st.tagline || 'Curated Radio Station'}
                  </div>
                  <div className="text-[11px] text-zinc-500 mt-1">
                    {st.songs?.length || 0} tracks
                  </div>
                </div>
              </button>
            );
          })}
        </div>
      ) : isLoading ? (
        <div className="grid grid-cols-1 min-[340px]:grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6 gap-3 sm:gap-4">
          {Array.from({ length: 12 }).map((_, i) => (
            <div key={i} className="rounded-xl p-3 bg-[#111114] border border-white/[0.05] animate-pulse">
              <div className="aspect-square rounded-lg bg-white/[0.06] mb-3" />
              <div className="h-3.5 bg-white/[0.06] rounded w-3/4 mb-2" />
              <div className="h-3 bg-white/[0.04] rounded w-1/2" />
            </div>
          ))}
        </div>
      ) : displayedTracks.length === 0 ? (
        <div className="py-20 text-center text-sm text-zinc-500">
          {activeCategory === 'vault'
            ? 'Your Vault is empty. Like any track to save it here.'
            : 'No tracks found for this filter.'}
        </div>
      ) : viewMode === 'grid' ? (
        <div className="grid grid-cols-1 min-[340px]:grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6 gap-3 sm:gap-4">
          {displayedTracks.map((track) => {
            const isCurrent = currentTrack?.id === track.id;
            const liked = isLiked(track.id || track.title);
            return (
              <div
                key={track.id}
                onMouseEnter={() => preloadTrack(track)}
                onClick={() => handleTrackClick(track)}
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
                      handleTrackClick(track);
                    }}
                    className={`absolute bottom-2.5 right-2.5 w-9 h-9 rounded-full bg-white text-black shadow-xl flex items-center justify-center transition-all cursor-pointer ${
                      isCurrent
                        ? 'opacity-100 translate-y-0'
                        : 'opacity-0 translate-y-1.5 group-hover:opacity-100 group-hover:translate-y-0'
                    }`}
                    aria-label="Play"
                  >
                    {isCurrent && isPlaying ? (
                      <Pause className="w-4 h-4 fill-current" />
                    ) : (
                      <Play className="w-4 h-4 fill-current ml-0.5" />
                    )}
                  </button>
                </div>

                <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
                <div className="text-xs text-zinc-400 truncate mt-0.5">{track.artist}</div>

                <div className="flex items-center justify-between mt-2 pt-2 border-t border-white/[0.04] opacity-80 sm:opacity-60 group-hover:opacity-100 transition-opacity">
                  <span className="text-[10px] font-mono text-zinc-500 tabular-nums">
                    {track.duration ? formatTime(track.duration) : '3:30'}
                  </span>
                  <div className="flex items-center gap-1">
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        handleToggleLike(track);
                      }}
                      className={`p-1 rounded-md cursor-pointer ${
                        liked ? 'text-rose-400' : 'text-zinc-500 hover:text-white'
                      }`}
                      title="Save to Vault"
                    >
                      <Heart className={`w-3.5 h-3.5 ${liked ? 'fill-current' : ''}`} />
                    </button>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        handlePlayNext(track);
                      }}
                      className="p-1 rounded-md text-zinc-500 hover:text-white cursor-pointer"
                      title="Play Next"
                    >
                      <Plus className="w-3.5 h-3.5" />
                    </button>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        downloadTrackForOffline(track);
                      }}
                      className={`p-1 rounded-md cursor-pointer ${
                        isTrackOffline(track.id) ? 'text-emerald-400' : 'text-zinc-500 hover:text-white'
                      }`}
                      title={isTrackOffline(track.id) ? 'Saved Offline' : 'Download Offline'}
                    >
                      {isTrackOffline(track.id) ? (
                        <Check className="w-3.5 h-3.5" />
                      ) : (
                        <Download className="w-3.5 h-3.5" />
                      )}
                    </button>
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      ) : (
        <div className="bg-[#111114] border border-white/[0.06] rounded-xl divide-y divide-white/[0.05]">
          {displayedTracks.map((track, idx) => {
            const isCurrent = currentTrack?.id === track.id;
            const liked = isLiked(track.id || track.title);
            return (
              <div
                key={track.id}
                onMouseEnter={() => preloadTrack(track)}
                onClick={() => handleTrackClick(track)}
                className={`flex items-center gap-3 px-4 py-2.5 transition-colors cursor-pointer ${
                  isCurrent ? 'bg-white/[0.07]' : 'hover:bg-white/[0.04]'
                }`}
              >
                <span className="w-6 text-xs font-mono text-zinc-500 tabular-nums text-right">
                  {idx + 1}
                </span>
                <img
                  src={track.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
                  alt={track.title}
                  className="w-10 h-10 rounded-lg object-cover flex-shrink-0 bg-zinc-900"
                  onError={(e) => {
                    e.target.src = 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80';
                  }}
                />
                <div className="min-w-0 flex-1">
                  <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
                  <div className="text-xs text-zinc-400 truncate">{track.artist}</div>
                </div>
                <span className="hidden sm:inline text-xs font-mono text-zinc-500 tabular-nums">
                  {track.duration ? formatTime(track.duration) : '3:30'}
                </span>
                <button
                  onClick={(e) => {
                    e.stopPropagation();
                    handleToggleLike(track);
                  }}
                  className={`p-1.5 rounded-lg cursor-pointer ${
                    liked ? 'text-rose-400' : 'text-zinc-500 hover:text-white'
                  }`}
                >
                  <Heart className={`w-4 h-4 ${liked ? 'fill-current' : ''}`} />
                </button>
                <button
                  onClick={(e) => {
                    e.stopPropagation();
                    handlePlayNext(track);
                  }}
                  className="p-1.5 rounded-lg text-zinc-500 hover:text-white cursor-pointer"
                  title="Play Next"
                >
                  <Plus className="w-4 h-4" />
                </button>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
