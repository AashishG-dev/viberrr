import React, { useState } from 'react';
import { 
  X, Zap, Radio, Globe, Sparkles, Check, Link as LinkIcon, Disc3, 
  Terminal, Waves, Compass, Flame, Shield, Search
} from 'lucide-react';
import { sanitizeAudioUrl, sanitizeInputText } from '../utils/formatters';

export const AUDIO_SOURCES = [
  {
    id: 'viberr-cdn',
    name: 'Viberr Curated Library',
    desc: '2,200+ curated tracks across 28 stations',
    category: 'curated',
    type: 'curated',
    icon: Zap,
    badge: 'CURATED',
    color: '#34d399',
    cors: false,
    desktopBgs: [
      "/backgrounds/retro_bollywood_lounge.jpg",
      "/backgrounds/midnight_lofi_bedroom.jpg",
      "/backgrounds/cyberpunk_drift_phonk.jpg"
    ],
    mobileBg: "/backgrounds/retro_bollywood_lounge.jpg"
  },
  {
    id: 'lofi-zen-radio',
    name: 'Lofi Beats 24/7',
    desc: 'Chillhop, study beats & rainy night lo-fi',
    category: 'chill',
    type: 'live-stream',
    url: 'https://stream.zeno.fm/0r0xa792kwzuv',
    icon: Disc3,
    badge: 'LO-FI',
    color: '#a855f7',
    cors: false
  },
  {
    id: 'nightride-chillsynth',
    name: 'ChillSynth FM',
    desc: 'Mellow retrowave, lo-fi synth & late-night ambient',
    category: 'chill',
    type: 'live-stream',
    url: 'https://stream.nightride.fm/chillsynth.mp3',
    icon: Waves,
    badge: 'CHILLSYNTH',
    color: '#38bdf8',
    cors: true
  },
  {
    id: 'nightwave-plaza',
    name: 'Nightwave Plaza',
    desc: '24/7 vaporwave, future funk & retro aesthetics',
    category: 'chill',
    type: 'live-stream',
    url: 'https://radio.plaza.one/mp3',
    icon: Sparkles,
    badge: 'VAPORWAVE',
    color: '#f43f5e',
    cors: false
  },
  {
    id: 'nightride-synthwave',
    name: 'Nightride FM',
    desc: 'Outrun, synthwave & cybernetic night drives',
    category: 'synth',
    type: 'live-stream',
    url: 'https://stream.nightride.fm/nightride.mp3',
    icon: Radio,
    badge: 'SYNTHWAVE',
    color: '#ec4899',
    cors: true
  },
  {
    id: 'nightride-darksynth',
    name: 'DarkSynth FM',
    desc: 'Heavy darksynth, industrial & drift phonk energy',
    category: 'synth',
    type: 'live-stream',
    url: 'https://stream.nightride.fm/darksynth.mp3',
    icon: Flame,
    badge: 'DARKSYNTH',
    color: '#f97316',
    cors: true
  },
  {
    id: 'nightride-ebsm',
    name: 'EBSM Radio',
    desc: 'Electronic body synth & club-driven basslines',
    category: 'synth',
    type: 'live-stream',
    url: 'https://stream.nightride.fm/ebsm.mp3',
    icon: Terminal,
    badge: 'ELECTRO',
    color: '#10b981',
    cors: true
  },
  {
    id: 'fip-radio',
    name: 'FIP Eclectic (Radio France)',
    desc: 'Curated global mix of jazz, soul, indie & world',
    category: 'groove',
    type: 'live-stream',
    url: 'https://icecast.radiofrance.fr/fip-midfi.mp3',
    icon: Globe,
    badge: 'ECLECTIC',
    color: '#eab308',
    cors: true
  },
  {
    id: 'fip-groove',
    name: 'FIP Groove',
    desc: 'Funk, neo-soul, R&B & disco classics',
    category: 'groove',
    type: 'live-stream',
    url: 'https://icecast.radiofrance.fr/fipgroove-midfi.mp3',
    icon: Compass,
    badge: 'GROOVE',
    color: '#f59e0b',
    cors: true
  },
  {
    id: 'fip-jazz',
    name: 'FIP Jazz',
    desc: 'Modern jazz, modal & smoky late-night standards',
    category: 'groove',
    type: 'live-stream',
    url: 'https://icecast.radiofrance.fr/fipjazz-midfi.mp3',
    icon: Shield,
    badge: 'JAZZ',
    color: '#06b6d4',
    cors: true
  },
  {
    id: 'fip-electro',
    name: 'FIP Electro',
    desc: 'Deep house, minimal techno & French touch',
    category: 'groove',
    type: 'live-stream',
    url: 'https://icecast.radiofrance.fr/fipelectro-midfi.mp3',
    icon: Waves,
    badge: 'HOUSE',
    color: '#8b5cf6',
    cors: true
  },
  {
    id: 'kexp-seattle',
    name: 'KEXP 90.3 FM Seattle',
    desc: 'Independent music, alternative & live sessions',
    category: 'indie',
    type: 'live-stream',
    url: 'https://kexp-mp3-128.streamguys1.com/kexp128.mp3',
    icon: Radio,
    badge: 'INDIE',
    color: '#fb7185',
    cors: true
  },
  {
    id: 'radioparadise-rock',
    name: 'Radio Paradise — Rock Mix',
    desc: 'Listener-supported eclectic rock & classic cuts',
    category: 'indie',
    type: 'live-stream',
    url: 'https://stream.radioparadise.com/rock-128',
    icon: Flame,
    badge: 'ROCK',
    color: '#ef4444',
    cors: false
  },
  {
    id: 'listen-moe',
    name: 'LISTEN.moe',
    desc: '24/7 J-Pop, city pop & anime soundtracks',
    category: 'indie',
    type: 'live-stream',
    url: 'https://listen.moe/stream',
    icon: Sparkles,
    badge: 'J-POP',
    color: '#c084fc',
    cors: false
  }
];

export default function AudioSourceModal({
  isOpen,
  onClose,
  currentSourceId,
  onSelectSource,
  currentQuality = '320k',
  onChangeQuality
}) {
  const [activeCategory, setActiveCategory] = useState('all');
  const [searchQuery, setSearchQuery] = useState('');
  const [customUrl, setCustomUrl] = useState('');
  const [customTitle, setCustomTitle] = useState('');
  const [showCustomInput, setShowCustomInput] = useState(false);
  const [inputError, setInputError] = useState('');

  if (!isOpen) return null;

  const categories = [
    { id: 'all', label: 'All' },
    { id: 'curated', label: 'Curated' },
    { id: 'chill', label: 'Lo-Fi & Chill' },
    { id: 'synth', label: 'Synth & Electro' },
    { id: 'groove', label: 'Jazz & Groove' },
    { id: 'indie', label: 'Indie & Rock' }
  ];

  const filteredSources = AUDIO_SOURCES.filter((source) => {
    const matchesCategory = activeCategory === 'all' || source.category === activeCategory;
    const matchesSearch = 
      source.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
      source.desc.toLowerCase().includes(searchQuery.toLowerCase()) ||
      source.badge?.toLowerCase().includes(searchQuery.toLowerCase());
    return matchesCategory && matchesSearch;
  });

  const handleCustomSubmit = (e) => {
    e.preventDefault();
    const safeUrl = sanitizeAudioUrl(customUrl);
    if (!safeUrl) {
      setInputError('Please enter a valid https:// or http:// audio stream URL');
      return;
    }
    setInputError('');
    const safeTitle = sanitizeInputText(customTitle) || 'Custom Live Stream';
    onSelectSource({
      id: 'custom-stream',
      name: safeTitle,
      desc: safeUrl,
      type: 'custom',
      url: safeUrl,
      icon: LinkIcon,
      badge: 'CUSTOM',
      color: '#f59e0b'
    });
    onClose();
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-4 bg-black/75 backdrop-blur-md pointer-events-auto"
      onClick={onClose}
      role="dialog"
      aria-modal="true"
    >
      <div
        className="w-full max-w-xl max-h-[88vh] rounded-2xl bg-[#111114] border border-white/[0.1] shadow-2xl p-5 sm:p-6 overflow-hidden flex flex-col relative"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        <div className="flex items-center justify-between pb-4 border-b border-white/[0.06] flex-shrink-0">
          <div className="flex items-center gap-3">
            <div className="w-9 h-9 rounded-xl bg-white/[0.05] border border-white/[0.08] flex items-center justify-center text-zinc-200 flex-shrink-0">
              <Radio className="w-4 h-4" />
            </div>
            <div>
              <h3 className="text-sm sm:text-base font-semibold text-white font-space">
                Audio Sources
              </h3>
              <p className="text-xs text-zinc-400">
                Switch between curated stations, 24/7 radio streams, or a custom URL
              </p>
            </div>
          </div>

          <button
            onClick={onClose}
            className="p-2 rounded-lg bg-white/[0.04] hover:bg-white/[0.08] text-zinc-400 hover:text-white transition-colors cursor-pointer"
            aria-label="Close"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Category Pills */}
        <div className="mt-3 flex items-center gap-1.5 flex-wrap flex-shrink-0">
          {categories.map((cat) => (
            <button
              key={cat.id}
              onClick={() => setActiveCategory(cat.id)}
              className={`px-3 py-1 rounded-full text-xs font-medium whitespace-nowrap transition-colors cursor-pointer ${
                activeCategory === cat.id
                  ? 'bg-white text-black'
                  : 'bg-white/[0.04] hover:bg-white/[0.08] text-zinc-400 hover:text-white border border-white/[0.06]'
              }`}
            >
              {cat.label}
            </button>
          ))}
        </div>

        {/* Search Bar */}
        <div className="mt-3 relative flex items-center flex-shrink-0">
          <Search className="w-4 h-4 absolute left-3 text-zinc-500 pointer-events-none" />
          <input
            type="text"
            placeholder="Filter audio sources..."
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            className="w-full bg-[#09090b] text-zinc-100 placeholder-zinc-500 text-xs rounded-xl pl-9 pr-3 py-2 outline-none border border-white/[0.08] focus:border-white/25"
          />
        </div>

        {/* Source List */}
        <div className="mt-3 space-y-2 flex-1 overflow-y-auto pr-1 custom-scroll min-h-[220px]">
          {filteredSources.length === 0 ? (
            <div className="text-center py-10 text-xs font-mono text-[#8f918c]">
              [ NO CARRIER RELAYS MATCHING "{searchQuery}" ]
            </div>
          ) : (
            filteredSources.map((source) => {
              const isSelected = currentSourceId === source.id;
              const IconComponent = source.icon;

              return (
                <button
                  key={source.id}
                  onClick={() => {
                    onSelectSource(source);
                    onClose();
                  }}
                  className={`w-full flex items-center justify-between p-3 rounded-xl border text-left transition-colors group cursor-pointer ${
                    isSelected
                      ? 'bg-white/[0.1] border-white/25 text-white'
                      : 'bg-[#09090b] border-white/[0.06] hover:bg-white/[0.04] text-zinc-300'
                  }`}
                >
                  <div className="flex items-center gap-3 min-w-0 flex-1">
                    <div
                      className="w-9 h-9 rounded-lg flex items-center justify-center flex-shrink-0 border"
                      style={{
                        backgroundColor: `${source.color}18`,
                        borderColor: `${source.color}35`,
                        color: source.color
                      }}
                    >
                      <IconComponent className="w-4 h-4" />
                    </div>
                    <div className="truncate flex-1 min-w-0 pr-2">
                      <div className="flex items-center gap-2">
                        <span className="text-sm font-medium text-white truncate">
                          {source.name}
                        </span>
                        {source.badge && (
                          <span
                            className="px-1.5 py-0.5 text-[10px] font-medium uppercase rounded-md tracking-wide flex-shrink-0"
                            style={{
                              backgroundColor: `${source.color}22`,
                              color: source.color
                            }}
                          >
                            {source.badge}
                          </span>
                        )}
                      </div>
                      <p className="text-xs text-zinc-400 truncate mt-0.5">
                        {source.desc}
                      </p>
                    </div>
                  </div>

                  <div className="flex-shrink-0 ml-2">
                    {isSelected ? (
                      <div className="w-5 h-5 rounded-full bg-emerald-500/20 border border-emerald-500/40 flex items-center justify-center text-emerald-400">
                        <Check className="w-3 h-3 stroke-[3]" />
                      </div>
                    ) : (
                      <div className="w-5 h-5 rounded-full border border-white/15 group-hover:border-white/35" />
                    )}
                  </div>
                </button>
              );
            })
          )}
        </div>

        {/* Custom Stream Accordion Toggle */}
        <div className="mt-3 pt-3 border-t border-white/[0.06] flex-shrink-0">
          {!showCustomInput ? (
            <button
              onClick={() => setShowCustomInput(true)}
              className="w-full py-2 px-3 rounded-xl bg-white/[0.04] hover:bg-white/[0.08] border border-white/[0.08] text-xs font-medium text-zinc-200 flex items-center justify-center gap-2 transition-colors cursor-pointer"
            >
              <LinkIcon className="w-3.5 h-3.5 text-zinc-400" />
              <span>Add Custom Stream URL</span>
            </button>
          ) : (
            <form onSubmit={handleCustomSubmit} className="space-y-2">
              <div className="flex items-center justify-between text-xs text-zinc-300">
                <span>Custom Stream URL</span>
                <button
                  type="button"
                  onClick={() => setShowCustomInput(false)}
                  className="text-zinc-500 hover:text-white text-xs cursor-pointer"
                >
                  Cancel
                </button>
              </div>
              <input
                type="text"
                placeholder="Stream name (e.g. My Radio)"
                value={customTitle}
                onChange={(e) => setCustomTitle(e.target.value)}
                className="w-full bg-[#09090b] text-white placeholder-zinc-500 text-xs px-3 py-2 rounded-lg outline-none border border-white/[0.08] focus:border-white/25"
              />
              <div className="flex gap-2">
                <input
                  type="url"
                  placeholder="https://stream.example.com/radio.mp3"
                  value={customUrl}
                  onChange={(e) => setCustomUrl(e.target.value)}
                  className="flex-1 bg-[#09090b] text-white placeholder-zinc-500 text-xs px-3 py-2 rounded-lg outline-none border border-white/[0.08] focus:border-white/25"
                  required
                />
                <button
                  type="submit"
                  className="px-4 py-2 rounded-lg bg-white text-black text-xs font-medium cursor-pointer"
                >
                  Connect
                </button>
              </div>
              {inputError && (
                <p className="text-xs text-rose-400 px-1">
                  {inputError}
                </p>
              )}
            </form>
          )}
        </div>
      </div>
    </div>
  );
}
