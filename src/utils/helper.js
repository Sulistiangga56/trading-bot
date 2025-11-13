// src/utils/helper.js

/**
 * Delay asynchronous
 */
export const sleep = (ms) => new Promise((res) => setTimeout(res, ms));

/**
 * Dapatkan timestamp lokal
 */
export function getTimestamp() {
  return new Date().toISOString().replace('T', ' ').substring(0, 19);
}

/**
 * Format angka dengan desimal tetap
 */
export function formatNumber(num, decimals = 2) {
  return parseFloat(num).toFixed(decimals);
}

/**
 * Logging konsisten dengan waktu
 */
export function logWithTime(message, type = 'info') {
  const now = getTimestamp();
  const prefix = type === 'error' ? '❌' : type === 'warn' ? '⚠️' : '✅';
  console.log(`[${now}] ${prefix} ${message}`);
}

/**
 * Random string untuk ID
 */
export function randomId(prefix = '') {
  return prefix + Math.random().toString(36).substring(2, 8).toUpperCase();
}
