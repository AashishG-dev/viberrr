import { useState, useEffect, useRef, useCallback } from 'react';

function isNativeAppContainer() {
  if (typeof window === 'undefined') return false;
  return Boolean(
    window.ViberrNative ||
      window.__TAURI_INTERNALS__ ||
      window.location.hostname === 'tauri.localhost' ||
      window.location.hostname === 'appassets.androidplatform.net'
  );
}

/**
 * useAdManager
 * Ad Lifecycle Manager:
 * - Completely disabled in Android APK & Desktop EXE (ad-free native experience)
 * - Keeps ads visible on Web until user manually closes them with [X]
 */
export function useAdManager() {
  const isNative = isNativeAppContainer();
  const [isAdVisible, setIsAdVisible] = useState(!isNative);
  const [adCycleId, setAdCycleId] = useState(1);
  const cooldownTimerRef = useRef(null);

  // Inject Social Bar Ad script ONLY on public Web (never in Android APK / Desktop EXE)
  useEffect(() => {
    if (isNative) return;
    try {
      const socialScriptId = 'adsterra-social-bar-script';
      if (!document.getElementById(socialScriptId)) {
        const socialScript = document.createElement('script');
        socialScript.id = socialScriptId;
        socialScript.type = 'text/javascript';
        socialScript.src = 'https://pl31110849.profitableratecpmnetwork.com/b8/40/41/b840417e8728ef3394eaf4e353bb95e9.js';
        socialScript.async = true;
        socialScript.setAttribute('data-cfasync', 'false');
        document.body.appendChild(socialScript);
      }
    } catch (e) {}
  }, [isNative]);

  // Dismiss ad manually via [X]
  const dismissAd = useCallback(() => {
    if (isNative) return;
    setIsAdVisible(false);

    if (cooldownTimerRef.current) clearTimeout(cooldownTimerRef.current);
    cooldownTimerRef.current = setTimeout(() => {
      setAdCycleId((prev) => prev + 1);
      setIsAdVisible(true);
    }, 30 * 1000);
  }, [isNative]);

  useEffect(() => {
    return () => {
      if (cooldownTimerRef.current) clearTimeout(cooldownTimerRef.current);
    };
  }, []);

  return {
    isAdVisible: isNative ? false : isAdVisible,
    adCycleId,
    dismissAd
  };
}
