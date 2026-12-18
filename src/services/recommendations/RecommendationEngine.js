import { STATIONS } from '../../data/stationsData.js';
import { nativeBridge } from '../native/nativeBridge.js';

const TASTE_STORAGE_KEY = 'viberr_taste_profile';

/**
 * Time-of-day mood profiles mapped to real curated station IDs.
 */
const TIME_CONTEXTS = {
  morning: {
    id: 'morning',
    greeting: 'Good morning',
    subtitle: 'Acoustic, soft lo-fi, and uplifting classics to ease into the day.',
    stationIds: ['acoustic-aawazein', 'soft-lofi', 'dil-ke-paas-wale-gaane', 'bhakti-shakti', 'sabke-favorites']
  },
  afternoon: {
    id: 'afternoon',
    greeting: 'Good afternoon',
    subtitle: 'High-clarity hits, Punjabi grooves, and steady focus rhythms.',
    stationIds: ['mahol-wavy', 'sabke-favorites', 'dhh-drips', '2009s-hits', 'genz-gaane', 'gym-jams']
  },
  evening: {
    id: 'evening',
    greeting: 'Good evening',
    subtitle: 'Unwind with timeless melodies, retro vinyl, and warm vocals.',
    stationIds: ['kk-the-legend', 'emraan-hashmi', 'rom-rom', 'dil-ke-paas-wale-gaane', 'qawwali-sunoge']
  },
  night: {
    id: 'night',
    greeting: 'Late night',
    subtitle: 'Deep lo-fi, nocturnal drift, and stripped-back sessions.',
    stationIds: ['soft-lofi', 'slowed-reverb-3am', 'phonk-drift', 'dhh-drips', 'kk-the-legend', 'acoustic-aawazein']
  }
};

function normalizeKey(str) {
  return (str || '').toLowerCase().replace(/[^\w\s]/g, '').trim();
}

function splitArtists(artistStr) {
  if (!artistStr || typeof artistStr !== 'string') return [];
  return artistStr
    .split(/[,&|•]+|\bfeat\.?\b|\bft\.?\b/i)
    .map((a) => normalizeKey(a))
    .filter((a) => a && a !== 'viberr radio' && a !== 'unknown artist' && a !== 'youtube');
}

function trackIdentity(track) {
  if (!track) return '';
  if (track.id) return String(track.id);
  return `${normalizeKey(track.title)}::${normalizeKey(track.artist)}`;
}

/**
 * Deterministic-per-seed jitter in [0, 1) so recommendations stay stable during renders
 * but surface fresh tracks on every new session or Refresh click.
 */
function seededJitter(str, seed = 1) {
  let h = (seed ^ 0x9e3779b9) >>> 0;
  for (let i = 0; i < str.length; i++) {
    h = Math.imul(h ^ str.charCodeAt(i), 0x85ebca6b) >>> 0;
  }
  h ^= h >>> 13;
  return (h >>> 0) / 4294967296;
}

/**
 * Quality score for curated tracks so recommendations favor clean, real songs
 * with proper artwork, artist metadata, and standard song duration.
 */
function scoreTrackQuality(track) {
  if (!track || !track.title) return -10;
  const titleLower = track.title.toLowerCase();
  const artistLower = (track.artist || '').toLowerCase();
  let q = 0;

  if (track.thumbnail && track.thumbnail.startsWith('http')) q += 3.5;
  if (artistLower && artistLower !== 'viberr radio' && artistLower !== 'unknown artist') q += 2.5;
  const dur = track.duration || 210;
  if (dur >= 90 && dur <= 540) q += 1.5;

  // Penalize noisy/novelty titles
  if (
    titleLower.includes('happy birthday') ||
    titleLower.includes('hd video') ||
    titleLower.includes('4k video') ||
    titleLower.includes('official lyric video') ||
    titleLower.includes('jukebox')
  ) {
    q -= 6;
  }
  return q;
}

/**
 * Determine current time-of-day context.
 */
export function getTimeContext(hour = new Date().getHours()) {
  if (hour >= 5 && hour < 12) return TIME_CONTEXTS.morning;
  if (hour >= 12 && hour < 17) return TIME_CONTEXTS.afternoon;
  if (hour >= 17 && hour < 22) return TIME_CONTEXTS.evening;
  return TIME_CONTEXTS.night;
}

/**
 * Load persisted taste profile from localStorage (safe in non-browser/test envs).
 */
export function loadTasteProfile() {
  try {
    if (typeof localStorage === 'undefined') return createEmptyTasteProfile();
    let raw = localStorage.getItem(TASTE_STORAGE_KEY);
    if (!raw && nativeBridge.isAndroidApp()) {
      raw = nativeBridge.loadAppData(TASTE_STORAGE_KEY);
      if (raw) localStorage.setItem(TASTE_STORAGE_KEY, raw);
    }
    if (!raw) return createEmptyTasteProfile();
    const parsed = JSON.parse(raw);
    return {
      artistScores: parsed.artistScores || {},
      stationScores: parsed.stationScores || {},
      skippedIds: parsed.skippedIds || {},
      playCounts: parsed.playCounts || {},
      updatedAt: parsed.updatedAt || Date.now()
    };
  } catch {
    return createEmptyTasteProfile();
  }
}

export function createEmptyTasteProfile() {
  return {
    artistScores: {},
    stationScores: {},
    skippedIds: {},
    playCounts: {},
    updatedAt: Date.now()
  };
}

export function saveTasteProfile(profile) {
  try {
    if (typeof localStorage === 'undefined') return;
    const serialized = JSON.stringify({ ...profile, updatedAt: Date.now() });
    localStorage.setItem(TASTE_STORAGE_KEY, serialized);
    nativeBridge.saveAppData(TASTE_STORAGE_KEY, serialized);
  } catch {
    // Ignore storage quota errors
  }
}

/**
 * Record a play or like signal into the taste profile.
 */
export function recordTasteSignal(profile, { track, stationId, weight = 1, isSkip = false }) {
  const next = {
    artistScores: { ...profile.artistScores },
    stationScores: { ...profile.stationScores },
    skippedIds: { ...profile.skippedIds },
    playCounts: { ...profile.playCounts },
    updatedAt: Date.now()
  };

  if (track) {
    const id = trackIdentity(track);
    if (isSkip) {
      next.skippedIds[id] = (next.skippedIds[id] || 0) + 1;
    } else {
      next.playCounts[id] = (next.playCounts[id] || 0) + 1;
    }

    const artists = splitArtists(track.artist);
    for (const artist of artists) {
      const delta = isSkip ? -0.6 : weight;
      next.artistScores[artist] = Math.max(-5, Math.min(50, (next.artistScores[artist] || 0) + delta));
    }

    const inferredStation = stationId || track.stationId;
    if (inferredStation) {
      const delta = isSkip ? -0.5 : weight * 1.2;
      next.stationScores[inferredStation] = Math.max(
        -5,
        Math.min(50, (next.stationScores[inferredStation] || 0) + delta)
      );
    }
  } else if (stationId) {
    next.stationScores[stationId] = Math.max(
      -5,
      Math.min(50, (next.stationScores[stationId] || 0) + weight)
    );
  }

  return next;
}

/**
 * Build a combined taste model from persisted signals + current vault/playlists/history.
 */
export function buildUserTasteModel({
  vaultTracks = [],
  playlists = [],
  history = [],
  tasteProfile = loadTasteProfile(),
  hour = new Date().getHours()
} = {}) {
  const artistWeights = { ...tasteProfile.artistScores };
  const stationWeights = { ...tasteProfile.stationScores };
  const likedIds = new Set();
  const recentIds = new Set();

  // Vault likes carry strong positive weight
  for (const track of vaultTracks) {
    if (!track) continue;
    likedIds.add(trackIdentity(track));
    for (const artist of splitArtists(track.artist)) {
      artistWeights[artist] = (artistWeights[artist] || 0) + 4;
    }
    if (track.stationId) {
      stationWeights[track.stationId] = (stationWeights[track.stationId] || 0) + 3;
    }
  }

  // Custom playlists carry strong curation weight
  for (const crate of playlists) {
    if (!crate?.tracks) continue;
    for (const track of crate.tracks) {
      for (const artist of splitArtists(track.artist)) {
        artistWeights[artist] = (artistWeights[artist] || 0) + 2.5;
      }
      if (track.stationId) {
        stationWeights[track.stationId] = (stationWeights[track.stationId] || 0) + 2;
      }
    }
  }

  // Listening history with recency decay
  history.forEach((track, idx) => {
    if (!track) return;
    const id = trackIdentity(track);
    if (idx < 12) recentIds.add(id);
    const decay = Math.max(0.4, 2.5 - idx * 0.08);
    for (const artist of splitArtists(track.artist)) {
      artistWeights[artist] = (artistWeights[artist] || 0) + decay;
    }
    if (track.stationId) {
      stationWeights[track.stationId] = (stationWeights[track.stationId] || 0) + decay * 0.8;
    }
  });

  const timeContext = getTimeContext(hour);

  // Boost time-appropriate stations subtly
  for (const stId of timeContext.stationIds) {
    stationWeights[stId] = (stationWeights[stId] || 0) + 1.5;
  }

  const topArtists = Object.entries(artistWeights)
    .filter(([, score]) => score > 0)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 8)
    .map(([name, score]) => ({ name, score }));

  const topStations = Object.entries(stationWeights)
    .filter(([, score]) => score > 0)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 6)
    .map(([id, score]) => ({ id, score }));

  return {
    artistWeights,
    stationWeights,
    likedIds,
    recentIds,
    skippedIds: tasteProfile.skippedIds || {},
    playCounts: tasteProfile.playCounts || {},
    topArtists,
    topStations,
    timeContext,
    hasPersonalization: vaultTracks.length > 0 || history.length > 0 || topArtists.length > 0
  };
}

/**
 * Score a candidate track against the user's taste model + sessionSeed freshness.
 */
function scoreCandidateTrack(track, station, model, sessionSeed = 1) {
  if (!track || !track.title) return -999;

  const id = trackIdentity(track);
  let score = scoreTrackQuality(track);

  // Station affinity
  if (station?.id && model.stationWeights[station.id]) {
    score += model.stationWeights[station.id] * 1.4;
  }

  // Artist affinity
  const artists = splitArtists(track.artist);
  let bestArtistScore = 0;
  for (const artist of artists) {
    if (model.artistWeights[artist]) {
      bestArtistScore = Math.max(bestArtistScore, model.artistWeights[artist]);
    }
  }
  score += bestArtistScore * 2.2;

  // Liked tracks get a gentle familiarity boost, but recently played tracks are penalized for freshness
  if (model.likedIds.has(id)) {
    score += 1.2;
  }
  if (model.recentIds.has(id)) {
    score -= 8;
  }

  // Skip penalty
  const skips = model.skippedIds[id] || 0;
  if (skips > 0) {
    score -= skips * 6;
  }

  // Session-seeded jitter so every new open or Refresh surfaces fresh quality tracks
  score += seededJitter(id, sessionSeed) * 6.5;

  return score;
}

/**
 * Select diverse top tracks (cap per artist so one artist doesn't flood a shelf).
 */
function pickDiverseTracks(scoredItems, limit = 12, maxPerArtist = 2) {
  const result = [];
  const seenIds = new Set();
  const artistCounts = new Map();

  for (const item of scoredItems) {
    if (result.length >= limit) break;
    const id = trackIdentity(item.track);
    if (seenIds.has(id)) continue;

    const primaryArtist = splitArtists(item.track.artist)[0] || 'unknown';
    const count = artistCounts.get(primaryArtist) || 0;
    if (primaryArtist !== 'unknown' && count >= maxPerArtist) continue;

    seenIds.add(id);
    artistCounts.set(primaryArtist, count + 1);
    result.push({
      ...item.track,
      stationId: item.station.id,
      stationName: item.station.name,
      stationColor: item.station.color,
      source: item.track.source || 'curated',
      recommendationScore: Number(item.score.toFixed(2)),
      recommendationReason: item.reason
    });
  }

  return result;
}

/**
 * Generate personalized dashboard recommendations from the curated catalog + user taste.
 */
export function getDashboardRecommendations(userData = {}) {
  const sessionSeed = userData.sessionSeed || 1;
  const model = buildUserTasteModel(userData);
  const scoredPool = [];

  for (const station of STATIONS) {
    if (!station.songs || station.songs.length === 0) continue;
    // Sample up to 40 tracks per station using a seed-shifted offset so every refresh explores new tracks
    const step = Math.max(1, Math.floor(station.songs.length / 40));
    const offset = Math.floor(seededJitter(station.id, sessionSeed) * step);
    for (let i = offset; i < station.songs.length; i += step) {
      const song = station.songs[i];
      const score = scoreCandidateTrack(song, station, model, sessionSeed);
      const artists = splitArtists(song.artist);
      const matchedArtist = artists.find((a) => (model.artistWeights[a] || 0) >= 3);

      let reason = station.name;
      if (matchedArtist) {
        reason = `Because you like ${song.artist.split(/[,&]/)[0].trim()}`;
      } else if (model.timeContext.stationIds.includes(station.id)) {
        reason = `${model.timeContext.greeting} • ${station.name}`;
      }

      scoredPool.push({ track: song, station, score, reason });
    }
  }

  scoredPool.sort((a, b) => b.score - a.score);

  // 1. "Made For You" personalized mix
  const forYou = pickDiverseTracks(scoredPool, 12, 2);

  // 2. "Because You Listened To [Seed]" — rotate among top liked/recent tracks on refresh
  const seedCandidates = [
    ...(userData.vaultTracks || []).slice(0, 4),
    ...(userData.history || []).slice(0, 4)
  ];
  const seedTrack =
    seedCandidates.length > 0
      ? seedCandidates[Math.abs(sessionSeed) % seedCandidates.length]
      : null;
  let becauseYouTitle = 'Curated Highlights';
  let becauseYouTracks = [];

  if (seedTrack) {
    const seedArtists = splitArtists(seedTrack.artist);
    const seedLabel = seedTrack.artist?.split(/[,&]/)[0]?.trim() || seedTrack.title;
    becauseYouTitle = `More like ${seedLabel}`;

    const relatedScored = scoredPool
      .filter(({ track }) => trackIdentity(track) !== trackIdentity(seedTrack))
      .map((item) => {
        const artists = splitArtists(item.track.artist);
        const sharesArtist = artists.some((a) => seedArtists.includes(a));
        const sharesStation = seedTrack.stationId && item.station.id === seedTrack.stationId;
        const bonus = (sharesArtist ? 15 : 0) + (sharesStation ? 6 : 0);
        return { ...item, score: item.score + bonus };
      })
      .sort((a, b) => b.score - a.score);

    becauseYouTracks = pickDiverseTracks(relatedScored, 8, 3);
  } else {
    // Cold-start: pick from time-appropriate stations
    const timeStationSet = new Set(model.timeContext.stationIds);
    const coldPool = scoredPool.filter((item) => timeStationSet.has(item.station.id));
    becauseYouTitle = `${model.timeContext.greeting} Picks`;
    becauseYouTracks = pickDiverseTracks(coldPool.length ? coldPool : scoredPool, 8, 2);
  }

  // 3. Recommended Stations (ranked by user affinity + time context)
  const recommendedStations = [...STATIONS]
    .map((station) => {
      const affinity = model.stationWeights[station.id] || 0;
      const timeBonus = model.timeContext.stationIds.includes(station.id) ? 3 : 0;
      return { station, score: affinity + timeBonus };
    })
    .sort((a, b) => b.score - a.score)
    .slice(0, 8)
    .map((s) => s.station);

  return {
    timeContext: model.timeContext,
    hasPersonalization: model.hasPersonalization,
    topArtists: model.topArtists,
    forYou,
    becauseYouTitle,
    becauseYouTracks,
    recommendedStations
  };
}

/**
 * Get curated local related tracks for instant Smart Radio / Up-Next without waiting on network.
 */
export function getLocalRelatedTracks(seedTrack, history = [], limit = 15) {
  if (!seedTrack) return [];
  const seedId = trackIdentity(seedTrack);
  const seedArtists = splitArtists(seedTrack.artist);
  const recentIds = new Set(history.slice(0, 15).map(trackIdentity));

  const candidates = [];
  for (const station of STATIONS) {
    if (!station.songs) continue;
    const isSameStation = seedTrack.stationId && station.id === seedTrack.stationId;
    for (const song of station.songs) {
      const id = trackIdentity(song);
      if (id === seedId || recentIds.has(id)) continue;

      const artists = splitArtists(song.artist);
      const sharesArtist = artists.some((a) => seedArtists.includes(a));
      if (!sharesArtist && !isSameStation) continue;

      const score = (sharesArtist ? 10 : 0) + (isSameStation ? 4 : 0) + (song.thumbnail ? 1 : 0);
      candidates.push({
        track: song,
        station,
        score,
        reason: sharesArtist ? `Similar to ${seedTrack.title}` : station.name
      });
    }
  }

  candidates.sort((a, b) => b.score - a.score);
  return pickDiverseTracks(candidates, limit, 3);
}
