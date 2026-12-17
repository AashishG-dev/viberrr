import React, { useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { ListMusic, Radio, X, Trash2, Shuffle, Play } from 'lucide-react';
import { useAudio } from '../context/AudioContext';
import { STATIONS } from '../data/stationsData';
import { formatTime } from '../utils/formatters';

export default function RightQueueSidebar({ isOpen, onClose }) {
  const [activeTab, setActiveTab] = useState('queue'); // 'queue' | 'stations'
  const {
    currentTrack,
    currentTrackIndex,
    tracks,
    selectTrack,
    currentStation,
    handleSelectStation,
    toggleShuffle,
    isShuffled,
    userQueue,
    removeFromUserQueue,
    clearUserQueue,
    playDirectTrack
  } = useAudio();

  return (
    <AnimatePresence>
      {isOpen && (
        <>
          {/* Click-outside backdrop */}
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            onClick={onClose}
            className="fixed inset-0 bg-black/50 backdrop-blur-xs z-40"
          />

          <motion.aside
            initial={{ x: '100%' }}
            animate={{ x: 0 }}
            exit={{ x: '100%' }}
            transition={{ type: 'spring', damping: 30, stiffness: 320 }}
            className="fixed top-0 right-0 w-full sm:w-96 h-full z-50 border-l border-white/[0.08] bg-[#0b0b0e] text-zinc-100 flex flex-col shadow-2xl"
          >
            {/* Header */}
            <div className="p-4 border-b border-white/[0.06] flex items-center justify-between">
              <div className="flex items-center gap-2.5">
                <ListMusic className="w-4 h-4 text-zinc-400" />
                <div>
                  <h3 className="text-sm font-semibold text-white">Queue</h3>
                  <p className="text-[11px] text-zinc-500">
                    {userQueue?.length || 0} up next · {tracks.length} in station
                  </p>
                </div>
              </div>

              <div className="flex items-center gap-1.5">
                <button
                  onClick={toggleShuffle}
                  className={`p-2 rounded-lg border transition-colors cursor-pointer ${
                    isShuffled
                      ? 'bg-white text-black border-white'
                      : 'bg-white/[0.04] border-white/[0.07] text-zinc-400 hover:text-white'
                  }`}
                  title={isShuffled ? 'Shuffle On' : 'Shuffle Off'}
                >
                  <Shuffle className="w-3.5 h-3.5" />
                </button>
                <button
                  onClick={onClose}
                  className="p-2 rounded-lg bg-white/[0.04] hover:bg-white/[0.08] border border-white/[0.07] text-zinc-400 hover:text-white cursor-pointer"
                  aria-label="Close Queue"
                >
                  <X className="w-4 h-4" />
                </button>
              </div>
            </div>

            {/* Tabs */}
            <div className="flex items-center gap-1.5 p-2.5 border-b border-white/[0.06]">
              <button
                onClick={() => setActiveTab('queue')}
                className={`flex-1 py-1.5 rounded-lg text-xs font-medium transition-colors cursor-pointer ${
                  activeTab === 'queue'
                    ? 'bg-white/[0.1] text-white'
                    : 'text-zinc-400 hover:text-white'
                }`}
              >
                Up Next ({userQueue?.length || 0})
              </button>
              <button
                onClick={() => setActiveTab('stations')}
                className={`flex-1 py-1.5 rounded-lg text-xs font-medium transition-colors cursor-pointer ${
                  activeTab === 'stations'
                    ? 'bg-white/[0.1] text-white'
                    : 'text-zinc-400 hover:text-white'
                }`}
              >
                Stations ({STATIONS.length})
              </button>
            </div>

            {/* Body */}
            <div className="flex-1 overflow-y-auto p-3 space-y-5 custom-scroll pb-24">
              {activeTab === 'queue' ? (
                <>
                  {/* Now Playing */}
                  {currentTrack && (
                    <div className="space-y-1.5">
                      <span className="text-[11px] font-medium uppercase tracking-wider text-zinc-500 px-1">
                        Now Playing
                      </span>
                      <div className="flex items-center gap-3 p-2.5 rounded-xl bg-white/[0.07] border border-white/[0.1]">
                        <img
                          src={currentTrack.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
                          alt={currentTrack.title}
                          className="w-10 h-10 rounded-lg object-cover bg-zinc-900 flex-shrink-0"
                        />
                        <div className="min-w-0 flex-1">
                          <div className="text-xs font-medium text-white truncate">
                            {currentTrack.title}
                          </div>
                          <div className="text-[11px] text-zinc-400 truncate">
                            {currentTrack.artist}
                          </div>
                        </div>
                        <span className="text-[10px] font-medium text-emerald-400 px-2 py-0.5 rounded-full bg-emerald-400/10">
                          Playing
                        </span>
                      </div>
                    </div>
                  )}

                  {/* User Up Next Queue */}
                  {userQueue && userQueue.length > 0 && (
                    <div className="space-y-1.5">
                      <div className="flex items-center justify-between px-1">
                        <span className="text-[11px] font-medium uppercase tracking-wider text-zinc-500">
                          Queued Next
                        </span>
                        <button
                          onClick={clearUserQueue}
                          className="text-[11px] text-zinc-500 hover:text-rose-400 cursor-pointer"
                        >
                          Clear
                        </button>
                      </div>
                      <div className="space-y-1">
                        {userQueue.map((track, idx) => (
                          <div
                            key={`${track.id}_q_${idx}`}
                            onClick={() => {
                              removeFromUserQueue(idx);
                              playDirectTrack(track, tracks);
                            }}
                            className="flex items-center gap-2.5 p-2 rounded-xl hover:bg-white/[0.05] transition-colors cursor-pointer group"
                          >
                            <img
                              src={track.thumbnail || 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=200&q=80'}
                              alt={track.title}
                              className="w-9 h-9 rounded-lg object-cover bg-zinc-900 flex-shrink-0"
                            />
                            <div className="min-w-0 flex-1">
                              <div className="text-xs font-medium text-zinc-200 truncate">
                                {track.title}
                              </div>
                              <div className="text-[11px] text-zinc-500 truncate">
                                {track.artist}
                              </div>
                            </div>
                            <button
                              onClick={(e) => {
                                e.stopPropagation();
                                removeFromUserQueue(idx);
                              }}
                              className="p-1 text-zinc-500 hover:text-rose-400 opacity-0 group-hover:opacity-100 cursor-pointer"
                              aria-label="Remove from queue"
                            >
                              <Trash2 className="w-3.5 h-3.5" />
                            </button>
                          </div>
                        ))}
                      </div>
                    </div>
                  )}

                  {/* Station Tracks */}
                  <div className="space-y-1.5">
                    <span className="text-[11px] font-medium uppercase tracking-wider text-zinc-500 px-1">
                      Next in {currentStation?.name || 'Station'}
                    </span>
                    <div className="space-y-0.5">
                      {tracks.slice(0, 60).map((track, idx) => {
                        const isActive = idx === currentTrackIndex;
                        return (
                          <button
                            key={`${track.id}_${idx}`}
                            onClick={() => selectTrack(idx)}
                            className={`w-full flex items-center gap-2.5 p-2 rounded-xl text-left transition-colors cursor-pointer ${
                              isActive ? 'bg-white/[0.08] text-white' : 'hover:bg-white/[0.04] text-zinc-300'
                            }`}
                          >
                            <span className="w-5 text-[11px] font-mono text-zinc-500 text-right tabular-nums">
                              {isActive ? <Play className="w-3 h-3 inline fill-current text-emerald-400" /> : idx + 1}
                            </span>
                            <div className="min-w-0 flex-1">
                              <div className="text-xs font-medium truncate">{track.title}</div>
                              <div className="text-[11px] text-zinc-500 truncate">{track.artist}</div>
                            </div>
                            <span className="text-[11px] font-mono text-zinc-500 tabular-nums">
                              {formatTime(track.duration || 210)}
                            </span>
                          </button>
                        );
                      })}
                    </div>
                  </div>
                </>
              ) : (
                <div className="space-y-1">
                  {STATIONS.map((st) => {
                    const isActive = currentStation?.id === st.id;
                    return (
                      <button
                        key={st.id}
                        onClick={() => handleSelectStation(st)}
                        className={`w-full flex items-center justify-between p-2.5 rounded-xl text-left transition-colors cursor-pointer ${
                          isActive
                            ? 'bg-white/[0.09] text-white'
                            : 'hover:bg-white/[0.04] text-zinc-300'
                        }`}
                      >
                        <div className="flex items-center gap-2.5 min-w-0">
                          <Radio className="w-4 h-4 text-zinc-400 flex-shrink-0" />
                          <div className="min-w-0">
                            <div className="text-xs font-medium truncate">{st.name}</div>
                            <div className="text-[11px] text-zinc-500 truncate">
                              {st.songs?.length || 0} tracks
                            </div>
                          </div>
                        </div>
                        {isActive && (
                          <span className="w-1.5 h-1.5 rounded-full bg-emerald-400 flex-shrink-0" />
                        )}
                      </button>
                    );
                  })}
                </div>
              )}
            </div>
          </motion.aside>
        </>
      )}
    </AnimatePresence>
  );
}
