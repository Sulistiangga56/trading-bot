// src/config/binance.js
import Binance from 'node-binance-api';
import { env } from './env.js';

export const binance = new Binance().options({
  APIKEY: env.BINANCE_API_KEY,
  APISECRET: env.BINANCE_SECRET_KEY,
  base: 'https://api.binance.com', // pastikan pakai region yang bisa diakses
  family: 4, // hindari IPv6
  recvWindow: 60000, // waktu toleransi latency
  verbose: false,
  reconnect: true,
});

// Fungsi test koneksi Binance
export const testBinanceConnection = async () => {
  try {
    const prices = await binance.prices();
    console.log('✅ Binance connected. Contoh harga BTCUSDT:', prices.BTCUSDT);
  } catch (err) {
    console.error('❌ Binance connection failed:', err.message);
  }
};
