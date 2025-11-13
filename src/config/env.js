// src/config/env.js
import dotenv from 'dotenv';
import path from 'path';
import { fileURLToPath } from 'url';

// Setup path supaya dotenv bisa cari file .env dari root project
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
dotenv.config({ path: path.resolve(__dirname, '../../.env') });

// Kumpulkan environment variables di satu tempat
export const env = {
  NODE_ENV: process.env.NODE_ENV || 'development',

  // Binance API
  BINANCE_API_KEY: process.env.BINANCE_API_KEY || '',
  BINANCE_SECRET_KEY: process.env.BINANCE_SECRET_KEY || '',

  // Database
  DB_HOST: process.env.DB_HOST || 'localhost',
  DB_PORT: process.env.DB_PORT || 3306,
  DB_USER: process.env.DB_USER || 'root',
  DB_PASS: process.env.DB_PASS || '',
  DB_NAME: process.env.DB_NAME || 'bot_trading',

  // Telegram
  TELEGRAM_BOT_TOKEN: process.env.TELEGRAM_BOT_TOKEN || '',
  TELEGRAM_CHAT_ID: process.env.TELEGRAM_CHAT_ID || '',

  // WhatsApp (Baileys)
  WHATSAPP_SESSION_PATH: process.env.WHATSAPP_SESSION_PATH || './session.json',

  // Mode paper trading
  PAPER_TRADING: process.env.PAPER_TRADING === 'true',

  // Other
  LOG_LEVEL: process.env.LOG_LEVEL || 'info',
};

console.log(`[env] Loaded environment for ${env.NODE_ENV}`);
