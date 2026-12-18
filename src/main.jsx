import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import './index.css';
import App from './App.jsx';

// Normalize /index.html path (Tauri / Android asset loader) for BrowserRouter
if (typeof window !== 'undefined' && window.location.pathname.endsWith('/index.html')) {
  window.history.replaceState({}, '', '/');
}

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App />
  </StrictMode>
);

// Register Service Worker only on Web/PWA (skip inside Tauri desktop & Android APK)
if (
  typeof window !== 'undefined' &&
  'serviceWorker' in navigator &&
  import.meta.env.PROD &&
  !window.__TAURI_INTERNALS__ &&
  !window.ViberrNative
) {
  window.addEventListener('load', () => {
    navigator.serviceWorker.register('/sw.js').catch(() => {});
  });
}
