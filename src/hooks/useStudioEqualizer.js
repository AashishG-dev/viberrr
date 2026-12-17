import { useState, useEffect, useRef, useCallback } from 'react';

export const EQ_FREQUENCIES = [32, 64, 125, 250, 500, 1000, 2000, 4000, 8000, 16000];
const EQ_STORAGE_KEY = 'viberr_eq_settings';

export const EQ_PRESETS = {
  auto: {
    name: 'Auto Genre Sync',
    desc: 'Automatically tunes EQ curves to match the current station & mood',
    gains: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  },
  flat: {
    name: 'Flat Reference',
    desc: 'Zero coloration, pure original master sound',
    gains: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  },
  bassBoost: {
    name: '808 Bass Boost',
    desc: 'Heavy sub-bass boost for Phonk, Trap & Desi Hip-Hop',
    gains: [8, 7, 5, 2, 0, 0, 1, 2, 3, 2]
  },
  lofiWarmth: {
    name: 'Lo-Fi Warmth',
    desc: 'Rolled-off ultra-highs with boosted warm low-mids',
    gains: [4, 5, 6, 3, 1, -1, -2, -4, -6, -8]
  },
  vocalCrisp: {
    name: 'Vocal Presence',
    desc: 'Enhanced mid-range vocals for Bollywood, Indie & Pop',
    gains: [-2, -1, 0, 1, 3, 5, 5, 4, 2, 1]
  },
  synthwave: {
    name: 'Synthwave',
    desc: 'Punchy kick drum and sparkling highs',
    gains: [6, 5, 2, -1, 0, 2, 3, 5, 6, 5]
  },
  clubEdm: {
    name: 'Club & Dance',
    desc: 'Smiley curve with explosive bass and crisp top end',
    gains: [7, 6, 3, 0, -2, 1, 3, 5, 7, 6]
  },
  deepFocus: {
    name: 'Deep Focus',
    desc: 'Fatigue-free listening with smooth mellow frequencies',
    gains: [2, 3, 3, 1, 0, -1, -2, -2, -3, -4]
  }
};

// Track Web Audio pipelines per HTMLAudioElement to avoid InvalidStateError on re-mount
const audioPipelineMap = new WeakMap();

export function getAutoEqForStation(stationId = '') {
  const id = (stationId || '').toLowerCase();
  if (id.includes('phonk') || id.includes('trap') || id.includes('dhh') || id.includes('hip-hop') || id.includes('drill') || id.includes('gym')) {
    return [...EQ_PRESETS.bassBoost.gains];
  }
  if (id.includes('lofi') || id.includes('lo-fi') || id.includes('sleep') || id.includes('ambient') || id.includes('slowed')) {
    return [...EQ_PRESETS.lofiWarmth.gains];
  }
  if (id.includes('bollywood') || id.includes('indie') || id.includes('pop') || id.includes('romantic') || id.includes('acoustic') || id.includes('dil') || id.includes('kk')) {
    return [...EQ_PRESETS.vocalCrisp.gains];
  }
  if (id.includes('synth') || id.includes('cyber') || id.includes('vapor') || id.includes('nightride')) {
    return [...EQ_PRESETS.synthwave.gains];
  }
  return [...EQ_PRESETS.flat.gains];
}

function loadSavedEq() {
  try {
    if (typeof localStorage === 'undefined') return null;
    const raw = localStorage.getItem(EQ_STORAGE_KEY);
    return raw ? JSON.parse(raw) : null;
  } catch {
    return null;
  }
}

export function useStudioEqualizer(audioElement, currentStation) {
  const saved = useRef(loadSavedEq()).current;

  const [selectedPreset, setSelectedPreset] = useState(() => saved?.selectedPreset || 'auto');
  const [bandGains, setBandGains] = useState(() => {
    if (saved?.bandGains && Array.isArray(saved.bandGains) && saved.bandGains.length === 10) {
      return saved.bandGains;
    }
    return getAutoEqForStation(currentStation?.id);
  });
  const [preampGain, setPreampGain] = useState(() =>
    typeof saved?.preampGain === 'number' ? saved.preampGain : 0
  );
  const [isEqEnabled, setIsEqEnabled] = useState(() =>
    typeof saved?.isEqEnabled === 'boolean' ? saved.isEqEnabled : true
  );
  const [dspActive, setDspActive] = useState(false);

  // Persist EQ settings
  useEffect(() => {
    try {
      if (typeof localStorage !== 'undefined') {
        localStorage.setItem(
          EQ_STORAGE_KEY,
          JSON.stringify({ selectedPreset, bandGains, preampGain, isEqEnabled })
        );
      }
    } catch {
      // Ignore storage errors
    }
  }, [selectedPreset, bandGains, preampGain, isEqEnabled]);

  // Auto-tune preset whenever current station changes if in 'auto' mode
  useEffect(() => {
    if (selectedPreset === 'auto') {
      setBandGains(getAutoEqForStation(currentStation?.id));
    }
  }, [currentStation?.id, selectedPreset]);

  // Attach real Web Audio API 10-band BiquadFilter pipeline when CORS-safe
  useEffect(() => {
    if (!audioElement || typeof window === 'undefined') return;
    // Only attach MediaElementAudioSourceNode when crossOrigin='anonymous' is set
    // so non-CORS external MP3s (e.g. R2) are never muted by browser security policy.
    if (audioElement.crossOrigin !== 'anonymous') {
      setDspActive(false);
      return;
    }

    let pipeline = audioPipelineMap.get(audioElement);
    if (!pipeline) {
      try {
        const AudioCtx = window.AudioContext || window.webkitAudioContext;
        if (!AudioCtx) return;
        const ctx = new AudioCtx();
        const source = ctx.createMediaElementSource(audioElement);
        const preamp = ctx.createGain();

        const filters = EQ_FREQUENCIES.map((freq, idx) => {
          const filter = ctx.createBiquadFilter();
          if (idx === 0) filter.type = 'lowshelf';
          else if (idx === EQ_FREQUENCIES.length - 1) filter.type = 'highshelf';
          else {
            filter.type = 'peaking';
            filter.Q.value = 1.4;
          }
          filter.frequency.value = freq;
          filter.gain.value = 0;
          return filter;
        });

        source.connect(preamp);
        let prevNode = preamp;
        for (const f of filters) {
          prevNode.connect(f);
          prevNode = f;
        }
        prevNode.connect(ctx.destination);

        pipeline = { ctx, source, preamp, filters };
        audioPipelineMap.set(audioElement, pipeline);
      } catch {
        setDspActive(false);
        return;
      }
    }

    if (pipeline.ctx.state === 'suspended') {
      pipeline.ctx.resume().catch(() => {});
    }

    const dbToLinear = (db) => Math.pow(10, db / 20);
    pipeline.preamp.gain.setTargetAtTime(
      isEqEnabled ? dbToLinear(preampGain) : 1,
      pipeline.ctx.currentTime,
      0.02
    );

    pipeline.filters.forEach((filter, idx) => {
      const targetGain = isEqEnabled ? (bandGains[idx] || 0) : 0;
      filter.gain.setTargetAtTime(targetGain, pipeline.ctx.currentTime, 0.02);
    });

    setDspActive(isEqEnabled);
  }, [audioElement, bandGains, preampGain, isEqEnabled]);

  const selectPreset = useCallback((presetKey) => {
    setSelectedPreset(presetKey);
    if (presetKey === 'auto') {
      setBandGains(getAutoEqForStation(currentStation?.id));
    } else if (EQ_PRESETS[presetKey]) {
      setBandGains([...EQ_PRESETS[presetKey].gains]);
    }
  }, [currentStation?.id]);

  const setBandGain = useCallback((bandIndex, value) => {
    setSelectedPreset('manual');
    setBandGains((prev) => {
      const updated = [...prev];
      updated[bandIndex] = value;
      return updated;
    });
  }, []);

  const handleSetPreamp = useCallback((db) => {
    setPreampGain(Math.max(-6, Math.min(6, db)));
  }, []);

  const toggleEq = useCallback(() => {
    setIsEqEnabled((prev) => !prev);
  }, []);

  const resetEq = useCallback(() => {
    setSelectedPreset('flat');
    setBandGains([...EQ_PRESETS.flat.gains]);
    setPreampGain(0);
  }, []);

  return {
    selectedPreset,
    bandGains,
    preampGain,
    isEqEnabled,
    dspActive,
    selectPreset,
    setBandGain,
    setPreampGain: handleSetPreamp,
    toggleEq,
    resetEq,
    frequencies: EQ_FREQUENCIES
  };
}
