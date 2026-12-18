/**
 * nativeBridge.js
 * Clean JS <-> Android Kotlin bridge (window.ViberrNative).
 * Gracefully degrades to safe no-ops when running in a standard Web browser or Tauri desktop.
 */

function getAndroidBridge() {
  if (typeof window !== 'undefined' && window.ViberrNative) {
    return window.ViberrNative;
  }
  return null;
}

export const nativeBridge = {
  isAndroidApp() {
    return Boolean(getAndroidBridge());
  },

  updatePlaybackState({ title, artist, station, thumbnail, isPlaying, isLoading, duration, position }) {
    const bridge = getAndroidBridge();
    if (!bridge?.updatePlaybackState) return;
    try {
      bridge.updatePlaybackState(
        JSON.stringify({
          title: title || 'Viberrr',
          artist: artist || 'Viberrr Radio',
          station: station || '',
          thumbnail: thumbnail || '',
          isPlaying: Boolean(isPlaying),
          isLoading: Boolean(isLoading),
          duration: Math.round((duration || 0) * 1000),
          position: Math.round((position || 0) * 1000)
        })
      );
    } catch {}
  },

  updatePlaybackPosition({ isPlaying, isLoading, duration, position }) {
    const bridge = getAndroidBridge();
    if (!bridge?.updatePlaybackPosition) return;
    try {
      bridge.updatePlaybackPosition(
        JSON.stringify({
          isPlaying: Boolean(isPlaying),
          isLoading: Boolean(isLoading),
          duration: Math.round((duration || 0) * 1000),
          position: Math.round((position || 0) * 1000)
        })
      );
    } catch {}
  },

  notifyEvent(title, body) {
    const bridge = getAndroidBridge();
    if (!bridge?.notifyEvent) return;
    try {
      bridge.notifyEvent(String(title || 'Viberrr'), String(body || ''));
    } catch {}
  },

  saveAppData(key, jsonString) {
    const bridge = getAndroidBridge();
    if (!bridge?.saveAppData) return;
    try {
      bridge.saveAppData(String(key), String(jsonString));
    } catch {}
  },

  loadAppData(key) {
    const bridge = getAndroidBridge();
    if (!bridge?.loadAppData) return null;
    try {
      const val = bridge.loadAppData(String(key));
      return val || null;
    } catch {
      return null;
    }
  },

  downloadTrackNative(track) {
    const bridge = getAndroidBridge();
    if (!bridge?.downloadTrack) return false;
    try {
      return Boolean(bridge.downloadTrack(JSON.stringify(track)));
    } catch {
      return false;
    }
  },

  cancelDownloadNative(trackId) {
    const bridge = getAndroidBridge();
    if (!bridge?.cancelDownload) return false;
    try {
      return Boolean(bridge.cancelDownload(String(trackId)));
    } catch {
      return false;
    }
  },

  clearOfflineTracksNative() {
    const bridge = getAndroidBridge();
    if (!bridge?.clearOfflineTracks) return false;
    try {
      return Boolean(bridge.clearOfflineTracks());
    } catch {
      return false;
    }
  },

  deleteOfflineTrackNative(trackId) {
    const bridge = getAndroidBridge();
    if (!bridge?.deleteOfflineTrack) return false;
    try {
      return Boolean(bridge.deleteOfflineTrack(String(trackId)));
    } catch {
      return false;
    }
  },

  getOfflineTracksNative() {
    const bridge = getAndroidBridge();
    if (!bridge?.getOfflineTracks) return [];
    try {
      const raw = bridge.getOfflineTracks();
      const parsed = raw ? JSON.parse(raw) : [];
      return Array.isArray(parsed) ? parsed : [];
    } catch {
      return [];
    }
  },

  getPendingDownloadsNative() {
    const bridge = getAndroidBridge();
    if (!bridge?.getPendingDownloads) return [];
    try {
      const raw = bridge.getPendingDownloads();
      const parsed = raw ? JSON.parse(raw) : [];
      return Array.isArray(parsed) ? parsed : [];
    } catch {
      return [];
    }
  },

  resumePendingDownloadsNative() {
    const bridge = getAndroidBridge();
    if (!bridge?.resumePendingDownloads) return;
    try {
      bridge.resumePendingDownloads();
    } catch {}
  },

  pickLocalAudioFiles() {
    const bridge = getAndroidBridge();
    if (!bridge?.pickLocalAudioFiles) return false;
    try {
      bridge.pickLocalAudioFiles();
      return true;
    } catch {
      return false;
    }
  },

  isBatteryOptimizationIgnored() {
    const bridge = getAndroidBridge();
    if (!bridge?.isBatteryOptimizationIgnored) return true;
    try {
      return Boolean(bridge.isBatteryOptimizationIgnored());
    } catch {
      return true;
    }
  },

  requestIgnoreBatteryOptimization() {
    const bridge = getAndroidBridge();
    if (!bridge?.requestIgnoreBatteryOptimization) return false;
    try {
      bridge.requestIgnoreBatteryOptimization();
      return true;
    } catch {
      return false;
    }
  },

  hasNotificationPermission() {
    const bridge = getAndroidBridge();
    if (!bridge?.hasNotificationPermission) return true;
    try {
      return Boolean(bridge.hasNotificationPermission());
    } catch {
      return true;
    }
  },

  requestNotificationPermission() {
    const bridge = getAndroidBridge();
    if (!bridge?.requestNotificationPermission) return false;
    try {
      bridge.requestNotificationPermission();
      return true;
    } catch {
      return false;
    }
  }
};
