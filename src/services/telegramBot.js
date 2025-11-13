import fetch from 'node-fetch';
import { env } from '../config/env.js';

const BOT_TOKEN = env.TELEGRAM_BOT_TOKEN;
const CHAT_ID = env.TELEGRAM_CHAT_ID;

/**
 * Escape semua karakter khusus untuk MarkdownV2
 */
function escapeMarkdownV2(text) {
  // Escape all special characters for Telegram MarkdownV2
  // See: https://core.telegram.org/bots/api#markdownv2-style
  return String(text).replace(/([_*\[\]()~`>#+\-=|{}.!\\])/g, '\\$1');
}

export async function sendTelegramMessage(text) {
  if (!BOT_TOKEN || !CHAT_ID) {
    console.warn('⚠️ Telegram not configured in .env');
    return sendTelegramMessage(escapeMarkdownV2(text));
  }

  const url = `https://api.telegram.org/bot${BOT_TOKEN}/sendMessage`;
  const body = {
    chat_id: CHAT_ID,
    text: escapeMarkdownV2(text),
    parse_mode: 'MarkdownV2' // gunakan MarkdownV2 + escape karakter
  };

  const res = await fetch(url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(body)
  });

  if (!res.ok) {
    const err = await res.text();
    console.error('❌ Telegram error:', err);
  }
}

/**
 * Helper untuk mengirim pesan dengan escape otomatis
 */
export async function sendTelegramMessageSafe(text) {
  return sendTelegramMessage(escapeMarkdownV2(text));
}
