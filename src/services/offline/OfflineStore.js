import { nativeBridge } from '../native/nativeBridge';

const DB_NAME = 'viberr_offline_db';
const DB_VERSION = 1;
const STORE_TRACKS = 'offline_tracks';

function openDb() {
  return new Promise((resolve, reject) => {
    if (typeof indexedDB === 'undefined') {
      reject(new Error('IndexedDB unavailable'));
      return;
    }
    const req = indexedDB.open(DB_NAME, DB_VERSION);
    req.onupgradeneeded = () => {
      const db = req.result;
      if (!db.objectStoreNames.contains(STORE_TRACKS)) {
        db.createObjectStore(STORE_TRACKS, { keyPath: 'id' });
      }
    };
    req.onsuccess = () => resolve(req.result);
    req.onerror = () => reject(req.error);
  });
}

function parseFilenameMeta(filename) {
  const clean = (filename || 'Local Track').replace(/\.[^/.]+$/, '').replace(/_/g, ' ').trim();
  if (clean.includes(' - ')) {
    const [artist, ...rest] = clean.split(' - ');
    return {
      artist: artist.trim() || 'Local Audio',
      title: rest.join(' - ').trim() || clean
    };
  }
  return { artist: 'Local File', title: clean };
}

function readAudioDuration(objectUrl) {
  return new Promise((resolve) => {
    if (typeof Audio === 'undefined') {
      resolve(210);
      return;
    }
    const a = new Audio();
    a.preload = 'metadata';
    const done = (dur) => {
      a.src = '';
      resolve(Number.isFinite(dur) && dur > 0 ? Math.round(dur) : 210);
    };
    a.onloadedmetadata = () => done(a.duration);
    a.onerror = () => done(210);
    a.src = objectUrl;
  });
}

class OfflineStore {
  constructor() {
    this.objectUrlCache = new Map();
    this.listeners = new Set();
  }

  subscribe(fn) {
    this.listeners.add(fn);
    return () => this.listeners.delete(fn);
  }

  notify() {
    this.listeners.forEach((fn) => fn());
  }

  async getAllTracks() {
    const nativeList = nativeBridge.isAndroidApp() ? nativeBridge.getOfflineTracksNative() : [];
    let idbList = [];
    try {
      const db = await openDb();
      idbList = await new Promise((resolve) => {
        const tx = db.transaction(STORE_TRACKS, 'readonly');
        const store = tx.objectStore(STORE_TRACKS);
        const req = store.getAll();
        req.onsuccess = () => {
          const rows = (req.result || []).map((r) => ({
            id: r.id,
            title: r.title,
            artist: r.artist,
            thumbnail: r.thumbnail || '',
            duration: r.duration || 210,
            sizeBytes: r.sizeBytes || 0,
            isLocalFile: Boolean(r.isLocalFile),
            folder: r.folder || (r.isLocalFile ? 'Local Files' : 'Downloads'),
            downloadedAt: r.downloadedAt || Date.now(),
            isOffline: true,
            source: 'offline'
          }));
          resolve(rows);
        };
        req.onerror = () => resolve([]);
      });
    } catch {
      idbList = [];
    }

    const merged = new Map();
    for (const item of [...idbList, ...nativeList]) {
      if (item?.id) merged.set(item.id, { ...item, isOffline: true, source: 'offline' });
    }
    return Array.from(merged.values()).sort((a, b) => (b.downloadedAt || 0) - (a.downloadedAt || 0));
  }

  async getPlayableUrl(trackId) {
    if (!trackId) return null;

    // Check native Android offline tracks first
    if (nativeBridge.isAndroidApp()) {
      const nativeTracks = nativeBridge.getOfflineTracksNative();
      const match = nativeTracks.find((t) => t.id === trackId);
      if (match?.url) return match.url;
    }

    if (this.objectUrlCache.has(trackId)) {
      return this.objectUrlCache.get(trackId);
    }

    try {
      const db = await openDb();
      const record = await new Promise((resolve) => {
        const tx = db.transaction(STORE_TRACKS, 'readonly');
        const req = tx.objectStore(STORE_TRACKS).get(trackId);
        req.onsuccess = () => resolve(req.result || null);
        req.onerror = () => resolve(null);
      });
      if (record?.blob) {
        const objUrl = URL.createObjectURL(record.blob);
        this.objectUrlCache.set(trackId, objUrl);
        return objUrl;
      }
    } catch {}
    return null;
  }

  async isDownloaded(trackId) {
    if (!trackId) return false;
    const all = await this.getAllTracks();
    return all.some((t) => t.id === trackId);
  }

  async downloadTrack(track) {
    if (!track || !track.url) {
      return { ok: false, reason: 'No direct audio URL available for offline download' };
    }

    const trackId = track.id || `dl_${Date.now()}`;

    // On Android APK, use native downloader (bypasses CORS and fires download notification)
    if (nativeBridge.isAndroidApp()) {
      const started = nativeBridge.downloadTrackNative({
        id: trackId,
        title: track.title || 'Untitled',
        artist: track.artist || 'Viberrr',
        thumbnail: track.thumbnail || '',
        duration: track.duration || 210,
        url: track.url
      });
      if (started) {
        this.notify();
        return { ok: true, native: true };
      }
    }

    // Desktop EXE (Tauri v2) & Web / IndexedDB download
    try {
      let blob;
      if (typeof window !== 'undefined' && window.__TAURI_INTERNALS__?.invoke) {
        const bytes = await window.__TAURI_INTERNALS__.invoke('download_audio_bytes', {
          url: track.url
        });
        blob = new Blob([new Uint8Array(bytes)], { type: 'audio/mpeg' });
      } else {
        const res = await fetch(track.url);
        if (!res.ok) throw new Error(`HTTP ${res.status}`);
        blob = await res.blob();
      }
      const db = await openDb();
      await new Promise((resolve, reject) => {
        const tx = db.transaction(STORE_TRACKS, 'readwrite');
        tx.objectStore(STORE_TRACKS).put({
          id: trackId,
          title: track.title || 'Untitled',
          artist: track.artist || 'Viberrr',
          thumbnail: track.thumbnail || '',
          duration: track.duration || 210,
          sizeBytes: blob.size,
          isLocalFile: false,
          folder: 'Downloads',
          downloadedAt: Date.now(),
          blob
        });
        tx.oncomplete = () => resolve();
        tx.onerror = () => reject(tx.error);
      });
      this.notify();
      return { ok: true };
    } catch (e) {
      return {
        ok: false,
        reason: 'Browser CORS blocked direct download for this stream; use Android APK or CORS-enabled tracks.'
      };
    }
  }

  async importLocalFiles(fileList, folderName = 'Local Files') {
    const files = Array.from(fileList || []).filter((f) =>
      f.type.startsWith('audio/') || /\.(mp3|flac|wav|m4a|ogg|aac|opus)$/i.test(f.name)
    );
    if (files.length === 0) return [];

    const db = await openDb();
    const imported = [];

    for (const file of files) {
      const { title, artist } = parseFilenameMeta(file.name);
      const tempUrl = URL.createObjectURL(file);
      const duration = await readAudioDuration(tempUrl);
      URL.revokeObjectURL(tempUrl);

      const id = `local_${file.name.replace(/[^\w.-]/g, '_')}_${file.size}`;
      const record = {
        id,
        title,
        artist,
        thumbnail: '',
        duration,
        sizeBytes: file.size,
        isLocalFile: true,
        folder: folderName,
        downloadedAt: Date.now(),
        blob: file
      };

      await new Promise((resolve, reject) => {
        const tx = db.transaction(STORE_TRACKS, 'readwrite');
        tx.objectStore(STORE_TRACKS).put(record);
        tx.oncomplete = () => resolve();
        tx.onerror = () => reject(tx.error);
      });

      imported.push({
        id,
        title,
        artist,
        duration,
        sizeBytes: file.size,
        isLocalFile: true,
        folder: folderName,
        isOffline: true,
        source: 'offline'
      });
    }

    this.notify();
    return imported;
  }

  async deleteTrack(trackId) {
    if (!trackId) return;
    if (this.objectUrlCache.has(trackId)) {
      URL.revokeObjectURL(this.objectUrlCache.get(trackId));
      this.objectUrlCache.delete(trackId);
    }
    if (nativeBridge.isAndroidApp()) {
      nativeBridge.deleteOfflineTrackNative(trackId);
    }
    try {
      const db = await openDb();
      await new Promise((resolve) => {
        const tx = db.transaction(STORE_TRACKS, 'readwrite');
        tx.objectStore(STORE_TRACKS).delete(trackId);
        tx.oncomplete = () => resolve();
        tx.onerror = () => resolve();
      });
    } catch {}
    this.notify();
  }

  async clearAll() {
    for (const url of this.objectUrlCache.values()) {
      URL.revokeObjectURL(url);
    }
    this.objectUrlCache.clear();
    try {
      const db = await openDb();
      await new Promise((resolve) => {
        const tx = db.transaction(STORE_TRACKS, 'readwrite');
        tx.objectStore(STORE_TRACKS).clear();
        tx.oncomplete = () => resolve();
        tx.onerror = () => resolve();
      });
    } catch {}
    this.notify();
  }
}

export const offlineStore = new OfflineStore();
