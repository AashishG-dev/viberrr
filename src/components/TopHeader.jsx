import React, { useState, useRef, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import {
  Search,
  ChevronDown,
  Radio,
  ListMusic,
  Waves,
  SlidersHorizontal,
  Settings
} from 'lucide-react';
import { STATIONS } from '../data/stationsData';
import { useAudio } from '../context/AudioContext';

export default function TopHeader({
  currentStation,
  onSelectStation,
  onOpenAudioSource,
  onOpenAmbientFx,
  onOpenGlobalSearch,
  onOpenSettings,
  onToggleQueue,
  isQueueOpen,
  currentAudioSource
}) {
  const navigate = useNavigate();
  const { userQueue, activeEffects } = useAudio();
  const [isStationMenuOpen, setIsStationMenuOpen] = useState(false);
  const [stationSearch, setStationSearch] = useState('');
  const dropdownRef = useRef(null);

  useEffect(() => {
    const handleClickOutside = (e) => {
      if (dropdownRef.current && !dropdownRef.current.contains(e.target)) {
        setIsStationMenuOpen(false);
      }
    };
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  const filteredStations = STATIONS.filter(
    (st) =>
      st.name.toLowerCase().includes(stationSearch.toLowerCase()) ||
      st.tagline?.toLowerCase().includes(stationSearch.toLowerCase())
  );

  const activeEffectsCount = Object.values(activeEffects || {}).filter((v) => v > 0).length;

  return (
    <header className="sticky top-0 z-30 w-full h-14 bg-[#09090b]/85 backdrop-blur-xl border-b border-white/[0.06] px-4 sm:px-6 lg:px-8 flex items-center justify-between gap-3 select-none">
      {/* Left: Mobile Brand + Station Switcher */}
      <div className="flex items-center gap-3 min-w-0 relative" ref={dropdownRef}>
        <button
          onClick={() => navigate('/')}
          className="md:hidden w-7 h-7 rounded-lg overflow-hidden bg-white/5 border border-white/10 flex-shrink-0 cursor-pointer"
          aria-label="Viberr Home"
        >
          <img src="/viberr-icon.svg" alt="Viberr" className="w-full h-full object-cover" />
        </button>

        <button
          onClick={() => setIsStationMenuOpen((prev) => !prev)}
          className="flex items-center gap-1.5 sm:gap-2 px-2.5 sm:px-3 py-1.5 rounded-lg bg-white/[0.04] hover:bg-white/[0.08] border border-white/[0.07] text-xs text-zinc-200 transition-colors cursor-pointer min-w-0"
          title="Switch Station"
        >
          <Radio className="w-3.5 h-3.5 text-zinc-400 flex-shrink-0" />
          <span className="truncate font-medium max-w-[100px] min-[380px]:max-w-[150px] sm:max-w-[220px]">
            {currentStation?.name || 'Select Station'}
          </span>
          <ChevronDown className="w-3.5 h-3.5 text-zinc-500 flex-shrink-0" />
        </button>

        {/* Clean Station Dropdown */}
        {isStationMenuOpen && (
          <div className="absolute top-12 left-0 w-72 sm:w-80 bg-[#121216] border border-white/[0.1] rounded-xl shadow-2xl overflow-hidden z-50 flex flex-col">
            <div className="p-2.5 border-b border-white/[0.06]">
              <input
                type="text"
                value={stationSearch}
                onChange={(e) => setStationSearch(e.target.value)}
                placeholder="Filter stations..."
                className="w-full px-3 py-1.5 rounded-lg bg-white/[0.04] border border-white/[0.08] text-xs text-zinc-100 placeholder-zinc-500 focus:outline-none focus:border-white/25"
                autoFocus
              />
            </div>
            <div className="overflow-y-auto max-h-72 p-1.5 space-y-0.5 custom-scroll">
              {filteredStations.map((station) => {
                const isSelected = currentStation?.id === station.id;
                return (
                  <button
                    key={station.id}
                    onClick={() => {
                      onSelectStation(station);
                      setIsStationMenuOpen(false);
                    }}
                    className={`w-full flex items-center justify-between px-3 py-2 rounded-lg text-left text-xs transition-colors cursor-pointer ${
                      isSelected
                        ? 'bg-white/[0.1] text-white font-medium'
                        : 'text-zinc-400 hover:text-zinc-100 hover:bg-white/[0.04]'
                    }`}
                  >
                    <div className="truncate pr-2">
                      <div className="truncate">{station.name}</div>
                      {station.tagline && (
                        <div className="text-[11px] text-zinc-500 truncate mt-0.5">
                          {station.tagline}
                        </div>
                      )}
                    </div>
                    {isSelected && (
                      <span className="w-1.5 h-1.5 rounded-full bg-emerald-400 flex-shrink-0" />
                    )}
                  </button>
                );
              })}
            </div>
          </div>
        )}
      </div>

      {/* Right: Search (mobile), Audio Source, Ambient FX, Queue */}
      <div className="flex items-center gap-2 flex-shrink-0">
        <button
          onClick={onOpenGlobalSearch}
          className="md:hidden flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg bg-white/[0.04] hover:bg-white/[0.08] border border-white/[0.07] text-xs text-zinc-300 cursor-pointer"
          aria-label="Search"
        >
          <Search className="w-3.5 h-3.5" />
        </button>

        <button
          onClick={onOpenAudioSource}
          className="hidden sm:flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg bg-white/[0.04] hover:bg-white/[0.08] border border-white/[0.07] text-xs text-zinc-300 hover:text-white transition-colors cursor-pointer"
          title="Audio Source"
        >
          <SlidersHorizontal className="w-3.5 h-3.5 text-zinc-400" />
          <span className="truncate max-w-[110px]">
            {currentAudioSource?.name || 'Lossless CDN'}
          </span>
        </button>

        <button
          onClick={onOpenAmbientFx}
          className={`relative p-2 rounded-lg border transition-colors cursor-pointer ${
            activeEffectsCount > 0
              ? 'bg-white/[0.1] border-white/20 text-white'
              : 'bg-white/[0.04] border-white/[0.07] text-zinc-400 hover:text-white hover:bg-white/[0.08]'
          }`}
          title="Ambient Soundscapes (A)"
          aria-label="Ambient Soundscapes"
        >
          <Waves className="w-4 h-4" />
          {activeEffectsCount > 0 && (
            <span className="absolute -top-1 -right-1 w-2 h-2 rounded-full bg-emerald-400" />
          )}
        </button>

        <button
          onClick={onOpenSettings}
          className="p-2 rounded-lg bg-white/[0.04] border border-white/[0.07] text-zinc-400 hover:text-white hover:bg-white/[0.08] transition-colors cursor-pointer"
          title="Settings"
          aria-label="Settings"
        >
          <Settings className="w-4 h-4" />
        </button>

        <button
          onClick={onToggleQueue}
          className={`relative flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg border text-xs transition-colors cursor-pointer ${
            isQueueOpen
              ? 'bg-white text-black border-white font-medium'
              : 'bg-white/[0.04] border-white/[0.07] text-zinc-300 hover:text-white hover:bg-white/[0.08]'
          }`}
          title="Up Next Queue (Q)"
          aria-label="Toggle Queue"
        >
          <ListMusic className="w-3.5 h-3.5" />
          <span className="hidden sm:inline">Queue</span>
          {userQueue?.length > 0 && (
            <span
              className={`px-1.5 py-0.2 rounded-full text-[10px] font-semibold tabular-nums ${
                isQueueOpen ? 'bg-black/15 text-black' : 'bg-white/15 text-white'
              }`}
            >
              {userQueue.length}
            </span>
          )}
        </button>
      </div>
    </header>
  );
}
