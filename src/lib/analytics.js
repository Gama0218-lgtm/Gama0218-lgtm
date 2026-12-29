/**
 * src/lib/analytics.js
 * Amplitude analytics — init + typed event helpers
 *
 * API key is read from VITE_AMPLITUDE_API_KEY env var.
 * Without it, all calls are silent no-ops (safe for local dev).
 */

import * as amplitude from "@amplitude/analytics-browser";

const API_KEY = import.meta.env.VITE_AMPLITUDE_API_KEY;

export function initAnalytics() {
  if (!API_KEY) return;
  amplitude.init(API_KEY, {
    autocapture: {
      attribution: true,
      pageViews: true,
      sessions: true,
      formInteractions: false,
      fileDownloads: false,
    },
    defaultTracking: false,
  });
}

export function trackPage(pageName, properties = {}) {
  if (!API_KEY) return;
  amplitude.track("Page Viewed", { page: pageName, ...properties });
}

export function trackEvent(eventName, properties = {}) {
  if (!API_KEY) return;
  amplitude.track(eventName, properties);
}

export function trackChapterAudit(chapterId, omegaScore, properties = {}) {
  if (!API_KEY) return;
  amplitude.track("Chapter Audited", {
    chapter_id: chapterId,
    omega_score: omegaScore,
    ...properties,
  });
}

export function trackTabChange(tabName) {
  if (!API_KEY) return;
  amplitude.track("Tab Changed", { tab: tabName });
}

export function setUserProperties(properties = {}) {
  if (!API_KEY) return;
  const identifyEvent = new amplitude.Identify();
  Object.entries(properties).forEach(([key, value]) => {
    identifyEvent.set(key, value);
  });
  amplitude.identify(identifyEvent);
}
