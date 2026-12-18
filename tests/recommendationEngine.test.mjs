import test from 'node:test';
import assert from 'node:assert/strict';
import {
  getTimeContext,
  createEmptyTasteProfile,
  recordTasteSignal,
  buildUserTasteModel,
  getDashboardRecommendations,
  getLocalRelatedTracks
} from '../src/services/recommendations/RecommendationEngine.js';
import { sanitizeAudioUrl, sanitizeInputText } from '../src/utils/formatters.js';
import { nativeBridge } from '../src/services/native/nativeBridge.js';

test('getTimeContext returns appropriate time-of-day windows', () => {
  assert.equal(getTimeContext(8).id, 'morning');
  assert.equal(getTimeContext(14).id, 'afternoon');
  assert.equal(getTimeContext(19).id, 'evening');
  assert.equal(getTimeContext(23).id, 'night');
  assert.equal(getTimeContext(2).id, 'night');
});

test('getDashboardRecommendations handles cold start cleanly', () => {
  const recs = getDashboardRecommendations({
    vaultTracks: [],
    playlists: [],
    history: [],
    tasteProfile: createEmptyTasteProfile(),
    hour: 22
  });

  assert.equal(recs.hasPersonalization, false);
  assert.equal(recs.timeContext.id, 'night');
  assert.equal(recs.forYou.length, 12);
  assert.ok(recs.becauseYouTracks.length > 0);
  assert.equal(recs.recommendedStations.length, 8);
});

test('recordTasteSignal and buildUserTasteModel learn from likes, plays, and skips', () => {
  let profile = createEmptyTasteProfile();
  const likedTrack = {
    id: 'test-1',
    title: 'Sample DHH Track',
    artist: 'Seedhe Maut',
    stationId: 'dhh-drips'
  };
  const skippedTrack = {
    id: 'test-2',
    title: 'Skipped Track',
    artist: 'Random Skipper',
    stationId: 'gym-jams'
  };

  profile = recordTasteSignal(profile, { track: likedTrack, stationId: 'dhh-drips', weight: 3 });
  profile = recordTasteSignal(profile, { track: skippedTrack, stationId: 'gym-jams', isSkip: true });

  const model = buildUserTasteModel({
    vaultTracks: [likedTrack],
    history: [likedTrack],
    tasteProfile: profile,
    hour: 15
  });

  assert.equal(model.hasPersonalization, true);
  assert.ok(model.artistWeights['seedhe maut'] > 5);
  assert.ok(model.artistWeights['random skipper'] < 0);
  assert.equal(model.skippedIds['test-2'], 1);

  const recs = getDashboardRecommendations({
    vaultTracks: [likedTrack],
    history: [likedTrack],
    tasteProfile: profile,
    hour: 15
  });
  assert.ok(recs.becauseYouTitle.includes('Seedhe Maut'));
  assert.ok(recs.forYou.length > 0);
});

test('getDashboardRecommendations caps tracks per artist for diversity', () => {
  const recs = getDashboardRecommendations({
    vaultTracks: [
      { id: 'kk-1', title: 'Tu Hi Meri Shab Hai', artist: 'KK', stationId: 'kk-the-legend' }
    ],
    history: [],
    tasteProfile: createEmptyTasteProfile(),
    hour: 20
  });

  const artistCounts = new Map();
  for (const t of recs.forYou) {
    const primary = (t.artist || '').toLowerCase().split(/[,&]/)[0].trim();
    if (primary && primary !== 'viberr radio') {
      artistCounts.set(primary, (artistCounts.get(primary) || 0) + 1);
    }
  }
  for (const [artist, count] of artistCounts.entries()) {
    assert.ok(count <= 2, `Artist "${artist}" exceeded diversity cap with ${count} tracks`);
  }
});

test('getLocalRelatedTracks filters out seed track and recent history', () => {
  const seed = {
    id: 'kk-seed',
    title: 'Seed Song',
    artist: 'KK',
    stationId: 'kk-the-legend'
  };
  const related = getLocalRelatedTracks(seed, [seed], 10);
  assert.ok(related.length > 0);
  assert.ok(related.every((t) => t.id !== seed.id));
});

test('getDashboardRecommendations produces fresh tracks when sessionSeed changes', () => {
  const recsA = getDashboardRecommendations({ sessionSeed: 101, hour: 21 });
  const recsB = getDashboardRecommendations({ sessionSeed: 999999, hour: 21 });
  const idsA = recsA.forYou.map((t) => t.id).join(',');
  const idsB = recsB.forYou.map((t) => t.id).join(',');
  assert.notEqual(idsA, idsB);
});

test('sanitizeAudioUrl blocks XSS and private/SSRF targets while allowing valid HTTPS streams', () => {
  assert.equal(sanitizeAudioUrl('javascript:alert(1)'), '');
  assert.equal(sanitizeAudioUrl('http://127.0.0.1:8080/stream.mp3'), '');
  assert.equal(sanitizeAudioUrl('http://169.254.169.254/latest/meta-data'), '');
  assert.equal(sanitizeAudioUrl('https://192.168.1.1/audio.mp3'), '');
  assert.equal(
    sanitizeAudioUrl('https://stream.nightride.fm/nightride.mp3'),
    'https://stream.nightride.fm/nightride.mp3'
  );
  assert.equal(sanitizeInputText('<script>My Radio</script>'), 'scriptMy Radio/script');
});

test('nativeBridge degrades gracefully outside Android WebView', () => {
  assert.equal(nativeBridge.isAndroidApp(), false);
  assert.equal(nativeBridge.loadAppData('missing'), null);
  assert.deepEqual(nativeBridge.getOfflineTracksNative(), []);
  assert.equal(nativeBridge.isBatteryOptimizationIgnored(), true);
  assert.equal(nativeBridge.hasNotificationPermission(), true);
});
