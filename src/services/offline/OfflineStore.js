import { nativeBridge } from '../native/nativeBridge';

const DB_NAME = 'viberr_offline_db';
const DB_VERSION = 1;
const STORE_TRACKS = 'offline_tracks';

function isTauriDesktop() {
  return typeof window !== 'undefined' && Boolean(window.__TAURI_INTERNALS__?.invoke);
}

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
    this.progressListeners = new Set();
    this.activeDownloads = new Map();
    this.downloadPayloads = new Map();
    this.speedSamples = new Map();
    this.webAbortControllers = new Map();

    if (typeof window !== 'undefined') {
      window.__viberrDownloadProgress = (payload) => {
        if (!payload?.id) return;
        this.handleProgressUpdate(payload);
      };
      if (nativeBridge.isAndroidApp()) {
        const pending = nativeBridge.getPendingDownloadsNative();
        for (const item of pending) {
          if (item?.id) {
            this.downloadPayloads.set(item.id, item);
            this.activeDownloads.set(item.id, {
              id: item.id,
              title: item.title || 'Untitled',
              artist: item.artist || 'Viberrr',
              thumbnail: item.thumbnail || '',
              progress: item.progress || 0,
              loadedBytes: item.loadedBytes || 0,
              totalBytes: item.totalBytes || 0,
              status: 'downloading',
              error: null
            });
          }
        }
        if (pending.length > 0) {
          nativeBridge.resumePendingDownloadsNative();
        }
      }
    }
  }

  subscribe(fn) {
    this.listeners.add(fn);
    return () => this.listeners.delete(fn);
  }

  subscribeProgress(fn) {
    this.progressListeners.add(fn);
    return () => this.progressListeners.delete(fn);
  }

  notify() {
    this.listeners.forEach((fn) => fn());
  }

  notifyProgress() {
    const list = this.getActiveDownloads();
    this.progressListeners.forEach((fn) => fn(list));
  }

  getActiveDownloads() {
    return Array.from(this.activeDownloads.values());
  }

  handleProgressUpdate(payload) {
    const { id, status } = payload;
    if (status === 'completed') {
      this.activeDownloads.delete(id);
      this.downloadPayloads.delete(id);
      this.speedSamples.delete(id);
      this.notifyProgress();
      this.notify();
      return;
    }
    if (status === 'cancelled') {
      this.activeDownloads.delete(id);
      this.downloadPayloads.delete(id);
      this.speedSamples.delete(id);
      this.notifyProgress();
      return;
    }
    if (status === 'error') {
      this.speedSamples.delete(id);
      const savedTrack = this.downloadPayloads.get(id) || null;
      this.activeDownloads.set(id, {
        ...payload,
        track: savedTrack,
        progress: 0,
        bytesPerSec: 0,
        status: 'error'
      });
      this.notifyProgress();
      return;
    }

    const now = Date.now();
    const loadedBytes = Number(payload.loadedBytes) || 0;
    const prevSample = this.speedSamples.get(id);
    let bytesPerSec = this.activeDownloads.get(id)?.bytesPerSec || 0;
    if (prevSample && now > prevSample.time && loadedBytes >= prevSample.bytes) {
      const dtSec = (now - prevSample.time) / 1000;
      if (dtSec >= 0.2) {
        const instant = (loadedBytes - prevSample.bytes) / dtSec;
        bytesPerSec = bytesPerSec > 0 ? bytesPerSec * 0.65 + instant * 0.35 : instant;
        this.speedSamples.set(id, { time: now, bytes: loadedBytes });
      }
    } else if (!prevSample) {
      this.speedSamples.set(id, { time: now, bytes: loadedBytes });
    }

    this.activeDownloads.set(id, {
      id,
      title: payload.title || 'Downloading...',
      artist: payload.artist || 'Viberrr',
      thumbnail: payload.thumbnail || '',
      progress: Number(payload.progress) || 0,
      loadedBytes,
      totalBytes: Number(payload.totalBytes) || 0,
      bytesPerSec: Math.round(bytesPerSec),
      status: status || 'downloading',
      error: null
    });
    this.notifyProgress();
  }

  async getAllTracks() {
    const nativeList = nativeBridge.isAndroidApp() ? nativeBridge.getOfflineTracksNative() : [];
    let desktopList = [];
    if (isTauriDesktop()) {
      try {
        const raw = await window.__TAURI_INTERNALS__.invoke('get_desktop_offline_tracks');
        const parsed = raw ? JSON.parse(raw) : [];
        desktopList = Array.isArray(parsed) ? parsed : [];
      } catch {
        desktopList = [];
      }
    }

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
    for (const item of [...idbList, ...desktopList, ...nativeList]) {
      if (item?.id) merged.set(item.id, { ...item, isOffline: true, source: 'offline' });
    }
    return Array.from(merged.values()).sort((a, b) => (b.downloadedAt || 0) - (a.downloadedAt || 0));
  }

  async getPlayableUrl(trackId) {
    if (!trackId) return null;

    if (nativeBridge.isAndroidApp()) {
      const nativeTracks = nativeBridge.getOfflineTracksNative();
      const match = nativeTracks.find((t) => t.id === trackId);
      if (match?.url) return match.url;
    }

    if (this.objectUrlCache.has(trackId)) {
      return this.objectUrlCache.get(trackId);
    }

    if (isTauriDesktop()) {
      try {
        const buf = await window.__TAURI_INTERNALS__.invoke('read_desktop_offline_track', {
          trackId
        });
        if (buf) {
          const blob = new Blob([buf], { type: 'audio/mpeg' });
          const objUrl = URL.createObjectURL(blob);
          this.objectUrlCache.set(trackId, objUrl);
          return objUrl;
        }
      } catch {}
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
    if (this.activeDownloads.get(trackId)?.status === 'downloading') {
      return { ok: true, alreadyDownloading: true };
    }
    this.downloadPayloads.set(trackId, { ...track, id: trackId });

    // Android APK: native downloader with progress + MediaStore/internal disk storage + notification
    if (nativeBridge.isAndroidApp()) {
      this.handleProgressUpdate({
        id: trackId,
        title: track.title || 'Untitled',
        artist: track.artist || 'Viberrr',
        thumbnail: track.thumbnail || '',
        progress: 0,
        loadedBytes: 0,
        totalBytes: 0,
        status: 'downloading'
      });
      const started = nativeBridge.downloadTrackNative({
        id: trackId,
        title: track.title || 'Untitled',
        artist: track.artist || 'Viberrr',
        thumbnail: track.thumbnail || '',
        duration: track.duration || 210,
        url: track.url
      });
      if (started) {
        return { ok: true, native: true };
      }
      this.activeDownloads.delete(trackId);
      this.notifyProgress();
    }

    // Desktop EXE (Tauri v2): stream directly to local appDataDir/offline_tracks with progress & cancel
    if (isTauriDesktop()) {
      try {
        this.handleProgressUpdate({
          id: trackId,
          title: track.title || 'Untitled',
          artist: track.artist || 'Viberrr',
          thumbnail: track.thumbnail || '',
          progress: 0,
          loadedBytes: 0,
          totalBytes: 0,
          status: 'downloading'
        });

        await window.__TAURI_INTERNALS__.invoke('download_audio_track', {
          trackJson: JSON.stringify({
            id: trackId,
            url: track.url,
            title: track.title || 'Untitled',
            artist: track.artist || 'Viberrr',
            thumbnail: track.thumbnail || '',
            duration: Math.round(track.duration || 210)
          })
        });

        this.activeDownloads.delete(trackId);
        this.notifyProgress();
        this.notify();
        return { ok: true };
      } catch (e) {
        const msg = typeof e === 'string' ? e : e?.message || 'Desktop download failed';
        if (msg.toLowerCase().includes('cancel')) {
          this.activeDownloads.delete(trackId);
          this.notifyProgress();
          return { ok: false, cancelled: true, reason: 'Download cancelled' };
        }
        this.handleProgressUpdate({
          id: trackId,
          title: track.title || 'Untitled',
          artist: track.artist || 'Viberrr',
          thumbnail: track.thumbnail || '',
          progress: 0,
          status: 'error',
          error: msg
        });
        return { ok: false, reason: msg };
      }
    }

    // Web browser: streaming fetch + IndexedDB
    const controller = new AbortController();
    this.webAbortControllers.set(trackId, controller);
    try {
      this.handleProgressUpdate({
        id: trackId,
        title: track.title || 'Untitled',
        artist: track.artist || 'Viberrr',
        thumbnail: track.thumbnail || '',
        progress: 0,
        loadedBytes: 0,
        totalBytes: 0,
        status: 'downloading'
      });

      const res = await fetch(track.url, { signal: controller.signal });
      if (!res.ok) throw new Error(`HTTP ${res.status}`);

      const totalBytes = Number(res.headers.get('content-length')) || 0;
      let blob;

      if (res.body?.getReader) {
        const reader = res.body.getReader();
        const chunks = [];
        let loadedBytes = 0;
        let lastPct = -1;
        while (true) {
          const { done, value } = await reader.read();
          if (done) break;
          if (value) {
            chunks.push(value);
            loadedBytes += value.byteLength;
            const pct = totalBytes > 0 ? Math.min(99, Math.floor((loadedBytes * 100) / totalBytes)) : 50;
            if (pct !== lastPct) {
              lastPct = pct;
              this.handleProgressUpdate({
                id: trackId,
                title: track.title || 'Untitled',
                artist: track.artist || 'Viberrr',
                thumbnail: track.thumbnail || '',
                progress: pct,
                loadedBytes,
                totalBytes,
                status: 'downloading'
              });
            }
          }
        }
        blob = new Blob(chunks, { type: res.headers.get('content-type') || 'audio/mpeg' });
      } else {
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

      this.handleProgressUpdate({
        id: trackId,
        title: track.title || 'Untitled',
        artist: track.artist || 'Viberrr',
        thumbnail: track.thumbnail || '',
        progress: 100,
        loadedBytes: blob.size,
        totalBytes: blob.size,
        status: 'completed'
      });
      return { ok: true };
    } catch (e) {
      if (e?.name === 'AbortError') {
        this.activeDownloads.delete(trackId);
        this.notifyProgress();
        return { ok: false, cancelled: true, reason: 'Download cancelled' };
      }
      const msg = e?.message || 'Browser CORS blocked direct download for this stream; use Desktop EXE or Android APK.';
      this.handleProgressUpdate({
        id: trackId,
        title: track.title || 'Untitled',
        artist: track.artist || 'Viberrr',
        thumbnail: track.thumbnail || '',
        progress: 0,
        status: 'error',
        error: msg
      });
      return { ok: false, reason: msg };
    } finally {
      this.webAbortControllers.delete(trackId);
    }
  }

  async cancelDownload(trackId) {
    if (!trackId) return false;
    const current = this.activeDownloads.get(trackId);
    if (current?.status === 'error') {
      this.activeDownloads.delete(trackId);
      this.downloadPayloads.delete(trackId);
      this.notifyProgress();
      return true;
    }
    if (nativeBridge.isAndroidApp()) {
      nativeBridge.cancelDownloadNative(trackId);
    } else if (isTauriDesktop()) {
      try {
        await window.__TAURI_INTERNALS__.invoke('cancel_audio_download', { trackId });
      } catch {}
    } else {
      const controller = this.webAbortControllers.get(trackId);
      if (controller) controller.abort();
    }
    this.activeDownloads.delete(trackId);
    this.downloadPayloads.delete(trackId);
    this.notifyProgress();
    return true;
  }

  async retryDownload(trackId) {
    const saved = this.downloadPayloads.get(trackId) || this.activeDownloads.get(trackId)?.track;
    if (!saved) return { ok: false, reason: 'Track metadata missing for retry' };
    this.activeDownloads.delete(trackId);
    this.notifyProgress();
    return this.downloadTrack(saved);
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
    if (isTauriDesktop()) {
      try {
        await window.__TAURI_INTERNALS__.invoke('delete_desktop_offline_track', { trackId });
      } catch {}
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
    if (nativeBridge.isAndroidApp()) {
      nativeBridge.clearOfflineTracksNative();
    }
    if (isTauriDesktop()) {
      try {
        await window.__TAURI_INTERNALS__.invoke('clear_desktop_offline_tracks');
      } catch {}
    }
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
