import React, { useState, useEffect, useRef } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import {
  Search,
  X,
  Music,
  Radio,
  Play,
  Loader2,
  FolderPlus,
  Heart,
  Download,
  Check
} from 'lucide-react';
import { streamResolver } from '../services/streaming/StreamResolver';
import { formatTime } from '../utils/formatters';
import { useAudio } from '../context/AudioContext';

export default function GlobalSearchModal({
  isOpen,
  onClose,
  onPlayTrack,
  onSelectStation
}) {
  const {
    openAddToPlaylist,
    handleToggleLike,
    isLiked,
    preloadTrack,
    isTrackOffline,
    downloadTrackForOffline
  } = useAudio();
  const [query, setQuery] = useState('');
  const [results, setResults] = useState({
    curated: [],
    spotify: [],
    youtube: [],
    stations: [],
    allRanked: [],
    topMatch: null
  });
  const [isSearching, setIsSearching] = useState(false);
  const [activeTab, setActiveTab] = useState('all');
  const inputRef = useRef(null);
  const searchTimeoutRef = useRef(null);

  useEffect(() => {
    if (isOpen) {
      setTimeout(() => inputRef.current?.focus(), 60);
    } else {
      setQuery('');
      setActiveTab('all');
      setResults({
        curated: [],
        spotify: [],
        youtube: [],
        stations: [],
        allRanked: [],
        topMatch: null
      });
    }
  }, [isOpen]);

  useEffect(() => {
    if (!query.trim()) {
      setResults({
        curated: [],
        spotify: [],
        youtube: [],
        stations: [],
        allRanked: [],
        topMatch: null
      });
      setIsSearching(false);
      return;
    }

    setIsSearching(true);
    if (searchTimeoutRef.current) clearTimeout(searchTimeoutRef.current);

    searchTimeoutRef.current = setTimeout(async () => {
      const data = await streamResolver.searchGlobal(query);
      setResults({
        curated: data.curated || [],
        spotify: data.spotify || [],
        youtube: data.youtube || [],
        stations: data.stations || [],
        allRanked: data.allRanked || [],
        topMatch: data.topMatch || null
      });
      setIsSearching(false);
    }, 260);

    return () => {
      if (searchTimeoutRef.current) clearTimeout(searchTimeoutRef.current);
    };
  }, [query]);

  useEffect(() => {
    if (!isOpen) return;
    const handleKeyDown = (e) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [isOpen, onClose]);

  const handleSelectTrack = (trackItem) => {
    const cleanVideoId =
      trackItem.videoId ||
      (trackItem.source === 'youtube' ? trackItem.id?.replace(/^yt_/, '') : '');
    const playable = {
      ...trackItem,
      videoId: cleanVideoId,
      isYouTubeEngine: Boolean(cleanVideoId && !trackItem.url),
      duration: trackItem.duration || 210
    };

    const currentPool =
      results.allRanked?.length > 0
        ? results.allRanked
        : [...(results.spotify || []), ...(results.curated || []), ...(results.youtube || [])];

    onPlayTrack(playable, currentPool);
    onClose();
  };

  const getTabTracks = () => {
    if (activeTab === 'spotify') return results.spotify;
    if (activeTab === 'youtube') return results.youtube;
    if (activeTab === 'curated') return results.curated;
    return results.allRanked;
  };

  const trackList = getTabTracks();
  const hasAnyResults =
    trackList.length > 0 || (results.stations && results.stations.length > 0);

  const tabs = [
    { id: 'all', label: `All (${results.allRanked.length})` },
    { id: 'spotify', label: `Catalog (${results.spotify.length})` },
    { id: 'youtube', label: `YouTube (${results.youtube.length})` },
    { id: 'curated', label: `Library (${results.curated.length})` },
    { id: 'stations', label: `Stations (${results.stations.length})` }
  ];

  return (
    <AnimatePresence>
      {isOpen && (
        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          exit={{ opacity: 0 }}
          className="fixed inset-0 z-50 flex items-start justify-center pt-[8vh] sm:pt-[12vh] px-3 sm:px-6 bg-black/75 backdrop-blur-md pointer-events-auto"
          onClick={onClose}
          role="dialog"
          aria-modal="true"
          aria-label="Search"
        >
          <motion.div
            initial={{ opacity: 0, scale: 0.97, y: -8 }}
            animate={{ opacity: 1, scale: 1, y: 0 }}
            exit={{ opacity: 0, scale: 0.97, y: -8 }}
            transition={{ duration: 0.16 }}
            onClick={(e) => e.stopPropagation()}
            className="w-full max-w-2xl max-h-[82dvh] rounded-2xl bg-[#111114] border border-white/[0.1] shadow-2xl overflow-hidden flex flex-col"
          >
            {/* Search Input */}
            <div className="flex items-center gap-3 px-4 py-3.5 border-b border-white/[0.06]">
              <Search className="w-4 h-4 text-zinc-400 flex-shrink-0" />
              <input
                ref={inputRef}
                type="text"
                value={query}
                onChange={(e) => setQuery(e.target.value)}
                placeholder="Search songs, artists, or stations..."
                className="flex-1 bg-transparent text-sm text-white placeholder-zinc-500 focus:outline-none"
              />
              {isSearching && (
                <Loader2 className="w-4 h-4 animate-spin text-zinc-400 flex-shrink-0" />
              )}
              {query && !isSearching && (
                <button
                  onClick={() => setQuery('')}
                  className="p-1 text-zinc-500 hover:text-white cursor-pointer"
                  aria-label="Clear search"
                >
                  <X className="w-4 h-4" />
                </button>
              )}
              <button
                onClick={onClose}
                className="hidden sm:inline-flex px-2 py-0.5 rounded bg-white/[0.05] border border-white/[0.08] text-[11px] font-mono text-zinc-400 hover:text-white cursor-pointer"
              >
                Esc
              </button>
            </div>

            {/* Filter Tabs (only when query has text) */}
            {query.trim() && (
              <div className="px-4 py-2.5 border-b border-white/[0.06] flex items-center gap-1.5 flex-wrap">
                {tabs.map((tab) => (
                  <button
                    key={tab.id}
                    onClick={() => setActiveTab(tab.id)}
                    className={`px-3 py-1 rounded-full text-xs font-medium transition-colors cursor-pointer ${
                      activeTab === tab.id
                        ? 'bg-white text-black'
                        : 'bg-white/[0.04] hover:bg-white/[0.08] text-zinc-400 hover:text-white'
                    }`}
                  >
                    {tab.label}
                  </button>
                ))}
              </div>
            )}

            {/* Results Body */}
            <div className="flex-1 overflow-y-auto p-3 sm:p-4 space-y-4 custom-scroll">
              {!query.trim() ? (
                <div className="py-14 text-center space-y-2">
                  <Music className="w-7 h-7 text-zinc-600 mx-auto" />
                  <p className="text-sm text-zinc-300 font-medium">Search Viberr</p>
                  <p className="text-xs text-zinc-500">
                    Find any track, artist, or curated station.
                  </p>
                </div>
              ) : isSearching && !hasAnyResults ? (
                <div className="py-14 text-center text-xs text-zinc-500">
                  Searching...
                </div>
              ) : !hasAnyResults ? (
                <div className="py-14 text-center text-sm text-zinc-500">
                  No results for "{query}"
                </div>
              ) : activeTab === 'stations' ? (
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                  {results.stations.map((st) => (
                    <button
                      key={st.id}
                      onClick={() => {
                        onSelectStation(st);
                        onClose();
                      }}
                      className="flex items-center gap-3 p-2.5 rounded-xl bg-[#09090b] hover:bg-white/[0.05] border border-white/[0.06] text-left transition-colors cursor-pointer"
                    >
                      <Radio className="w-4 h-4 text-zinc-400 flex-shrink-0" />
                      <div className="min-w-0 flex-1">
                        <div className="text-sm font-medium text-white truncate">{st.name}</div>
                        <div className="text-xs text-zinc-500 truncate">
                          {st.songs?.length || 0} tracks
                        </div>
                      </div>
                    </button>
                  ))}
                </div>
              ) : (
                <>
                  {/* Top Match */}
                  {activeTab === 'all' && results.topMatch && (
                    <div className="space-y-1.5">
                      <span className="text-[11px] font-medium text-zinc-500 px-1">
                        Top Result
                      </span>
                      <div
                        onMouseEnter={() => preloadTrack?.(results.topMatch)}
                        onClick={() => handleSelectTrack(results.topMatch)}
                        className="flex items-center gap-3.5 p-3 rounded-xl bg-white/[0.06] hover:bg-white/[0.1] border border-white/[0.08] transition-colors cursor-pointer"
                      >
                        <img
                          src={results.topMatch.thumbnail || '/viberr-icon.svg'}
                          alt={results.topMatch.title}
                          className="w-12 h-12 rounded-lg object-cover bg-zinc-900 flex-shrink-0"
                          onError={(e) => {
                            e.target.src = '/viberr-icon.svg';
                          }}
                        />
                        <div className="min-w-0 flex-1">
                          <div className="text-sm font-semibold text-white truncate">
                            {results.topMatch.title}
                          </div>
                          <div className="text-xs text-zinc-400 truncate mt-0.5">
                            {results.topMatch.artist}
                            {results.topMatch.duration
                              ? ` · ${formatTime(results.topMatch.duration)}`
                              : ''}
                          </div>
                        </div>
                        <div className="flex items-center gap-1 flex-shrink-0">
                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              handleToggleLike(results.topMatch);
                            }}
                            className={`p-2 rounded-lg cursor-pointer ${
                              isLiked(results.topMatch.id || results.topMatch.title)
                                ? 'text-rose-400'
                                : 'text-zinc-400 hover:text-white'
                            }`}
                            aria-label="Like"
                          >
                            <Heart
                              className={`w-4 h-4 ${
                                isLiked(results.topMatch.id || results.topMatch.title)
                                  ? 'fill-current'
                                  : ''
                              }`}
                            />
                          </button>
                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              downloadTrackForOffline(results.topMatch);
                            }}
                            className={`p-2 rounded-lg cursor-pointer ${
                              isTrackOffline(results.topMatch.id)
                                ? 'text-emerald-400'
                                : 'text-zinc-400 hover:text-white'
                            }`}
                            title="Download Offline"
                            aria-label="Download Offline"
                          >
                            {isTrackOffline(results.topMatch.id) ? (
                              <Check className="w-4 h-4" />
                            ) : (
                              <Download className="w-4 h-4" />
                            )}
                          </button>
                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              openAddToPlaylist(results.topMatch);
                            }}
                            className="p-2 rounded-lg text-zinc-400 hover:text-white cursor-pointer"
                            aria-label="Add to playlist"
                          >
                            <FolderPlus className="w-4 h-4" />
                          </button>
                          <span className="w-9 h-9 rounded-full bg-white text-black flex items-center justify-center ml-1">
                            <Play className="w-4 h-4 fill-current ml-0.5" />
                          </span>
                        </div>
                      </div>
                    </div>
                  )}

                  {/* Track List */}
                  <div className="space-y-1">
                    {trackList.map((track, idx) => {
                      const liked = isLiked(track.id || track.title);
                      return (
                        <div
                          key={`${track.id}_${idx}`}
                          onMouseEnter={() => preloadTrack?.(track)}
                          onClick={() => handleSelectTrack(track)}
                          className="flex items-center gap-3 p-2 rounded-xl hover:bg-white/[0.05] transition-colors cursor-pointer group"
                        >
                          <img
                            src={track.thumbnail || '/viberr-icon.svg'}
                            alt={track.title}
                            className="w-10 h-10 rounded-lg object-cover bg-zinc-900 flex-shrink-0"
                            onError={(e) => {
                              e.target.src = '/viberr-icon.svg';
                            }}
                          />
                          <div className="min-w-0 flex-1">
                            <div className="text-sm font-medium text-zinc-100 truncate">
                              {track.title}
                            </div>
                            <div className="text-xs text-zinc-400 truncate">
                              {track.artist}
                            </div>
                          </div>
                          <span className="hidden sm:inline text-xs font-mono text-zinc-500 tabular-nums">
                            {formatTime(track.duration || 210)}
                          </span>
                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              handleToggleLike(track);
                            }}
                            className={`p-1.5 rounded-lg cursor-pointer ${
                              liked ? 'text-rose-400' : 'text-zinc-500 hover:text-white'
                            }`}
                            aria-label="Like"
                          >
                            <Heart className={`w-3.5 h-3.5 ${liked ? 'fill-current' : ''}`} />
                          </button>
                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              downloadTrackForOffline(track);
                            }}
                            className={`p-1.5 rounded-lg cursor-pointer ${
                              isTrackOffline(track.id)
                                ? 'text-emerald-400'
                                : 'text-zinc-500 hover:text-white'
                            }`}
                            title="Download Offline"
                            aria-label="Download Offline"
                          >
                            {isTrackOffline(track.id) ? (
                              <Check className="w-3.5 h-3.5" />
                            ) : (
                              <Download className="w-3.5 h-3.5" />
                            )}
                          </button>
                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              openAddToPlaylist(track);
                            }}
                            className="p-1.5 rounded-lg text-zinc-500 hover:text-white cursor-pointer"
                            aria-label="Add to playlist"
                          >
                            <FolderPlus className="w-3.5 h-3.5" />
                          </button>
                        </div>
                      );
                    })}
                  </div>
                </>
              )}
            </div>
          </motion.div>
        </motion.div>
      )}
    </AnimatePresence>
  );
}
