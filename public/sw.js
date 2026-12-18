const CACHE_NAME = 'viberr-cache-v2';
const isNativeContainer =
  self.location.hostname === 'tauri.localhost' ||
  self.location.hostname === 'appassets.androidplatform.net';

self.addEventListener('install', (event) => {
  self.skipWaiting();
  if (isNativeContainer) return;
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => {
      return cache.addAll(['/manifest.json', '/favicon.ico']).catch(() => {});
    })
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches
      .keys()
      .then((keys) =>
        Promise.all(
          keys.map((key) => {
            if (isNativeContainer || key !== CACHE_NAME) {
              return caches.delete(key);
            }
          })
        )
      )
      .then(() => (isNativeContainer ? self.registration.unregister() : self.clients.claim()))
  );
});

self.addEventListener('fetch', (event) => {
  if (isNativeContainer) return;

  const url = new URL(event.request.url);
  if (
    url.pathname.endsWith('.mp3') ||
    url.pathname.endsWith('.m4a') ||
    url.hostname.includes('r2.dev') ||
    url.hostname.includes('piped') ||
    url.hostname.includes('invidious') ||
    url.hostname.includes('youtube') ||
    event.request.method !== 'GET'
  ) {
    return;
  }

  // Network-first for HTML navigations so deployments never serve stale bundle hashes
  if (event.request.mode === 'navigate') {
    event.respondWith(
      fetch(event.request)
        .then((res) => {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((c) => c.put(event.request, copy).catch(() => {}));
          return res;
        })
        .catch(() => caches.match(event.request).then((r) => r || caches.match('/')))
    );
    return;
  }

  event.respondWith(
    caches.match(event.request).then((cachedResponse) => {
      if (cachedResponse) {
        return cachedResponse;
      }
      return fetch(event.request).then((networkResponse) => {
        if (
          networkResponse &&
          networkResponse.status === 200 &&
          (event.request.destination === 'image' ||
            event.request.destination === 'style' ||
            event.request.destination === 'script' ||
            event.request.destination === 'font')
        ) {
          const responseToCache = networkResponse.clone();
          caches.open(CACHE_NAME).then((cache) => {
            cache.put(event.request, responseToCache).catch(() => {});
          });
        }
        return networkResponse;
      });
    })
  );
});
