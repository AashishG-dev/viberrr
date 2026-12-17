import React from 'react';
import { Zap, Keyboard, Sparkles } from 'lucide-react';
import { useAudio } from '../context/AudioContext';

export default function AboutPage() {
  const { setIsShortcutsOpen } = useAudio();

  return (
    <div className="w-full max-w-[1100px] mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-36 space-y-8">
      <div>
        <h1 className="font-space text-2xl sm:text-3xl font-semibold tracking-tight text-white">
          About Viberr
        </h1>
        <p className="text-sm text-zinc-400 mt-1.5 max-w-2xl leading-relaxed">
          A minimal, distraction-free music studio and radio player with curated stations,
          personalized recommendations, and real-time audio shaping.
        </p>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
        <div className="p-5 rounded-2xl bg-[#111114] border border-white/[0.06] space-y-2.5">
          <Zap className="w-5 h-5 text-zinc-300" />
          <h3 className="text-sm font-medium text-white">Curated Stations</h3>
          <p className="text-xs text-zinc-400 leading-relaxed">
            2,200+ tracks across 28 handcrafted stations with instant switching and preloading.
          </p>
        </div>

        <div className="p-5 rounded-2xl bg-[#111114] border border-white/[0.06] space-y-2.5">
          <Sparkles className="w-5 h-5 text-zinc-300" />
          <h3 className="text-sm font-medium text-white">Local Personalization</h3>
          <p className="text-xs text-zinc-400 leading-relaxed">
            Recommendations adapt locally to your likes, playlists, time of day, and listening history.
          </p>
        </div>

        <div className="p-5 rounded-2xl bg-[#111114] border border-white/[0.06] space-y-2.5">
          <Keyboard className="w-5 h-5 text-zinc-300" />
          <h3 className="text-sm font-medium text-white">Keyboard Shortcuts</h3>
          <p className="text-xs text-zinc-400 leading-relaxed">
            Use Space to play/pause, N/P for next/prev, ⌘K to search, Q for queue, and M to mute.
          </p>
          <button
            onClick={() => setIsShortcutsOpen(true)}
            className="text-xs text-white underline cursor-pointer pt-1"
          >
            View all shortcuts
          </button>
        </div>
      </div>
    </div>
  );
}
