// src/core/logger.js
import { db } from '../config/db.js';
import { env } from '../config/env.js';

/**
 * Safely stringify object for logs (avoid circular crash)
 */
function safeStringify(obj) {
  try {
    if (typeof obj === 'string') return obj;
    return JSON.stringify(obj, Object.keys(obj).length ? null : null);
  } catch (e) {
    try { return String(obj); } catch (e2) { return '[unserializable]'; }
  }
}

/**
 * Log system message to console and DB.notifications
 * message can be string or object
 */
export async function logSystem(title, message = {}) {
  const msg = safeStringify(message);
  const now = new Date().toISOString();
  console.log(`[${now}] [SYSTEM] ${title} - ${msg}`);

  try {
    // Insert into notifications table: user_id can be NULL for system logs
    await db.query(
      `INSERT INTO notifications (user_id, channel, message, status, created_at)
       VALUES (NULL, ?, ?, ?, NOW())`,
      ['SYSTEM', `${title} | ${msg}`, 'SENT']
    );
  } catch (err) {
    // Kalau gagal menulis ke DB, jangan crash — hanya tunjukkan di console
    console.error(`[${new Date().toISOString()}] Failed write system log to DB:`, err.message);
  }
}

/**
 * Log a user-facing notification (stores user_id if provided in data.userId)
 * data can contain extra fields; we'll stringify them
 */
export async function logUserNotification(title, data = {}) {
  const msg = safeStringify(data);
  const userId = data && data.userId ? data.userId : null;
  const channel = data && data.channel ? data.channel : 'SYSTEM';
  const status = data && data.status ? data.status : 'SENT';

  console.log(`[${new Date().toISOString()}] [NOTIF] user=${userId} channel=${channel} ${title} - ${msg}`);

  try {
    await db.query(
      `INSERT INTO notifications (user_id, channel, message, status, created_at)
       VALUES (?, ?, ?, ?, NOW())`,
      [userId, channel, `${title} | ${msg}`, status]
    );
  } catch (err) {
    console.error(`[${new Date().toISOString()}] Failed write user notification to DB:`, err.message);
  }
}
