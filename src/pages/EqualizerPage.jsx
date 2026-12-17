import React, { useMemo } from 'react';
import { RotateCcw, Power, Sliders } from 'lucide-react';
import { useAudio } from '../context/AudioContext';
import { EQ_FREQUENCIES, EQ_PRESETS } from '../hooks/useStudioEqualizer';

export default function EqualizerPage() {
  const {
    eqPreset,
    eqBandGains,
    eqPreampGain,
    isEqEnabled,
    dspActive,
    handleSelectEqPreset,
    handleSetBandGain,
    handleSetPreampGain,
    handleToggleEq,
    handleResetEq,
    currentStation,
    showToast
  } = useAudio();

  const getFreqLabel = (freq) => (freq >= 1000 ? `${freq / 1000}k` : `${freq}`);

  const onReset = () => {
    handleResetEq();
    showToast?.('Equalizer reset to Flat (0 dB)');
  };

  // Build smooth SVG path for the 10-band EQ curve
  const curvePath = useMemo(() => {
    const width = 600;
    const height = 120;
    const midY = height / 2;
    const points = EQ_FREQUENCIES.map((_, idx) => {
      const x = (idx / (EQ_FREQUENCIES.length - 1)) * width;
      const gain = isEqEnabled ? (eqBandGains[idx] || 0) : 0;
      const y = midY - (gain / 12) * (midY - 12);
      return { x, y };
    });

    if (points.length === 0) return '';
    let d = `M ${points[0].x} ${points[0].y}`;
    for (let i = 0; i < points.length - 1; i++) {
      const xc = (points[i].x + points[i + 1].x) / 2;
      const yc = (points[i].y + points[i + 1].y) / 2;
      d += ` Q ${points[i].x} ${points[i].y}, ${xc} ${yc}`;
    }
    const last = points[points.length - 1];
    d += ` L ${last.x} ${last.y}`;
    return d;
  }, [eqBandGains, isEqEnabled]);

  return (
    <div className="w-full max-w-[1200px] mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-36 space-y-8">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 className="font-space text-2xl sm:text-3xl font-semibold tracking-tight text-white">
            Equalizer
          </h1>
          <p className="text-sm text-zinc-400 mt-1">
            10-band parametric tone shaping{currentStation?.name ? ` · ${currentStation.name}` : ''}.
          </p>
        </div>

        <div className="flex items-center gap-2.5">
          <button
            onClick={handleToggleEq}
            className={`flex items-center gap-2 px-3.5 py-2 rounded-lg text-xs font-medium border transition-colors cursor-pointer ${
              isEqEnabled
                ? 'bg-white text-black border-white'
                : 'bg-[#111114] text-zinc-400 border-white/[0.08] hover:text-white'
            }`}
          >
            <Power className="w-3.5 h-3.5" />
            <span>{isEqEnabled ? 'EQ Active' : 'Bypassed'}</span>
          </button>

          <button
            onClick={onReset}
            className="flex items-center gap-2 px-3.5 py-2 rounded-lg bg-[#111114] hover:bg-[#18181d] text-zinc-300 hover:text-white border border-white/[0.08] text-xs font-medium transition-colors cursor-pointer"
          >
            <RotateCcw className="w-3.5 h-3.5" />
            <span>Reset Flat</span>
          </button>
        </div>
      </div>

      {/* Presets */}
      <section className="p-5 rounded-2xl bg-[#111114] border border-white/[0.06] space-y-3">
        <div className="flex items-center justify-between">
          <span className="text-xs font-medium text-zinc-300">Presets</span>
          <span className="text-[11px] text-zinc-500">
            {dspActive ? 'Live Web Audio DSP' : 'Saved Profile (auto-applies on CORS streams)'}
          </span>
        </div>

        <div className="grid grid-cols-2 sm:grid-cols-4 gap-2">
          {Object.entries(EQ_PRESETS).map(([key, preset]) => {
            const active = eqPreset === key;
            return (
              <button
                key={key}
                onClick={() => {
                  handleSelectEqPreset(key);
                  showToast?.(`Preset: ${preset.name}`);
                }}
                className={`px-3 py-2.5 rounded-xl border text-left transition-colors cursor-pointer ${
                  active
                    ? 'bg-white text-black border-white'
                    : 'bg-[#09090b] hover:bg-white/[0.04] text-zinc-300 border-white/[0.06]'
                }`}
              >
                <div className="text-xs font-medium truncate">{preset.name}</div>
                <div
                  className={`text-[11px] truncate mt-0.5 ${
                    active ? 'text-zinc-600' : 'text-zinc-500'
                  }`}
                >
                  {preset.desc}
                </div>
              </button>
            );
          })}
        </div>
      </section>

      {/* Curve + 10-Band Faders */}
      <section className="p-5 sm:p-7 rounded-2xl bg-[#111114] border border-white/[0.06] space-y-6">
        {/* Live Frequency Response Curve */}
        <div className="w-full h-28 rounded-xl bg-[#09090b] border border-white/[0.05] p-3 relative overflow-hidden">
          <svg viewBox="0 0 600 120" className="w-full h-full overflow-visible" preserveAspectRatio="none">
            <line x1="0" y1="60" x2="600" y2="60" stroke="rgba(255,255,255,0.08)" strokeDasharray="4 4" />
            <path
              d={curvePath}
              fill="none"
              stroke={isEqEnabled ? '#ffffff' : '#52525b'}
              strokeWidth="2.5"
              strokeLinecap="round"
            />
          </svg>
        </div>

        {/* Preamp Control */}
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 pb-5 border-b border-white/[0.06]">
          <div className="flex items-center gap-2 text-xs text-zinc-300">
            <Sliders className="w-3.5 h-3.5 text-zinc-400" />
            <span>Preamp Gain</span>
          </div>
          <div className="flex items-center gap-3 flex-1 max-w-xs">
            <input
              type="range"
              min="-6"
              max="6"
              step="0.5"
              value={eqPreampGain}
              onChange={(e) => handleSetPreampGain(parseFloat(e.target.value))}
              className="flex-1 h-1.5 bg-zinc-800 rounded-lg appearance-none cursor-pointer accent-white"
              aria-label="Preamp Gain"
            />
            <span className="text-xs font-mono text-zinc-300 w-14 text-right tabular-nums">
              {eqPreampGain > 0 ? `+${eqPreampGain}` : eqPreampGain} dB
            </span>
          </div>
        </div>

        {/* 10-Band Vertical Sliders */}
        <div className="grid grid-cols-5 sm:grid-cols-10 gap-x-1.5 gap-y-6 min-[360px]:gap-x-3 sm:gap-5 items-end justify-items-center sm:h-64">
          {EQ_FREQUENCIES.map((freq, idx) => {
            const gain = eqBandGains[idx] || 0;
            return (
              <div key={freq} className="flex flex-col items-center gap-2 sm:gap-3 h-44 sm:h-full justify-between w-full">
                <span
                  className={`text-[11px] font-mono tabular-nums ${
                    !isEqEnabled
                      ? 'text-zinc-600'
                      : gain > 0
                      ? 'text-white font-medium'
                      : gain < 0
                      ? 'text-zinc-400'
                      : 'text-zinc-500'
                  }`}
                >
                  {gain > 0 ? `+${gain}` : gain}dB
                </span>

                <div className="relative flex items-center justify-center flex-1 w-8">
                  <input
                    type="range"
                    min="-12"
                    max="12"
                    step="1"
                    disabled={!isEqEnabled}
                    value={gain}
                    onChange={(e) => handleSetBandGain(idx, parseFloat(e.target.value))}
                    className="w-24 sm:w-40 h-1.5 bg-zinc-800 rounded-lg appearance-none cursor-pointer -rotate-90 origin-center accent-white disabled:opacity-40"
                    aria-label={`${freq} Hz gain`}
                  />
                </div>

                <div className="text-center">
                  <span className="text-xs font-mono text-zinc-200">{getFreqLabel(freq)}</span>
                  <span className="block text-[10px] text-zinc-500">Hz</span>
                </div>
              </div>
            );
          })}
        </div>
      </section>
    </div>
  );
}
