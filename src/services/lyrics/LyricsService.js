const CACHE_KEY = 'viberr_lyrics_cache_v1';
const MAX_CACHED = 60;

function readCache() {
  try {
    const raw = localStorage.getItem(CACHE_KEY);
    return raw ? JSON.parse(raw) : {};
  } catch {
    return {};
  }
}

function writeCache(cache) {
  try {
    const entries = Object.entries(cache);
    if (entries.length > MAX_CACHED) {
      const trimmed = Object.fromEntries(entries.slice(-MAX_CACHED));
      localStorage.setItem(CACHE_KEY, JSON.stringify(trimmed));
    } else {
      localStorage.setItem(CACHE_KEY, JSON.stringify(cache));
    }
  } catch {}
}

export function parseLrc(lrcText) {
  if (!lrcText || typeof lrcText !== 'string') return [];
  const lines = lrcText.split(/\r?\n/);
  const parsed = [];
  const timeRegex = /\[(\d{1,2}):(\d{2})(?:\.(\d{1,3}))?\]/g;

  for (const line of lines) {
    const matches = [...line.matchAll(timeRegex)];
    if (!matches.length) continue;
    const text = line.replace(timeRegex, '').trim();
    if (!text) continue;
    for (const m of matches) {
      const min = parseInt(m[1], 10);
      const sec = parseInt(m[2], 10);
      const msRaw = m[3] || '0';
      const ms = parseInt(msRaw.padEnd(3, '0').slice(0, 3), 10);
      const time = min * 60 + sec + ms / 1000;
      parsed.push({ time, text });
    }
  }

  return parsed.sort((a, b) => a.time - b.time);
}

export async function fetchTrackLyrics(track) {
  if (!track?.title) return { synced: [], plain: '' };

  const cleanTitle = track.title
    .replace(/\([^)]*\)|\[[^\]]*\]/g, '')
    .replace(/\s*[-|].*$/, '')
    .trim();
  const cleanArtist = (track.artist || '')
    .split(/[,&]|feat\.|ft\./i)[0]
    .trim();

  const cacheKey = `${cleanTitle.toLowerCase()}::${cleanArtist.toLowerCase()}`;
  const cache = readCache();
  if (cache[cacheKey]) {
    return cache[cacheKey];
  }

  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 7000);

  try {
    const params = new URLSearchParams({
      track_name: cleanTitle || track.title,
      artist_name: cleanArtist || track.artist || ''
    });

    let res = await fetch(`https://lrclib.net/api/get?${params.toString()}`, {
      signal: controller.signal
    });

    let data = res.ok ? await res.json() : null;

    if (!data || (!data.syncedLyrics && !data.plainLyrics)) {
      const searchRes = await fetch(
        `https://lrclib.net/api/search?q=${encodeURIComponent(`${cleanTitle} ${cleanArtist}`.trim())}`,
        { signal: controller.signal }
      );
      if (searchRes.ok) {
        const list = await searchRes.json();
        if (Array.isArray(list) && list.length > 0) {
          data = list.find((item) => item.syncedLyrics) || list[0];
        }
      }
    }

    const result = {
      synced: data?.syncedLyrics ? parseLrc(data.syncedLyrics) : [],
      plain: data?.plainLyrics || ''
    };

    if (result.synced.length > 0 || result.plain) {
      cache[cacheKey] = result;
      writeCache(cache);
    }

    return result;
  } catch {
    return { synced: [], plain: '' };
  } finally {
    clearTimeout(timer);
  }
}
