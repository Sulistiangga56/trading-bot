// src/core/errorHandler.js
import { logSystem, logUserNotification } from './logger.js';
import { sendTelegramMessage } from '../services/telegramBot.js';

/**
 * Jalankan fungsi dengan penanganan error aman.
 * Jika error terjadi, kita log message + stack (jika ada) dan kirim notif Telegram.
 */
export async function safeExecute(taskName, fn) {
  try {
    return await fn();
  } catch (err) {
    // Pastikan err punya message & stack
    const msg = err && err.message ? err.message : String(err);
    const stack = err && err.stack ? err.stack : 'no-stack';

    // Console log (human readable)
    console.error(`⚠️ ${taskName} error:`, msg);
    console.error(stack);

    // Log system dan user notif (non-blocking)
    try {
      await logSystem(`${taskName} error`, { message: msg, stack });
      await logUserNotification(`${taskName} error`, { message: msg, stack, channel: 'SYSTEM' });
    } catch (e) {
      console.error('Failed to log error to DB:', e.message);
    }

    // Try to notify via Telegram but don't let notification error crash
    try {
      await sendTelegramMessage(`⚠️ ${taskName} error: ${msg}\n\nStack:\n${stack.split('\n').slice(0,5).join('\n')}`);
    } catch (e) {
      console.error('Failed to send Telegram error notification:', e.message);
    }

    // Rethrow so caller can know (or return a structured error if you prefer)
    throw err;
  }
}
