import React, { useState, useMemo } from 'react';
import {
  Heart,
  Play,
  Trash2,
  Clock,
  FolderPlus,
  Share2,
  Download,
  Upload,
  Plus,
  Search,
  Shuffle,
  ArrowLeft,
  Check,
  ListMusic,
  HardDrive,
  FolderOpen,
  X,
  RotateCw
} from 'lucide-react';
import { useAudio } from '../context/AudioContext';
import { formatTime } from '../utils/formatters';
import { nativeBridge } from '../services/native/nativeBridge';

const TABS = [
  { id: 'vault', label: 'Liked Songs' },
  { id: 'crates', label: 'Playlists' },
  { id: 'offline', label: 'Downloads' },
  { id: 'history', label: 'History' },
  { id: 'backup', label: 'Backup' }
];

export default function LibraryPage() {
  const {
    vaultTracks,
    toggleLike,
    playlists,
    createPlaylist,
    deletePlaylist,
    removeTrackFromPlaylist,
    history,
    clearHistory,
    generateShareUrl,
    exportFullArchive,
    importFullArchive,
    openAddToPlaylist,
    playDirectTrack,
    preloadTrack,
    setStationTracks,
    currentTrack,
    isPlaying,
    togglePlay,
    showToast,
    offlineTracks,
    activeDownloads,
    cancelDownload,
    retryDownload,
    importLocalAudioFiles,
    deleteOfflineTrack,
    clearOfflineLibrary
  } = useAudio();

  const [activeTab, setActiveTab] = useState('vault');
  const [vaultSearch, setVaultSearch] = useState('');
  const [offlineSearch, setOfflineSearch] = useState('');
  const [offlineFolderFilter, setOfflineFolderFilter] = useState('All');
  const [selectedCrateId, setSelectedCrateId] = useState(null);
  const [isCreatingCrate, setIsCreatingCrate] = useState(false);
  const [newCrateName, setNewCrateName] = useState('');
  const [newCrateDesc, setNewCrateDesc] = useState('');
  const [copiedCrateId, setCopiedCrateId] = useState(null);

  const filteredVault = useMemo(() => {
    if (!vaultSearch.trim()) return vaultTracks;
    const q = vaultSearch.toLowerCase();
    return vaultTracks.filter(
      (t) => t.title?.toLowerCase().includes(q) || t.artist?.toLowerCase().includes(q)
    );
  }, [vaultTracks, vaultSearch]);

  const selectedCrate = useMemo(
    () => playlists.find((p) => p.id === selectedCrateId) || null,
    [playlists, selectedCrateId]
  );

  const offlineFolders = useMemo(() => {
    const set = new Set(['All']);
    for (const t of offlineTracks || []) {
      set.add(t.folder || (t.isLocalFile ? 'Local Files' : 'Downloads'));
    }
    return Array.from(set);
  }, [offlineTracks]);

  const filteredOffline = useMemo(() => {
    return (offlineTracks || []).filter((t) => {
      const folder = t.folder || (t.isLocalFile ? 'Local Files' : 'Downloads');
      const matchesFolder = offlineFolderFilter === 'All' || folder === offlineFolderFilter;
      const q = offlineSearch.trim().toLowerCase();
      const matchesQuery =
        !q || t.title?.toLowerCase().includes(q) || t.artist?.toLowerCase().includes(q);
      return matchesFolder && matchesQuery;
    });
  }, [offlineTracks, offlineFolderFilter, offlineSearch]);

  const offlineSizeMb = useMemo(() => {
    const bytes = (offlineTracks || []).reduce((sum, t) => sum + (t.sizeBytes || 0), 0);
    return (bytes / (1024 * 1024)).toFixed(1);
  }, [offlineTracks]);

  const handlePlayAllVault = (shuffle = false) => {
    if (vaultTracks.length === 0) return;
    const list = shuffle ? [...vaultTracks].sort(() => Math.random() - 0.5) : vaultTracks;
    setStationTracks(list, false);
    playDirectTrack(list[0], list);
    showToast?.(shuffle ? 'Shuffling Liked Songs' : 'Playing Liked Songs');
  };

  const handlePlayCrate = (crate, shuffle = false) => {
    if (!crate || !crate.tracks?.length) return;
    const list = shuffle ? [...crate.tracks].sort(() => Math.random() - 0.5) : crate.tracks;
    setStationTracks(list, false);
    playDirectTrack(list[0], list);
    showToast?.(shuffle ? `Shuffling "${crate.name}"` : `Playing "${crate.name}"`);
  };

  const handleShareCrate = (crate, e) => {
    if (e) e.stopPropagation();
    const url = generateShareUrl(crate);
    if (!url) {
      showToast?.('Add at least 1 track to share this playlist');
      return;
    }
    if (navigator.clipboard) {
      navigator.clipboard.writeText(url);
      setCopiedCrateId(crate.id);
      showToast?.(`Share link copied for "${crate.name}"`);
      setTimeout(() => setCopiedCrateId(null), 2500);
    }
  };

  const handleCreateCrateSubmit = (e) => {
    e.preventDefault();
    if (!newCrateName.trim()) return;
    const created = createPlaylist(newCrateName.trim(), newCrateDesc.trim());
    if (created) {
      showToast?.(`Created "${created.name}"`);
      setNewCrateName('');
      setNewCrateDesc('');
      setIsCreatingCrate(false);
      setSelectedCrateId(created.id);
    }
  };

  const handleImportFile = (e) => {
    const file = e.target.files?.[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = (ev) => {
      const ok = importFullArchive(ev.target?.result);
      showToast?.(ok ? 'Library backup restored' : 'Invalid backup file');
    };
    reader.readAsText(file);
    e.target.value = '';
  };

  return (
    <div className="w-full max-w-[1440px] mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-36 space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 className="font-space text-2xl sm:text-3xl font-semibold tracking-tight text-white">
            Library
          </h1>
          <p className="text-sm text-zinc-400 mt-1">
            Your liked tracks, custom playlists, listening history, and backups.
          </p>
        </div>

        {/* Tabs */}
        <div className="flex items-center gap-1.5 p-1 rounded-xl bg-[#111114] border border-white/[0.07] overflow-x-auto">
          {TABS.map((tab) => {
            const active = activeTab === tab.id;
            return (
              <button
                key={tab.id}
                onClick={() => {
                  setActiveTab(tab.id);
                  setSelectedCrateId(null);
                }}
                className={`px-3 py-1.5 rounded-lg text-xs font-medium whitespace-nowrap transition-colors cursor-pointer flex items-center gap-1.5 ${
                  active ? 'bg-white text-black' : 'text-zinc-400 hover:text-white'
                }`}
              >
                <span>{tab.label}</span>
                {tab.id === 'offline' && activeDownloads.length > 0 && (
                  <span className="px-1.5 py-0.5 rounded-full bg-cyan-500 text-black text-[10px] font-bold leading-none animate-pulse">
                    {activeDownloads.length}
                  </span>
                )}
              </button>
            );
          })}
        </div>
      </div>

      {/* Tab 1: Liked Songs */}
      {activeTab === 'vault' && (
        <div className="space-y-4">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div className="relative flex-1 max-w-md">
              <Search className="w-4 h-4 text-zinc-500 absolute left-3.5 top-1/2 -translate-y-1/2" />
              <input
                type="text"
                value={vaultSearch}
                onChange={(e) => setVaultSearch(e.target.value)}
                placeholder="Filter liked songs..."
                className="w-full pl-10 pr-4 py-2 rounded-xl bg-[#111114] border border-white/[0.08] text-sm text-zinc-100 placeholder-zinc-500 focus:outline-none focus:border-white/25"
              />
            </div>

            {vaultTracks.length > 0 && (
              <div className="flex items-center gap-2">
                <button
                  onClick={() => handlePlayAllVault(false)}
                  className="flex items-center gap-1.5 px-3.5 py-2 rounded-full bg-white text-black hover:bg-zinc-200 text-xs font-medium cursor-pointer"
                >
                  <Play className="w-3.5 h-3.5 fill-current" />
                  <span>Play All ({vaultTracks.length})</span>
                </button>
                <button
                  onClick={() => handlePlayAllVault(true)}
                  className="flex items-center gap-1.5 px-3.5 py-2 rounded-full bg-[#111114] hover:bg-[#18181d] border border-white/[0.08] text-zinc-200 text-xs font-medium cursor-pointer"
                >
                  <Shuffle className="w-3.5 h-3.5" />
                  <span>Shuffle</span>
                </button>
              </div>
            )}
          </div>

          {filteredVault.length === 0 ? (
            <div className="py-20 text-center rounded-2xl bg-[#111114] border border-white/[0.06]">
              <Heart className="w-8 h-8 text-zinc-600 mx-auto mb-3" />
              <p className="text-sm text-zinc-300 font-medium">No liked songs yet</p>
              <p className="text-xs text-zinc-500 mt-1">
                Click the heart icon on any track to save it here.
              </p>
            </div>
          ) : (
            <div className="bg-[#111114] border border-white/[0.06] rounded-2xl divide-y divide-white/[0.05]">
              {filteredVault.map((track, idx) => {
                const isCurrent = currentTrack?.id === track.id;
                return (
                  <div
                    key={track.id || idx}
                    onMouseEnter={() => preloadTrack(track)}
                    onClick={() =>
                      isCurrent ? togglePlay() : playDirectTrack(track, filteredVault)
                    }
                    className={`flex items-center gap-3 px-4 py-2.5 transition-colors cursor-pointer ${
                      isCurrent ? 'bg-white/[0.07]' : 'hover:bg-white/[0.04]'
                    }`}
                  >
                    <span className="w-6 text-xs font-mono text-zinc-500 text-right tabular-nums">
                      {isCurrent && isPlaying ? '▶' : idx + 1}
                    </span>
                    <img
                      src={track.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
                      alt={track.title}
                      className="w-10 h-10 rounded-lg object-cover flex-shrink-0 bg-zinc-900"
                    />
                    <div className="min-w-0 flex-1">
                      <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
                      <div className="text-xs text-zinc-400 truncate">{track.artist}</div>
                    </div>
                    <span className="hidden sm:inline text-xs font-mono text-zinc-500 tabular-nums">
                      {formatTime(track.duration || 210)}
                    </span>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        openAddToPlaylist(track);
                      }}
                      className="p-1.5 rounded-lg text-zinc-500 hover:text-white cursor-pointer"
                      title="Add to playlist"
                    >
                      <FolderPlus className="w-4 h-4" />
                    </button>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        toggleLike(track);
                      }}
                      className="p-1.5 rounded-lg text-rose-400 hover:text-rose-300 cursor-pointer"
                      title="Remove from Liked Songs"
                    >
                      <Heart className="w-4 h-4 fill-current" />
                    </button>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* Tab 2: Playlists */}
      {activeTab === 'crates' && !selectedCrate && (
        <div className="space-y-4">
          <div className="flex items-center justify-between">
            <span className="text-xs text-zinc-400">{playlists.length} playlists</span>
            <button
              onClick={() => setIsCreatingCrate((v) => !v)}
              className="flex items-center gap-1.5 px-3.5 py-2 rounded-full bg-white text-black hover:bg-zinc-200 text-xs font-medium cursor-pointer"
            >
              <Plus className="w-3.5 h-3.5" />
              <span>New Playlist</span>
            </button>
          </div>

          {isCreatingCrate && (
            <form
              onSubmit={handleCreateCrateSubmit}
              className="p-4 rounded-2xl bg-[#111114] border border-white/[0.1] space-y-3 max-w-lg"
            >
              <input
                type="text"
                value={newCrateName}
                onChange={(e) => setNewCrateName(e.target.value)}
                placeholder="Playlist name"
                className="w-full px-3 py-2 rounded-lg bg-[#09090b] border border-white/[0.08] text-sm text-white placeholder-zinc-500 focus:outline-none focus:border-white/25"
                autoFocus
              />
              <input
                type="text"
                value={newCrateDesc}
                onChange={(e) => setNewCrateDesc(e.target.value)}
                placeholder="Description (optional)"
                className="w-full px-3 py-2 rounded-lg bg-[#09090b] border border-white/[0.08] text-sm text-white placeholder-zinc-500 focus:outline-none focus:border-white/25"
              />
              <div className="flex items-center gap-2">
                <button
                  type="submit"
                  className="px-4 py-1.5 rounded-lg bg-white text-black text-xs font-medium cursor-pointer"
                >
                  Create
                </button>
                <button
                  type="button"
                  onClick={() => setIsCreatingCrate(false)}
                  className="px-4 py-1.5 rounded-lg bg-white/[0.06] text-zinc-300 text-xs cursor-pointer"
                >
                  Cancel
                </button>
              </div>
            </form>
          )}

          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            {playlists.map((crate) => (
              <div
                key={crate.id}
                onClick={() => setSelectedCrateId(crate.id)}
                className="p-4 rounded-2xl bg-[#111114] hover:bg-[#18181d] border border-white/[0.06] transition-colors cursor-pointer flex flex-col justify-between gap-4"
              >
                <div className="flex items-start justify-between gap-3">
                  <div className="flex items-center gap-3 min-w-0">
                    <div
                      className="w-11 h-11 rounded-xl flex items-center justify-center flex-shrink-0 border border-white/10"
                      style={{ backgroundColor: `${crate.color || '#ffffff'}15` }}
                    >
                      <ListMusic className="w-5 h-5 text-zinc-200" />
                    </div>
                    <div className="min-w-0">
                      <div className="text-sm font-medium text-white truncate">{crate.name}</div>
                      <div className="text-xs text-zinc-400 truncate mt-0.5">
                        {crate.tracks?.length || 0} tracks
                      </div>
                    </div>
                  </div>
                </div>

                {crate.description && (
                  <p className="text-xs text-zinc-500 line-clamp-2">{crate.description}</p>
                )}

                <div className="flex items-center justify-between pt-2 border-t border-white/[0.05]">
                  <button
                    onClick={(e) => {
                      e.stopPropagation();
                      handlePlayCrate(crate, false);
                    }}
                    className="flex items-center gap-1.5 text-xs font-medium text-zinc-200 hover:text-white cursor-pointer"
                  >
                    <Play className="w-3.5 h-3.5 fill-current" />
                    <span>Play</span>
                  </button>
                  <div className="flex items-center gap-1">
                    <button
                      onClick={(e) => handleShareCrate(crate, e)}
                      className="p-1.5 rounded-lg text-zinc-500 hover:text-white cursor-pointer"
                      title="Copy share link"
                    >
                      {copiedCrateId === crate.id ? (
                        <Check className="w-3.5 h-3.5 text-emerald-400" />
                      ) : (
                        <Share2 className="w-3.5 h-3.5" />
                      )}
                    </button>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        deletePlaylist(crate.id);
                        showToast?.(`Deleted "${crate.name}"`);
                      }}
                      className="p-1.5 rounded-lg text-zinc-500 hover:text-rose-400 cursor-pointer"
                      title="Delete playlist"
                    >
                      <Trash2 className="w-3.5 h-3.5" />
                    </button>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Selected Playlist Detail */}
      {activeTab === 'crates' && selectedCrate && (
        <div className="space-y-4">
          <div className="flex items-center justify-between gap-4">
            <button
              onClick={() => setSelectedCrateId(null)}
              className="flex items-center gap-1.5 text-xs text-zinc-400 hover:text-white cursor-pointer"
            >
              <ArrowLeft className="w-4 h-4" />
              <span>All Playlists</span>
            </button>

            <div className="flex items-center gap-2">
              <button
                onClick={() => handlePlayCrate(selectedCrate, false)}
                className="flex items-center gap-1.5 px-3.5 py-1.5 rounded-full bg-white text-black text-xs font-medium cursor-pointer"
              >
                <Play className="w-3.5 h-3.5 fill-current" />
                <span>Play</span>
              </button>
              <button
                onClick={(e) => handleShareCrate(selectedCrate, e)}
                className="flex items-center gap-1.5 px-3.5 py-1.5 rounded-full bg-[#111114] border border-white/[0.08] text-zinc-200 text-xs cursor-pointer"
              >
                <Share2 className="w-3.5 h-3.5" />
                <span>Share</span>
              </button>
            </div>
          </div>

          <div className="p-5 rounded-2xl bg-[#111114] border border-white/[0.06]">
            <h2 className="font-space text-xl font-semibold text-white">{selectedCrate.name}</h2>
            {selectedCrate.description && (
              <p className="text-xs text-zinc-400 mt-1">{selectedCrate.description}</p>
            )}
          </div>

          {!selectedCrate.tracks?.length ? (
            <div className="py-16 text-center rounded-2xl bg-[#111114] border border-white/[0.06] text-xs text-zinc-500">
              This playlist is empty. Add tracks from Home, Explore, or Liked Songs.
            </div>
          ) : (
            <div className="bg-[#111114] border border-white/[0.06] rounded-2xl divide-y divide-white/[0.05]">
              {selectedCrate.tracks.map((track, idx) => (
                <div
                  key={`${track.id}_${idx}`}
                  onMouseEnter={() => preloadTrack(track)}
                  onClick={() => playDirectTrack(track, selectedCrate.tracks)}
                  className="flex items-center gap-3 px-4 py-2.5 hover:bg-white/[0.04] transition-colors cursor-pointer"
                >
                  <span className="w-6 text-xs font-mono text-zinc-500 text-right">{idx + 1}</span>
                  <img
                    src={track.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
                    alt={track.title}
                    className="w-10 h-10 rounded-lg object-cover bg-zinc-900"
                  />
                  <div className="min-w-0 flex-1">
                    <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
                    <div className="text-xs text-zinc-400 truncate">{track.artist}</div>
                  </div>
                  <button
                    onClick={(e) => {
                      e.stopPropagation();
                      removeTrackFromPlaylist(selectedCrate.id, track.id);
                    }}
                    className="p-1.5 rounded-lg text-zinc-500 hover:text-rose-400 cursor-pointer"
                    title="Remove from playlist"
                  >
                    <Trash2 className="w-4 h-4" />
                  </button>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {/* Tab 3: Offline Downloads & Local Music Files */}
      {activeTab === 'offline' && (
        <div className="space-y-4">
          <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3">
            <div className="relative flex-1 max-w-md">
              <Search className="w-4 h-4 text-zinc-500 absolute left-3.5 top-1/2 -translate-y-1/2" />
              <input
                type="text"
                value={offlineSearch}
                onChange={(e) => setOfflineSearch(e.target.value)}
                placeholder="Search offline downloads & local files..."
                className="w-full pl-10 pr-4 py-2 rounded-xl bg-[#111114] border border-white/[0.08] text-sm text-zinc-100 placeholder-zinc-500 focus:outline-none focus:border-white/25"
              />
            </div>

            <div className="flex flex-wrap items-center gap-2">
              {nativeBridge.isAndroidApp() ? (
                <button
                  onClick={() => nativeBridge.pickLocalAudioFiles()}
                  className="flex items-center gap-1.5 px-3.5 py-2 rounded-full bg-white text-black hover:bg-zinc-200 text-xs font-medium cursor-pointer"
                >
                  <FolderOpen className="w-3.5 h-3.5" />
                  <span>Import Device Audio</span>
                </button>
              ) : (
                <label className="flex items-center gap-1.5 px-3.5 py-2 rounded-full bg-white text-black hover:bg-zinc-200 text-xs font-medium cursor-pointer">
                  <FolderOpen className="w-3.5 h-3.5" />
                  <span>Import Local Audio</span>
                  <input
                    type="file"
                    accept="audio/*"
                    multiple
                    onChange={(e) => {
                      if (e.target.files?.length) importLocalAudioFiles(e.target.files, 'Local Files');
                      e.target.value = '';
                    }}
                    className="hidden"
                  />
                </label>
              )}

              {filteredOffline.length > 0 && (
                <>
                  <button
                    onClick={() => {
                      setStationTracks(filteredOffline, false);
                      playDirectTrack(filteredOffline[0], filteredOffline);
                    }}
                    className="flex items-center gap-1.5 px-3.5 py-2 rounded-full bg-[#111114] hover:bg-[#18181d] border border-white/[0.08] text-zinc-200 text-xs font-medium cursor-pointer"
                  >
                    <Play className="w-3.5 h-3.5 fill-current" />
                    <span>Play All ({filteredOffline.length})</span>
                  </button>
                  <button
                    onClick={clearOfflineLibrary}
                    className="px-3 py-2 rounded-full bg-[#111114] hover:bg-rose-500/10 border border-white/[0.08] text-zinc-400 hover:text-rose-400 text-xs cursor-pointer"
                  >
                    Clear ({offlineSizeMb} MB)
                  </button>
                </>
              )}
            </div>
          </div>

          {/* Active Downloads Progress Queue */}
          {activeDownloads.length > 0 && (
            <div className="bg-[#111114] border border-cyan-500/20 rounded-2xl p-4 space-y-3">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-2">
                  <span className="w-2 h-2 rounded-full bg-cyan-400 animate-ping" />
                  <h3 className="text-xs font-semibold uppercase tracking-wider text-zinc-200">
                    Active Downloads ({activeDownloads.length})
                  </h3>
                </div>
              </div>
              <div className="space-y-2.5">
                {activeDownloads.map((dl) => {
                  const loadedMb = ((dl.loadedBytes || 0) / (1024 * 1024)).toFixed(1);
                  const totalMb = dl.totalBytes > 0 ? ((dl.totalBytes || 0) / (1024 * 1024)).toFixed(1) : null;
                  const isErr = dl.status === 'error';
                  return (
                    <div
                      key={dl.id}
                      className="flex items-center gap-3 p-3 rounded-xl bg-[#09090b] border border-white/[0.06]"
                    >
                      <img
                        src={dl.thumbnail || '/viberr-icon.svg'}
                        alt={dl.title}
                        className="w-10 h-10 rounded-lg object-cover bg-zinc-900 flex-shrink-0"
                        onError={(e) => {
                          e.target.src = '/viberr-icon.svg';
                        }}
                      />
                      <div className="min-w-0 flex-1 space-y-1.5">
                        <div className="flex items-center justify-between gap-2">
                          <div className="min-w-0">
                            <div className="text-sm font-medium text-white truncate">{dl.title}</div>
                            <div className="text-xs text-zinc-400 truncate">{dl.artist}</div>
                          </div>
                          <span className={`text-xs font-mono tabular-nums flex-shrink-0 ${isErr ? 'text-rose-400' : 'text-cyan-400'}`}>
                            {isErr ? 'Failed' : `${dl.progress}%`}
                          </span>
                        </div>
                        {isErr ? (
                          <p className="text-[11px] text-rose-400 truncate">{dl.error || 'Download failed'}</p>
                        ) : (
                          <>
                            <div className="w-full h-1.5 rounded-full bg-white/[0.08] overflow-hidden">
                              <div
                                className="h-full bg-cyan-400 transition-all duration-200"
                                style={{ width: `${Math.max(4, dl.progress || 0)}%` }}
                              />
                            </div>
                            <div className="flex items-center justify-between text-[11px] font-mono text-zinc-500">
                              <span>
                                {totalMb ? `${loadedMb} MB / ${totalMb} MB` : `${loadedMb} MB downloaded`}
                              </span>
                              {dl.bytesPerSec > 0 && (
                                <span className="text-cyan-400/90">
                                  {dl.bytesPerSec >= 1024 * 1024
                                    ? `${(dl.bytesPerSec / (1024 * 1024)).toFixed(2)} MB/s`
                                    : `${Math.round(dl.bytesPerSec / 1024)} KB/s`}
                                </span>
                              )}
                            </div>
                          </>
                        )}
                      </div>
                      <div className="flex items-center gap-1 flex-shrink-0">
                        {isErr && (
                          <button
                            onClick={() => retryDownload(dl.id)}
                            className="flex items-center gap-1 px-2.5 py-1.5 rounded-lg bg-white text-black hover:bg-zinc-200 text-xs font-medium cursor-pointer"
                            title="Retry download"
                          >
                            <RotateCw className="w-3.5 h-3.5" />
                            <span>Retry</span>
                          </button>
                        )}
                        <button
                          onClick={() => cancelDownload(dl.id)}
                          className="p-1.5 rounded-lg text-zinc-500 hover:text-rose-400 hover:bg-white/[0.05] cursor-pointer"
                          title={isErr ? 'Dismiss failed download' : 'Cancel download'}
                          aria-label={isErr ? 'Dismiss failed download' : 'Cancel download'}
                        >
                          <X className="w-4 h-4" />
                        </button>
                      </div>
                    </div>
                  );
                })}
              </div>
            </div>
          )}

          {/* Folder Filter Pills */}
          <div className="flex items-center gap-1.5 flex-wrap">
            {offlineFolders.map((folder) => (
              <button
                key={folder}
                onClick={() => setOfflineFolderFilter(folder)}
                className={`px-3 py-1 rounded-full text-xs font-medium cursor-pointer transition-colors ${
                  offlineFolderFilter === folder
                    ? 'bg-white text-black'
                    : 'bg-[#111114] text-zinc-400 hover:text-white border border-white/[0.07]'
                }`}
              >
                {folder}
              </button>
            ))}
          </div>

          {filteredOffline.length === 0 ? (
            <div className="py-16 text-center rounded-2xl bg-[#111114] border border-white/[0.06] space-y-2">
              <HardDrive className="w-8 h-8 text-zinc-600 mx-auto" />
              <p className="text-sm text-zinc-300 font-medium">No offline tracks yet</p>
              <p className="text-xs text-zinc-500 max-w-sm mx-auto">
                Download tracks from Home or Explore, or import your own MP3, FLAC, WAV, or M4A files to play offline anytime.
              </p>
            </div>
          ) : (
            <div className="bg-[#111114] border border-white/[0.06] rounded-2xl divide-y divide-white/[0.05]">
              {filteredOffline.map((track, idx) => {
                const isCurrent = currentTrack?.id === track.id;
                return (
                  <div
                    key={track.id || idx}
                    onClick={() =>
                      isCurrent ? togglePlay() : playDirectTrack(track, filteredOffline)
                    }
                    className={`flex items-center gap-3 px-4 py-2.5 transition-colors cursor-pointer ${
                      isCurrent ? 'bg-white/[0.07]' : 'hover:bg-white/[0.04]'
                    }`}
                  >
                    <span className="w-6 text-xs font-mono text-zinc-500 text-right tabular-nums">
                      {isCurrent && isPlaying ? '▶' : idx + 1}
                    </span>
                    <img
                      src={track.thumbnail || '/viberr-icon.svg'}
                      alt={track.title}
                      className="w-10 h-10 rounded-lg object-cover flex-shrink-0 bg-zinc-900"
                      onError={(e) => {
                        e.target.src = '/viberr-icon.svg';
                      }}
                    />
                    <div className="min-w-0 flex-1">
                      <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
                      <div className="text-xs text-zinc-400 truncate">
                        {track.artist} · {track.folder || 'Offline'}
                        {track.sizeBytes > 0 ? ` · ${(track.sizeBytes / (1024 * 1024)).toFixed(1)} MB` : ''}
                      </div>
                    </div>
                    <span className="hidden sm:inline text-xs font-mono text-zinc-500 tabular-nums">
                      {formatTime(track.duration || 210)}
                    </span>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        openAddToPlaylist(track);
                      }}
                      className="p-1.5 rounded-lg text-zinc-500 hover:text-white cursor-pointer"
                      title="Add to playlist"
                    >
                      <FolderPlus className="w-4 h-4" />
                    </button>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        deleteOfflineTrack(track.id);
                      }}
                      className="p-1.5 rounded-lg text-zinc-500 hover:text-rose-400 cursor-pointer"
                      title="Delete offline copy"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      )}

      {/* Tab 4: History */}
      {activeTab === 'history' && (
        <div className="space-y-4">
          <div className="flex items-center justify-between">
            <span className="text-xs text-zinc-400">{history.length} recent tracks</span>
            {history.length > 0 && (
              <button
                onClick={() => {
                  clearHistory();
                  showToast?.('History cleared');
                }}
                className="text-xs text-zinc-400 hover:text-rose-400 cursor-pointer"
              >
                Clear History
              </button>
            )}
          </div>

          {history.length === 0 ? (
            <div className="py-20 text-center rounded-2xl bg-[#111114] border border-white/[0.06]">
              <Clock className="w-8 h-8 text-zinc-600 mx-auto mb-3" />
              <p className="text-sm text-zinc-300 font-medium">No listening history yet</p>
            </div>
          ) : (
            <div className="bg-[#111114] border border-white/[0.06] rounded-2xl divide-y divide-white/[0.05]">
              {history.map((track, idx) => (
                <div
                  key={`${track.id}_${idx}`}
                  onMouseEnter={() => preloadTrack(track)}
                  onClick={() => playDirectTrack(track, history)}
                  className="flex items-center gap-3 px-4 py-2.5 hover:bg-white/[0.04] transition-colors cursor-pointer"
                >
                  <img
                    src={track.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
                    alt={track.title}
                    className="w-10 h-10 rounded-lg object-cover bg-zinc-900"
                  />
                  <div className="min-w-0 flex-1">
                    <div className="text-sm font-medium text-zinc-100 truncate">{track.title}</div>
                    <div className="text-xs text-zinc-400 truncate">{track.artist}</div>
                  </div>
                  <span className="text-xs font-mono text-zinc-500">
                    {formatTime(track.duration || 210)}
                  </span>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {/* Tab 4: Backup */}
      {activeTab === 'backup' && (
        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div className="p-6 rounded-2xl bg-[#111114] border border-white/[0.06] space-y-4">
            <h3 className="font-space text-base font-medium text-white">Export Library</h3>
            <p className="text-xs text-zinc-400 leading-relaxed">
              Download your liked songs, playlists, and listening history as a portable JSON file.
            </p>
            <button
              onClick={() => {
                exportFullArchive();
                showToast?.('Library exported');
              }}
              className="flex items-center gap-2 px-4 py-2 rounded-lg bg-white text-black hover:bg-zinc-200 text-xs font-medium cursor-pointer"
            >
              <Download className="w-4 h-4" />
              <span>Download JSON Backup</span>
            </button>
          </div>

          <div className="p-6 rounded-2xl bg-[#111114] border border-white/[0.06] space-y-4">
            <h3 className="font-space text-base font-medium text-white">Restore Library</h3>
            <p className="text-xs text-zinc-400 leading-relaxed">
              Import a previously exported Viberr JSON backup file to restore your playlists and liked tracks.
            </p>
            <label className="inline-flex items-center gap-2 px-4 py-2 rounded-lg bg-white/[0.06] hover:bg-white/[0.1] border border-white/[0.08] text-xs font-medium text-white cursor-pointer">
              <Upload className="w-4 h-4" />
              <span>Choose Backup File</span>
              <input type="file" accept=".json,application/json" onChange={handleImportFile} className="hidden" />
            </label>
          </div>
        </div>
      )}
    </div>
  );
}
