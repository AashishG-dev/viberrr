import React, { useState } from 'react';
import {
  X,
  Settings,
  Download,
  Trash2,
  RefreshCw,
  Bell,
  BatteryCharging,
  EyeOff
} from 'lucide-react';
import { useAudio } from '../context/AudioContext';
import { nativeBridge } from '../services/native/nativeBridge';

export default function SettingsModal({ isOpen, onClose }) {
  const {
    recommendations,
    resetTasteProfile,
    clearHistory,
    exportFullArchive,
    offlineTracks,
    clearOfflineLibrary,
    vaultCount,
    history,
    showToast
  } = useAudio();

  const [showYtDock, setShowYtDock] = useState(() => {
    try {
      return localStorage.getItem('viberr_show_yt_dock') === 'true';
    } catch {
      return false;
    }
  });

  if (!isOpen) return null;

  const isAndroid = nativeBridge.isAndroidApp();
  const batteryExempt = isAndroid ? nativeBridge.isBatteryOptimizationIgnored() : true;
  const notificationsAllowed = isAndroid ? nativeBridge.hasNotificationPermission() : true;
  const offlineMb = (
    (offlineTracks || []).reduce((acc, t) => acc + (t.sizeBytes || 0), 0) /
    (1024 * 1024)
  ).toFixed(1);

  const toggleYtDock = () => {
    const next = !showYtDock;
    setShowYtDock(next);
    try {
      localStorage.setItem('viberr_show_yt_dock', String(next));
      const host = document.getElementById('viberr-yt-host');
      if (host) {
        if (next) {
          host.style.cssText =
            'position:fixed;bottom:18px;right:16px;width:120px;height:72px;z-index:45;border-radius:12px;overflow:hidden;border:1px solid rgba(255,255,255,0.1);background:#0d0e11;opacity:1;pointer-events:auto;display:block';
        } else {
          host.style.cssText =
            'position:fixed;bottom:0;left:0;width:2px;height:2px;z-index:-1;opacity:0.001;pointer-events:none;overflow:hidden;display:block';
        }
      }
    } catch {}
    showToast?.(next ? 'YouTube mini frame shown' : 'YouTube frame hidden');
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-4 bg-black/75 backdrop-blur-md"
      onClick={onClose}
      role="dialog"
      aria-modal="true"
      aria-label="Settings"
    >
      <div
        className="w-full max-w-lg max-h-[88dvh] rounded-2xl bg-[#111114] border border-white/[0.1] shadow-2xl p-5 sm:p-6 overflow-hidden flex flex-col"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        <div className="flex items-center justify-between pb-4 border-b border-white/[0.06]">
          <div className="flex items-center gap-2.5">
            <Settings className="w-4 h-4 text-zinc-300" />
            <h2 className="font-space text-base font-semibold text-white">Settings</h2>
          </div>
          <button
            onClick={onClose}
            className="p-2 rounded-lg bg-white/[0.04] hover:bg-white/[0.08] text-zinc-400 hover:text-white cursor-pointer"
            aria-label="Close Settings"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Content */}
        <div className="flex-1 overflow-y-auto py-4 space-y-5 custom-scroll">
          {/* Playback & UI */}
          <section className="space-y-2.5">
            <h3 className="text-xs font-medium uppercase tracking-wider text-zinc-500">
              Playback & Interface
            </h3>
            <div className="p-3.5 rounded-xl bg-[#09090b] border border-white/[0.06] flex items-center justify-between gap-3">
              <div className="flex items-center gap-3 min-w-0">
                <EyeOff className="w-4 h-4 text-zinc-400 flex-shrink-0" />
                <div className="min-w-0">
                  <div className="text-sm font-medium text-zinc-100">Show YouTube mini frame</div>
                  <div className="text-xs text-zinc-500">
                    Hidden by default so it never covers buttons
                  </div>
                </div>
              </div>
              <button
                onClick={toggleYtDock}
                className={`px-3 py-1 rounded-full text-xs font-medium transition-colors cursor-pointer ${
                  showYtDock
                    ? 'bg-white text-black'
                    : 'bg-white/[0.06] text-zinc-400 hover:text-white'
                }`}
              >
                {showYtDock ? 'Shown' : 'Hidden'}
              </button>
            </div>
          </section>

          {/* Android App Essentials */}
          {isAndroid && (
            <section className="space-y-2.5">
              <h3 className="text-xs font-medium uppercase tracking-wider text-zinc-500">
                Android Background & Notifications
              </h3>
              <div className="space-y-2">
                <div className="p-3.5 rounded-xl bg-[#09090b] border border-white/[0.06] flex items-center justify-between gap-3">
                  <div className="flex items-center gap-3 min-w-0">
                    <Bell className="w-4 h-4 text-zinc-400 flex-shrink-0" />
                    <div className="min-w-0">
                      <div className="text-sm font-medium text-zinc-100">
                        Media & Event Notifications
                      </div>
                      <div className="text-xs text-zinc-500">
                        Lockscreen playback controls & download alerts
                      </div>
                    </div>
                  </div>
                  <button
                    onClick={() => nativeBridge.requestNotificationPermission()}
                    className={`px-3 py-1 rounded-full text-xs font-medium cursor-pointer ${
                      notificationsAllowed
                        ? 'bg-emerald-500/15 text-emerald-300'
                        : 'bg-white text-black'
                    }`}
                  >
                    {notificationsAllowed ? 'Allowed' : 'Allow'}
                  </button>
                </div>

                <div className="p-3.5 rounded-xl bg-[#09090b] border border-white/[0.06] flex items-center justify-between gap-3">
                  <div className="flex items-center gap-3 min-w-0">
                    <BatteryCharging className="w-4 h-4 text-zinc-400 flex-shrink-0" />
                    <div className="min-w-0">
                      <div className="text-sm font-medium text-zinc-100">
                        Unrestricted Background Playback
                      </div>
                      <div className="text-xs text-zinc-500">
                        Prevents OS battery saver from stopping music
                      </div>
                    </div>
                  </div>
                  <button
                    onClick={() => nativeBridge.requestIgnoreBatteryOptimization()}
                    className={`px-3 py-1 rounded-full text-xs font-medium cursor-pointer ${
                      batteryExempt ? 'bg-emerald-500/15 text-emerald-300' : 'bg-white text-black'
                    }`}
                  >
                    {batteryExempt ? 'Unrestricted' : 'Enable'}
                  </button>
                </div>
              </div>
            </section>
          )}

          {/* Personalization & Data */}
          <section className="space-y-2.5">
            <h3 className="text-xs font-medium uppercase tracking-wider text-zinc-500">
              Your Data & Storage
            </h3>
            <div className="p-3.5 rounded-xl bg-[#09090b] border border-white/[0.06] grid grid-cols-3 gap-2 text-center">
              <div>
                <div className="text-base font-semibold text-white tabular-nums">{vaultCount}</div>
                <div className="text-[11px] text-zinc-500">Liked</div>
              </div>
              <div>
                <div className="text-base font-semibold text-white tabular-nums">
                  {recommendations?.topArtists?.length || 0}
                </div>
                <div className="text-[11px] text-zinc-500">Top Artists</div>
              </div>
              <div>
                <div className="text-base font-semibold text-white tabular-nums">
                  {offlineTracks?.length || 0} ({offlineMb} MB)
                </div>
                <div className="text-[11px] text-zinc-500">Offline</div>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
              <button
                onClick={() => {
                  exportFullArchive();
                  showToast?.('Library backup exported');
                }}
                className="flex items-center justify-center gap-2 px-3.5 py-2.5 rounded-xl bg-[#09090b] hover:bg-white/[0.05] border border-white/[0.07] text-xs font-medium text-zinc-200 cursor-pointer"
              >
                <Download className="w-3.5 h-3.5" />
                <span>Export Backup</span>
              </button>

              <button
                onClick={resetTasteProfile}
                className="flex items-center justify-center gap-2 px-3.5 py-2.5 rounded-xl bg-[#09090b] hover:bg-white/[0.05] border border-white/[0.07] text-xs font-medium text-zinc-200 cursor-pointer"
              >
                <RefreshCw className="w-3.5 h-3.5" />
                <span>Reset Taste Profile</span>
              </button>

              {history.length > 0 && (
                <button
                  onClick={() => {
                    clearHistory();
                    showToast?.('Listening history cleared');
                  }}
                  className="flex items-center justify-center gap-2 px-3.5 py-2.5 rounded-xl bg-[#09090b] hover:bg-rose-500/10 border border-white/[0.07] text-xs font-medium text-zinc-300 hover:text-rose-400 cursor-pointer"
                >
                  <Trash2 className="w-3.5 h-3.5" />
                  <span>Clear History</span>
                </button>
              )}

              {offlineTracks?.length > 0 && (
                <button
                  onClick={clearOfflineLibrary}
                  className="flex items-center justify-center gap-2 px-3.5 py-2.5 rounded-xl bg-[#09090b] hover:bg-rose-500/10 border border-white/[0.07] text-xs font-medium text-zinc-300 hover:text-rose-400 cursor-pointer"
                >
                  <Trash2 className="w-3.5 h-3.5" />
                  <span>Clear Offline Files</span>
                </button>
              )}
            </div>
          </section>
        </div>
      </div>
    </div>
  );
}
