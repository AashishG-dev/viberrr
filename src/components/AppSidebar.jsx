import React from 'react';
import { useNavigate, useLocation } from 'react-router-dom';
import {
  Home,
  Compass,
  Library,
  Sliders,
  Search,
  Radio,
  ListMusic,
  Volume2
} from 'lucide-react';
import { useAudio } from '../context/AudioContext';

const PRIMARY_NAV = [
  { id: 'home', label: 'Home', path: '/', icon: Home },
  { id: 'explore', label: 'Explore', path: '/explore', icon: Compass },
  { id: 'library', label: 'Library', path: '/library', icon: Library },
  { id: 'equalizer', label: 'Equalizer', path: '/equalizer', icon: Sliders }
];

export default function AppSidebar({ onOpenSearch }) {
  const navigate = useNavigate();
  const location = useLocation();
  const {
    currentStation,
    handleSelectStation,
    isPlaying,
    playlists,
    recommendations,
    vaultCount
  } = useAudio();

  const quickStations = recommendations?.recommendedStations?.slice(0, 6) || [];

  return (
    <>
      {/* Desktop Left Sidebar */}
      <aside className="hidden md:flex flex-col w-60 lg:w-64 flex-shrink-0 bg-[#0b0b0e] border-r border-white/[0.06] h-screen sticky top-0 pb-4 select-none">
        {/* Brand Header */}
        <div className="h-14 px-5 flex items-center justify-between border-b border-white/[0.05]">
          <button
            onClick={() => navigate('/')}
            className="flex items-center gap-2.5 text-left cursor-pointer group focus:outline-none"
          >
            <div className="w-7 h-7 rounded-lg overflow-hidden bg-white/5 border border-white/10 flex items-center justify-center">
              <img src="/viberr-icon.svg" alt="Viberr" className="w-full h-full object-cover" />
            </div>
            <span className="font-space text-base font-semibold tracking-tight text-zinc-100">
              Viberr
            </span>
          </button>
          <span className="text-[11px] font-medium text-zinc-500 px-2 py-0.5 rounded-full bg-white/[0.04]">
            Studio
          </span>
        </div>

        {/* Quick Search Trigger */}
        <div className="px-3 pt-4 pb-2">
          <button
            onClick={onOpenSearch}
            className="w-full flex items-center justify-between px-3 py-2 rounded-lg bg-white/[0.04] hover:bg-white/[0.07] border border-white/[0.06] text-xs text-zinc-400 hover:text-zinc-200 transition-colors cursor-pointer"
          >
            <span className="flex items-center gap-2">
              <Search className="w-3.5 h-3.5 text-zinc-500" />
              <span>Search...</span>
            </span>
            <kbd className="text-[10px] font-mono text-zinc-500 bg-black/40 px-1.5 py-0.5 rounded border border-white/[0.06]">
              ⌘K
            </kbd>
          </button>
        </div>

        {/* Primary Navigation */}
        <nav className="px-3 py-2 space-y-0.5" aria-label="Primary Navigation">
          {PRIMARY_NAV.map((item) => {
            const Icon = item.icon;
            const active = location.pathname === item.path;
            return (
              <button
                key={item.id}
                onClick={() => navigate(item.path)}
                className={`w-full flex items-center justify-between px-3 py-2 rounded-lg text-sm font-medium transition-colors cursor-pointer ${
                  active
                    ? 'bg-white/[0.09] text-white'
                    : 'text-zinc-400 hover:text-zinc-100 hover:bg-white/[0.04]'
                }`}
              >
                <span className="flex items-center gap-3">
                  <Icon className={`w-4 h-4 ${active ? 'text-white' : 'text-zinc-500'}`} />
                  <span>{item.label}</span>
                </span>
                {item.id === 'library' && vaultCount > 0 && (
                  <span className="text-[11px] text-zinc-500 tabular-nums">{vaultCount}</span>
                )}
              </button>
            );
          })}
        </nav>

        {/* Scrollable Stations & Crates */}
        <div className="flex-1 overflow-y-auto px-3 py-4 space-y-6 custom-scroll">
          {/* Quick Stations */}
          <div>
            <div className="px-3 mb-2 flex items-center justify-between">
              <span className="text-[11px] font-medium uppercase tracking-wider text-zinc-500">
                Stations For You
              </span>
              <Radio className="w-3 h-3 text-zinc-600" />
            </div>
            <div className="space-y-0.5">
              {quickStations.map((station) => {
                const isActive = currentStation?.id === station.id;
                return (
                  <button
                    key={station.id}
                    onClick={() => handleSelectStation(station)}
                    className={`w-full flex items-center justify-between px-3 py-1.5 rounded-lg text-xs transition-colors cursor-pointer ${
                      isActive
                        ? 'bg-white/[0.07] text-white font-medium'
                        : 'text-zinc-400 hover:text-zinc-200 hover:bg-white/[0.03]'
                    }`}
                  >
                    <span className="truncate pr-2">{station.name}</span>
                    {isActive && (
                      <Volume2
                        className={`w-3.5 h-3.5 flex-shrink-0 ${
                          isPlaying ? 'text-emerald-400 animate-pulse' : 'text-zinc-400'
                        }`}
                      />
                    )}
                  </button>
                );
              })}
            </div>
          </div>

          {/* Your Playlists / Crates */}
          {playlists && playlists.length > 0 && (
            <div>
              <div className="px-3 mb-2 flex items-center justify-between">
                <span className="text-[11px] font-medium uppercase tracking-wider text-zinc-500">
                  Playlists
                </span>
                <ListMusic className="w-3 h-3 text-zinc-600" />
              </div>
              <div className="space-y-0.5">
                {playlists.slice(0, 6).map((pl) => (
                  <button
                    key={pl.id}
                    onClick={() => navigate('/library')}
                    className="w-full flex items-center justify-between px-3 py-1.5 rounded-lg text-xs text-zinc-400 hover:text-zinc-200 hover:bg-white/[0.03] transition-colors cursor-pointer"
                  >
                    <span className="flex items-center gap-2 truncate pr-2">
                      <span
                        className="w-2 h-2 rounded-full flex-shrink-0"
                        style={{ backgroundColor: pl.color || '#a1a1aa' }}
                      />
                      <span className="truncate">{pl.name}</span>
                    </span>
                    <span className="text-[10px] text-zinc-600 tabular-nums">
                      {pl.tracks?.length || 0}
                    </span>
                  </button>
                ))}
              </div>
            </div>
          )}
        </div>
      </aside>

      {/* Mobile Bottom Navigation Bar */}
      <nav
        className="md:hidden fixed bottom-0 left-0 right-0 z-40 bg-[#0b0b0e]/95 backdrop-blur-xl border-t border-white/[0.08] flex items-center justify-around h-14 pb-[env(safe-area-inset-bottom,0px)] px-1 sm:px-2"
        aria-label="Mobile Navigation"
      >
        {PRIMARY_NAV.map((item) => {
          const Icon = item.icon;
          const active = location.pathname === item.path;
          return (
            <button
              key={item.id}
              onClick={() => navigate(item.path)}
              className={`flex flex-col items-center justify-center gap-0.5 px-1.5 sm:px-3 py-1 rounded-lg text-[10px] font-medium transition-colors cursor-pointer ${
                active ? 'text-white' : 'text-zinc-500'
              }`}
            >
              <Icon className="w-4 h-4" />
              <span>{item.label}</span>
            </button>
          );
        })}
      </nav>
    </>
  );
}
