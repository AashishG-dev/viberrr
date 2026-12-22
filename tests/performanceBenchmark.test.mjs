import test from 'node:test';
import assert from 'node:assert/strict';
import { performance } from 'node:perf_hooks';
import { STATIONS } from '../src/data/stationsData.js';
import { getDashboardRecommendations } from '../src/services/recommendations/RecommendationEngine.js';
import { parseLrc } from '../src/services/lyrics/LyricsService.js';

const R2_SAMPLE_URL =
  'https://pub-8c7dadc0fb3449aba633b2dda319968c.r2.dev/Songs/dil-ke-paas-wale-gaane/Rim%20Jhim%20Ke%20Geet%20-%20Jhankar%20Beats.mp3';

test('Benchmark: Recommendation Engine cold start & refresh speed', () => {
  const t0 = performance.now();
  const cold = getDashboardRecommendations({ stations: STATIONS, limit: 24 });
  const coldMs = performance.now() - t0;

  const t1 = performance.now();
  const refresh = getDashboardRecommendations({ stations: STATIONS, sessionSeed: 99999, limit: 24 });
  const refreshMs = performance.now() - t1;

  console.log(`[BENCH] Recommendation cold=${coldMs.toFixed(2)}ms | refresh=${refreshMs.toFixed(2)}ms | tracks=${cold.forYou.length}`);
  assert.ok(cold.forYou.length > 0);
  assert.ok(refresh.forYou.length > 0);
  assert.ok(coldMs < 250, `Expected <250ms, got ${coldMs.toFixed(2)}ms`);
});

test('Benchmark: Curated 2,200+ track catalog search & LRC lyrics parser speed', () => {
  const t0 = performance.now();
  const q = 'love';
  const matches = [];
  for (const st of STATIONS) {
    for (const song of st.songs || []) {
      if (song.title?.toLowerCase().includes(q) || song.artist?.toLowerCase().includes(q)) {
        matches.push(song);
      }
    }
  }
  const searchMs = performance.now() - t0;

  const sampleLrc = Array.from({ length: 80 }, (_, i) => `[00:${String(i % 60).padStart(2, '0')}.00] Lyric line ${i}`).join('\n');
  const t1 = performance.now();
  const parsed = parseLrc(sampleLrc);
  const lrcMs = performance.now() - t1;

  console.log(`[BENCH] Catalog search=${searchMs.toFixed(2)}ms (${matches.length} hits) | LRC parse=${lrcMs.toFixed(2)}ms (${parsed.length} lines)`);
  assert.ok(matches.length > 0);
  assert.equal(parsed.length, 80);
});

test('Benchmark: Live R2 Audio TTFB (play start latency), Download Speed, and Range Resume', async () => {
  const tStart = performance.now();
  const res1 = await fetch(R2_SAMPLE_URL, {
    headers: { Range: 'bytes=0-262143' }
  });
  const ttfbMs = performance.now() - tStart;
  assert.ok(res1.status === 206 || res1.status === 200);
  const buf1 = await res1.arrayBuffer();
  const dl1Ms = performance.now() - tStart;
  const speed1Kbps = ((buf1.byteLength / 1024) / (dl1Ms / 1000)).toFixed(1);

  const tResume = performance.now();
  const res2 = await fetch(R2_SAMPLE_URL, {
    headers: { Range: 'bytes=262144-524287' }
  });
  assert.equal(res2.status, 206);
  const buf2 = await res2.arrayBuffer();
  const resumeMs = performance.now() - tResume;
  const speed2Kbps = ((buf2.byteLength / 1024) / (resumeMs / 1000)).toFixed(1);

  console.log(
    `[BENCH] R2 Play TTFB=${ttfbMs.toFixed(1)}ms | 256KB DL=${dl1Ms.toFixed(1)}ms (${speed1Kbps} KB/s) | Range Resume=${resumeMs.toFixed(1)}ms (${speed2Kbps} KB/s)`
  );
  assert.ok(buf1.byteLength > 0);
  assert.ok(buf2.byteLength > 0);
});
